#!/usr/bin/env bash
# Prepara Oracle local e instala / demuestra la evaluacion 2.
set -euo pipefail
repo_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
runtime_dir=${KARETAS_RUNTIME_DIR:-"$repo_dir/.local-oracle"}
container_name=${KARETAS_CONTAINER:-db-karetas-oracle}
image='gvenzl/oracle-free@sha256:6d61d267a3b978c24c5ac1790e62e927416a0aec446bd86e4b3a1527562757bd'

start_database() {
  if docker container inspect "$container_name" >/dev/null 2>&1; then
    docker start "$container_name" >/dev/null
  else
    mkdir -p "$runtime_dir/data"
    chmod 777 "$runtime_dir/data"
    docker run -d --name "$container_name" --shm-size=1g \
      -e ORACLE_RANDOM_PASSWORD=yes \
      -v "$runtime_dir/data:/opt/oracle/oradata" "$image" >/dev/null
  fi
  for ((i=0;i<120;i++)); do
    if docker exec "$container_name" healthcheck.sh >/dev/null 2>&1; then return; fi
    sleep 2
  done
  echo 'Oracle no estuvo disponible tras 240 segundos.' >&2
  exit 1
}

oracle_sql() {
  { printf '%s\n' \
      'WHENEVER SQLERROR EXIT FAILURE ROLLBACK' \
      'WHENEVER OSERROR EXIT FAILURE ROLLBACK' \
      'SET SQLBLANKLINES ON' 'SET DEFINE OFF' \
      'ALTER SESSION SET CONTAINER=FREEPDB1;' \
      'ALTER SESSION SET CURRENT_SCHEMA=KARETAS;';
    cat;
    printf '\nEXIT\n'; } | docker exec -i "$container_name" sqlplus -s '/ as sysdba'
}

ensure_base() {
  docker exec -i "$container_name" sqlplus -s '/ as sysdba' <<'SQL'
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
ALTER SESSION SET CONTAINER=FREEPDB1;
DECLARE
  n NUMBER;
BEGIN
  SELECT COUNT(*) INTO n FROM dba_users WHERE username='KARETAS';
  IF n=0 THEN
    EXECUTE IMMEDIATE 'CREATE USER KARETAS NO AUTHENTICATION';
    EXECUTE IMMEDIATE 'ALTER USER KARETAS QUOTA UNLIMITED ON USERS';
  END IF;
END;
/
EXIT
SQL
  local table_count
  table_count=$(docker exec -i "$container_name" sqlplus -s '/ as sysdba' <<'SQL' | sed -n 's/^TABLE_COUNT=//p' | tail -n 1
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET HEADING OFF FEEDBACK OFF PAGESIZE 0
ALTER SESSION SET CONTAINER=FREEPDB1;
SELECT 'TABLE_COUNT='||COUNT(*) FROM dba_tables
 WHERE owner='KARETAS'
   AND table_name NOT IN ('CIERRE_EVENTO','CIERRE_CATEGORIA','AUDITORIA_DETALLE_VENTA');
EXIT
SQL
  )
  table_count=${table_count//[[:space:]]/}
  case "$table_count" in
    0)
      echo 'Importando la base original del profesor (primera instalacion).'
      oracle_sql < "$repo_dir/db-karetas.sql" > "$runtime_dir/import.log"
      ;;
    27) echo 'Base original ya instalada; se conservan sus datos.' ;;
    *) echo "Se encontraron $table_count tablas KARETAS; importacion parcial o esquema distinto. Revisar antes de continuar." >&2; exit 1 ;;
  esac
}

run_file() {
  oracle_sql < "$repo_dir/scripts/$1"
}

case "${1:-}" in
  install)
    start_database
    ensure_base
    for script_name in 01_schema.sql 02_package.sql 03_triggers.sql 04_wrappers.sql; do
      run_file "$script_name"
    done
    oracle_sql <<'SQL'
DECLARE
  validos NUMBER;
BEGIN
  SELECT COUNT(*) INTO validos FROM all_objects
   WHERE owner='KARETAS' AND status='VALID'
     AND object_name IN ('PKG_CIERRE_EVENTOS','SP_CERRAR_EVENTO',
                         'SP_CERRAR_PENDIENTES','FN_MONTO_EVENTO',
                         'FN_PENDIENTES','TRG_DETALLEVENTA_FILA',
                         'TRG_DETALLEVENTA_AUDITORIA')
     AND object_type IN ('PACKAGE','PACKAGE BODY','PROCEDURE','FUNCTION','TRIGGER');
  IF validos != 8 THEN
    RAISE_APPLICATION_ERROR(-20095,'Hay objetos PL/SQL invalidos o faltantes');
  END IF;
END;
/
SQL
    ;;
  demo)
    start_database
    run_file 05_demo.sql
    ;;
  masivo)
    start_database
    run_file 06_caso_masivo.sql
    ;;
  start) start_database ;;
  stop) docker stop "$container_name" >/dev/null ;;
  *) echo 'Uso: bash scripts/run_local.sh {install|demo|masivo|start|stop}' >&2; exit 2 ;;
esac

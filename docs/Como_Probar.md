# Cómo probar Karetas en tu PC

Necesitas Docker Desktop instalado y funcionando, aproximadamente 4 GB de RAM disponibles, y una terminal Ubuntu/WSL2. SQL Developer **no es necesario**: es una interfaz gráfica, mientras Oracle Database corre dentro del contenedor.

Desde la carpeta `db-karetas`, ejecuta uno por uno:

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
```

La primera instalación puede tardar porque descarga la imagen de Oracle. `install` carga la base simplificada en el esquema `KARETAS_APP` solo si todavía no existe; repetirlo recompila el código sin borrar datos. La base original del profesor está archivada en `material_profesor/` y no participa en esta ejecución. `demo` debe imprimir:

```text
OK: 5 eventos pasados, 2 CERRADOS y 3 OBSERVADOS; futuro excluido
OK: festival 400: 400 ventas de 1 a 4 entradas, 1000 entradas y $24.000.000
```

También verás `ORA-20020` como **resultado esperado** de la prueba que intenta registrar una cantidad negativa. La modificación válida utilizada para probar la invalidación del cierre y la auditoría se revierte con `ROLLBACK`; no cambia las ventas originales. La ejecución normal sí guarda los cierres.

Para consultar tú mismo la base, abre SQL*Plus dentro del contenedor:

```bash
docker exec -it db-karetas-oracle sqlplus '/ as sysdba'
```

Escribe estas instrucciones en `SQL>` y termina cada una con `;`:

```sql
ALTER SESSION SET CONTAINER=FREEPDB1;
ALTER SESSION SET CURRENT_SCHEMA=KARETAS_APP;
SELECT id_evento, estado, total_vendido, monto_ventas, motivo
  FROM cierre_evento ORDER BY id_evento;
SELECT id_categoria, cantidad, monto
  FROM cierre_categoria WHERE id_evento=400 ORDER BY id_categoria;
SELECT fn_monto_evento(400) FROM dual;
EXIT;
```

Para detener Oracle: `bash scripts/run_local.sh stop`. Para iniciarlo de nuevo: `bash scripts/run_local.sh start`. Los archivos de la base están en `.local-oracle/`, excluidos de Git. No borres esa carpeta si deseas conservar tus resultados. Si necesitas actualizar tu copia desde GitHub, dentro de `db-karetas` ejecuta `git pull origin main` antes de `install`.

No ejecutes `material_profesor/db-karetas.sql` en `KARETAS_APP`: es un archivo histórico distinto de la base simplificada. Para leer o modificar las reglas empieza por `scripts/02_package.sql`; para las verificaciones mira `scripts/05_demo.sql`.

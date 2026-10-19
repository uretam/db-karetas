# Cómo probar Karetas en tu PC

Necesitas Docker Desktop instalado y funcionando, aproximadamente 4 GB de RAM disponibles, y una terminal Ubuntu/WSL2. SQL Developer **no es necesario**: es una interfaz gráfica, mientras Oracle Database corre dentro del contenedor.

Desde la carpeta `db-karetas`, ejecuta uno por uno:

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
```

La primera instalación puede tardar porque descarga la imagen de Oracle. `install` carga los diez conciertos en el esquema `KARETAS_APP` solo si todavía no existe; repetirlo recompila el código sin borrar datos. La base original del profesor está archivada en `material_profesor/` y no participa en esta ejecución. `demo` debe imprimir:

```text
OK: 10 eventos, 9 terminados: 6 CERRADOS y 3 OBSERVADOS; futuro excluido
OK: Pulso Electronico: 2080 ventas, 5200 entradas, aforo 6000 y $187.500.000
```

Si ya usaste la versión anterior, `install` reconocerá su estructura y te pedirá este comando:

```bash
bash scripts/run_local.sh reset
bash scripts/run_local.sh demo
```

`reset` **borra los datos y cierres que tengas en `KARETAS_APP`** para cargar la versión nueva. Guarda primero cualquier trabajo propio en ese esquema. No modifica el esquema `KARETAS` ni el archivo original del profesor. En una instalación nueva no necesitas `reset`.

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
SELECT e.nombre_evento, e.genero_musical, l.ciudad, l.capacidad
  FROM evento e JOIN lugar l ON l.id_lugar=e.id_lugar ORDER BY e.id_evento;
SELECT id_categoria, cantidad, monto
  FROM cierre_categoria WHERE id_evento=400 ORDER BY id_categoria;
SELECT fn_monto_evento(400) FROM dual;
EXIT;
```

Para detener Oracle: `bash scripts/run_local.sh stop`. Para iniciarlo de nuevo: `bash scripts/run_local.sh start`. Los archivos de la base están en `.local-oracle/`, excluidos de Git. No borres esa carpeta si deseas conservar tus resultados. Si necesitas actualizar tu copia desde GitHub, dentro de `db-karetas` ejecuta `git pull origin main` antes de `install`.

No ejecutes `material_profesor/db-karetas.sql` en `KARETAS_APP`: es un archivo histórico distinto de la base simplificada. Para leer o modificar las reglas empieza por `scripts/02_package.sql`; para las verificaciones mira `scripts/05_demo.sql`.

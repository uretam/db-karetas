# Cómo probar Karetas sin SQL Developer

**No necesitas instalar SQL Developer.** El repositorio trae un script que inicia Oracle Free dentro de Docker, carga la base original y ejecuta los programas. Necesitas un computador con Docker, Bash y aproximadamente 4 GB de memoria disponibles para la base.

## Opción recomendada: Docker y terminal

1. Instala Docker Desktop (Windows o macOS) o Docker Engine (Linux). En Windows usa una terminal Ubuntu/WSL2 con la integración de Docker Desktop activada.
2. Descarga o clona el repositorio de GitHub y abre una terminal dentro de la carpeta `db-karetas`.
3. Ejecuta estos comandos **uno a la vez**:

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
bash scripts/run_local.sh masivo
```

`install` prepara Oracle y carga el SQL original solo si la base está vacía. `demo` procesa los eventos del profesor y debe mostrar **52 CERRADO y 4 OBSERVADO**. `masivo` crea temporalmente 100 ventas, cada una de 10 entradas, y debe mostrar **1.000 entradas y $23.000.000**; al terminar revierte el festival y sus ventas. Puedes repetirlo.

Para detener Oracle cuando termines:

```bash
bash scripts/run_local.sh stop
```

La primera instalación descarga la imagen de Oracle y puede tardar varios minutos. Los datos se guardan en `.local-oracle/`, que Git ignora. El SQL original elimina y crea tablas: el instalador **no lo vuelve a aplicar** cuando detecta la base completa. No ejecutes `db-karetas.sql` manualmente sobre datos que quieras conservar.

## Consultar resultados tú mismo

Después de `demo`, abre SQL*Plus dentro del contenedor:

```bash
docker exec -it db-karetas-oracle sqlplus '/ as sysdba'
```

En el indicador `SQL>` escribe estas instrucciones y termina cada una con `;`:

```sql
ALTER SESSION SET CONTAINER=FREEPDB1;
ALTER SESSION SET CURRENT_SCHEMA=KARETAS;
SELECT estado, COUNT(*) FROM cierre_evento GROUP BY estado;
SELECT id_evento, estado, total_vendido, monto_ventas, motivo
  FROM cierre_evento WHERE id_evento IN (100,300,400);
SELECT pkg_cierre_eventos.fn_monto_ventas(400) FROM dual;
EXIT;
```

También puedes leer [`scripts/05_demo.sql`](../scripts/05_demo.sql) y [`scripts/06_caso_masivo.sql`](../scripts/06_caso_masivo.sql) para ver exactamente qué operaciones ejecutan. `06_caso_masivo.sql` revierte sus datos al final: por eso el evento 9000 no aparece si lo consultas después.

## ¿Y SQL Developer?

SQL Developer es una interfaz gráfica **opcional**. Instalarlo por sí solo no instala Oracle Database. La instalación de este repositorio no abre el puerto de la base y crea el esquema KARETAS sin contraseña (`NO AUTHENTICATION`); por eso **no puedes conectarte a ella directamente desde SQL Developer con KARETAS**. Para usar esa interfaz habría que configurar una conexión con puerto y credenciales de prueba, lo que añade pasos innecesarios para esta entrega. La terminal y el runner ya permiten ejecutar y comprobar todo.

Si solo tienes el teléfono, puedes descargar y leer el informe y el código desde GitHub, pero para ejecutar Oracle tú mismo necesitas un entorno con Docker o acceso a una máquina con Oracle. También puedes pedirme que ejecute una consulta concreta en el entorno del proyecto y te explique la salida.

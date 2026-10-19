# Karetas — cierre comercial de eventos (Evaluación Parcial 2)

La base original del profesor está en [`db-karetas.sql`](db-karetas.sql). Esta v2 implementa un proceso de cierre comercial sobre sus tablas de eventos y ventas. Para cada evento finalizado, calcula unidades e importe de `DETALLEVENTA`, crea el detalle por categoría y guarda `CERRADO` u `OBSERVADO` con un motivo. No interpreta reservas como pagos ni incluye `VENTA.cobro_extra` en un evento: algunas ventas incluyen boletos de distintos eventos.

## Ejecución local

Requisitos: Docker con recursos suficientes para Oracle Free (aproximadamente 4 GB de RAM disponibles) y Bash. El script usa la imagen `gvenzl/oracle-free:23-slim` fijada por digest, la base `FREEPDB1` y la autenticación local de SQL*Plus dentro del contenedor. No abre un puerto de base de datos ni requiere introducir contraseñas. Los datos quedan en `.local-oracle/`, excluido de Git.

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
bash scripts/run_local.sh masivo
```

`install` inicia Oracle, importa el SQL original solo en una base nueva e instala las ampliaciones. Si ya existen las 27 tablas originales, conserva sus datos. Repetir `install` actualiza los objetos de código sin borrar los cierres. Ante una importación parcial, detiene la ejecución para evitar sobrescribir datos. El SQL original elimina y recrea tablas; **no lo ejecute manualmente sobre una base con trabajo que quiera conservar**.

`demo` llama a funciones desde `SELECT`, a procedimientos desde PL/SQL, realiza cierres individuales y masivos y verifica los triggers. La modificación de prueba sobre `DETALLEVENTA` se revierte; los cierres generados quedan guardados. `bash scripts/run_local.sh stop` detiene solo el contenedor del proyecto. Para usar un contenedor Oracle existente, defina `KARETAS_CONTAINER`; para elegir otra carpeta de datos, `KARETAS_RUNTIME_DIR`.

`masivo` crea temporalmente un festival con **100 ventas de 10 entradas**: cierra **1.000 entradas por $23.000.000**, muestra tres categorías y revierte todos los datos de prueba al terminar. Es independiente de `demo`, por lo que los totales originales siguen siendo comparables.

Los scripts pueden ejecutarse también desde SQL*Plus o SQLcl en una sesión cuyo esquema actual sea KARETAS: primero `01_schema.sql` a `04_wrappers.sql`, después `05_demo.sql` y `06_caso_masivo.sql` de forma independiente. En este contenedor el runner usa autenticación administrativa local y cambia a `FREEPDB1` y al esquema KARETAS; no se necesita una contraseña para KARETAS. Necesitan `SET SQLBLANKLINES ON`; el runner ya lo configura.

## Qué se implementó

| Archivo | Contenido |
|---|---|
| [`scripts/01_schema.sql`](scripts/01_schema.sql) | `CIERRE_EVENTO`, `CIERRE_CATEGORIA`, `AUDITORIA_DETALLE_VENTA` y secuencia. |
| [`scripts/02_package.sql`](scripts/02_package.sql) | `PKG_CIERRE_EVENTOS`: cierre individual y masivo, cálculos, cursores y validación privada. |
| [`scripts/03_triggers.sql`](scripts/03_triggers.sql) | Trigger por fila para validar detalles e invalidar cierres desactualizados; trigger por sentencia para auditar operaciones. |
| [`scripts/04_wrappers.sql`](scripts/04_wrappers.sql) | Procedimientos y funciones independientes con/sin parámetros que delegan al package. |
| [`scripts/05_demo.sql`](scripts/05_demo.sql) | Casos ejecutables y comprobaciones con resultados esperados. |
| [`scripts/06_caso_masivo.sql`](scripts/06_caso_masivo.sql) | Caso temporal de 100 ventas y 1.000 entradas; incluye comprobaciones y reversión. |

La regla principal es `SUM(DETALLEVENTA.CANTIDAD * DETALLEVENTA.PRECIO)` por evento, siguiendo el boleto de cada detalle. Un evento futuro no se cierra. Un evento terminado sin boletos o sin ventas queda `OBSERVADO`. Los demás quedan `CERRADO`, salvo detalles heredados con cantidad o precio no positivo. Si se modifica un detalle, el trigger marca el cierre afectado como `OBSERVADO` para reprocesarlo. El proceso no ejecuta `COMMIT`; quien lo invoca controla la transacción. La auditoría participa en la misma transacción.

## Demostración y entrega

La demostración se ejecutó en Oracle Free 23 con la base original: **56 eventos, 52 CERRADO y 4 OBSERVADO**. El evento **400** cerró con **47 entradas y $43.500.000**, distribuidos en tres categorías. El evento **300** quedó observado por no tener boletos; el **100**, por no tener ventas. La ejecución masiva repetida no duplicó filas. La prueba de cantidad negativa fue rechazada con `ORA-20020`; una actualización válida invalidó el cierre y dejó una auditoría que desapareció al revertir la prueba. Los ocho objetos PL/SQL quedaron `VALID`.

El caso adicional del festival produjo **1.000 entradas y $23.000.000** a partir de 100 detalles de venta y luego revirtió sus cambios. El código de negocio usa patrones vistos en clase: `SELECT INTO`, `IF`, `FOR ... LOOP`, `RETURN`, especificación/cuerpo de package y triggers por fila/sentencia. El SQL dinámico de `01_schema.sql` sirve solo para repetir la instalación sin borrar datos; no forma parte del proceso que se presenta.

- [Informe final en PDF](docs/Informe_Final_Evaluacion_2.pdf)
- [Informe final editable en Word](docs/Informe_Final_Evaluacion_2.docx)
- [Informe en Markdown con código completo](docs/Informe_Final_Evaluacion_2.md)
- [Presentación de 7 diapositivas en PowerPoint](docs/Presentacion_Evaluacion_2.pptx)
- [Presentación en PDF](docs/Presentacion_Evaluacion_2.pdf)
- [Guía para estudiar y exponer en PDF](docs/Guia_Estudio_Exposicion.pdf)
- [Guía editable en Word](docs/Guia_Estudio_Exposicion.docx)
- [Guía en Markdown](docs/Guia_Estudio_Exposicion.md)
- [Mapa del código para estudiar](docs/Mapa_Codigo.md)
- [Cómo probarlo sin SQL Developer](docs/Como_Probar.md)

La portada del informe indica Maximiliano Ureta y Francisco Ramirez, sección 004D, docente Marco Japke y entrega el 20 de octubre de 2026. El informe incluye el código en anexos y está alineado con la pauta; ambos integrantes deben poder explicar cada objeto y ejecutar los tres casos principales.

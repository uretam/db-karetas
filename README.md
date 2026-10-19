# Karetas — cierre comercial de eventos

Proyecto de BDY1103, Evaluación Parcial 2. Integrantes: Maximiliano Ureta y Francisco Ramirez (004D). La pregunta de negocio es: **¿qué eventos terminados tienen un cierre comercial confiable y cuáles requieren revisión?**

El proyecto usa una base de trabajo pequeña y ficticia de ocho tablas. Conservamos, sin modificar, la base entregada por el profesor en [`material_profesor/db-karetas.sql`](material_profesor/db-karetas.sql). Ese archivo tiene 4.699 líneas, 3.721 instrucciones `INSERT` y 3.057 inserciones de reservas; se archiva como referencia y no se necesita para ejecutar este proyecto. Los datos de ejemplo son sintéticos: no representan clientes ni pagos reales.

## Caso que se presenta

El evento 400, **Festival Karetas**, registra 400 ventas de 1 a 4 entradas. El procedimiento consolida 1.000 entradas y $24.000.000: 200 VIP ($8.000.000), 400 Platea A ($10.000.000) y 400 Platea B ($6.000.000). También detecta un concierto de 100 entradas en un recinto de capacidad 80, un evento sin ventas y otro sin boletos. Un evento futuro queda fuera del cierre.

El resumen queda en `CIERRE_EVENTO`; `CIERRE_CATEGORIA` guarda el desglose. `OBSERVADO` indica que alguien debe corregir o revisar un caso. Las reservas no se suman como ventas; el precio usado es el registrado en `DETALLEVENTA`. El sistema no verifica pagos bancarios.

## Ejecutar y comprobar

Se necesita Docker con recursos para Oracle Free (aproximadamente 4 GB de RAM) y Bash; en Windows sirve Ubuntu/WSL2 con Docker Desktop. El contenedor usa Oracle Free 23 y guarda sus archivos en `.local-oracle/`, carpeta ignorada por Git. No se publica un puerto de Oracle ni se pide una contraseña para esta demostración.

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
```

`install` crea una vez la base de trabajo en el esquema **KARETAS_APP** e instala los objetos PL/SQL. Puede repetirse sin borrar las ventas ni los cierres. El esquema `KARETAS` anterior, si existe en el mismo contenedor, no se altera. `demo` comprueba los cálculos, la repetición del proceso y ambos triggers; debe mostrar **5 eventos pasados: 2 CERRADO y 3 OBSERVADO**, además de 1.000 entradas y $24.000.000 para el festival. La prueba temporal de modificación se revierte. Para detener Oracle: `bash scripts/run_local.sh stop`.

Consulta [Cómo probar](docs/Como_Probar.md) si necesitas ver los resultados desde SQL*Plus. SQL Developer es opcional: es un cliente, mientras Oracle Database es el servidor que inicia Docker.

## Archivos del proyecto

| Archivo | Uso |
|---|---|
| [`scripts/00_base_proyecto.sql`](scripts/00_base_proyecto.sql) | Ocho tablas y datos ficticios para los casos. |
| [`scripts/01_schema.sql`](scripts/01_schema.sql) | Cierre, desglose, auditoría y secuencia. |
| [`scripts/02_package.sql`](scripts/02_package.sql) | Reglas del cierre, funciones y dos cursores privados. |
| [`scripts/03_triggers.sql`](scripts/03_triggers.sql) | Validación por fila e historial de operaciones por sentencia. |
| [`scripts/04_wrappers.sql`](scripts/04_wrappers.sql) | Dos procedimientos y dos funciones independientes que delegan al package. |
| [`scripts/05_demo.sql`](scripts/05_demo.sql) | Demostración verificable con resultados esperados. |

Los documentos de entrega tienen **un formato por finalidad**:

- [Informe final (DOCX)](docs/Informe_Final_Evaluacion_2.docx)
- [Presentación con notas de exposición (PPTX)](docs/Presentacion_Evaluacion_2.pptx)
- [Guía de estudio para ambos integrantes (DOCX)](docs/Guia_Estudio_Exposicion.docx)

La presentación explica el problema, el flujo y por qué se usan procedimientos, funciones, cursores, package y triggers. El informe incorpora el diagrama y el código como anexo. La guía empieza desde los conceptos básicos de Oracle SQL y PL/SQL y propone respuestas para la conversación con el profesor.

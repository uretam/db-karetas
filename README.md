# Karetas — cierre comercial de conciertos

Proyecto de BDY1103, Evaluación Parcial 2. Integrantes: Maximiliano Ureta y Francisco Ramirez (004D). La pregunta de negocio es: **¿qué eventos terminados tienen un cierre comercial confiable y cuáles requieren revisión?**

El proyecto usa una base de trabajo de ocho tablas y diez conciertos de electrónica, techno, house, indie, jazz, cumbia, folk pop, synthpop y música urbana. Cada concierto tiene género, artista, fecha, recinto, ciudad, aforo, categorías y precios propios. Conservamos sin modificar la base entregada por el profesor en [`material_profesor/db-karetas.sql`](material_profesor/db-karetas.sql). Ese archivo tiene 4.699 líneas, 3.721 instrucciones `INSERT` y 3.057 inserciones de reservas; se archiva como referencia. Los eventos, recintos, artistas, clientes y ventas de esta versión son sintéticos.

## Caso que se presenta

El evento 400, **Pulso Electrónico**, registra 2.080 compras de 1 a 4 entradas en un parque de aforo 6.000. El procedimiento consolida 5.200 entradas y $187.500.000: 500 VIP ($40.000.000), 1.500 Platea ($67.500.000) y 3.200 General ($80.000.000). Entre los otros conciertos hay aforos de 800, 900, 2.000, 3.000 y 3.500. El sistema detecta que Noche Urbana vendió 2.100 entradas para 2.000 lugares, que un evento tiene reservas pero ninguna venta cargada y que otro carece de boletos. Un concierto futuro conserva sus 500 preventas, pero queda fuera del cierre.

El resumen queda en `CIERRE_EVENTO`; `CIERRE_CATEGORIA` guarda el desglose. `OBSERVADO` indica que alguien debe corregir o revisar un caso. Las reservas no se suman como ventas; el precio usado es el registrado en `DETALLEVENTA`. El sistema no verifica pagos bancarios.

## Ejecutar y comprobar

Se necesita Docker con recursos para Oracle Free (aproximadamente 4 GB de RAM) y Bash; en Windows sirve Ubuntu/WSL2 con Docker Desktop. El contenedor usa Oracle Free 23 y guarda sus archivos en `.local-oracle/`, carpeta ignorada por Git. No se publica un puerto de Oracle ni se pide una contraseña para esta demostración.

```bash
bash scripts/run_local.sh install
bash scripts/run_local.sh demo
```

`install` crea una vez la base de trabajo en el esquema **KARETAS_APP** e instala los objetos PL/SQL. Puede repetirse sin borrar las ventas ni los cierres. El esquema `KARETAS` anterior, si existe, no se altera. `demo` comprueba **10 eventos: 9 terminados, 6 CERRADO y 3 OBSERVADO**, y las 5.200 entradas del festival electrónico. La prueba temporal de modificación se revierte. Para detener Oracle: `bash scripts/run_local.sh stop`.

Si ya instalaste la versión anterior de `KARETAS_APP`, `install` detectará que requiere renovación. Ejecuta `bash scripts/run_local.sh reset` **solo después de guardar cualquier trabajo propio en ese esquema**: elimina y recrea `KARETAS_APP` con los diez conciertos; no modifica `KARETAS` ni el SQL del profesor. Después ejecuta `demo`.

Consulta [Cómo probar](docs/Como_Probar.md) si necesitas ver los resultados desde SQL*Plus. SQL Developer es opcional: es un cliente, mientras Oracle Database es el servidor que inicia Docker.

## Archivos del proyecto

| Archivo | Uso |
|---|---|
| [`scripts/00_base_proyecto.sql`](scripts/00_base_proyecto.sql) | Ocho tablas y diez conciertos ficticios con ventas de distinto volumen. |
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

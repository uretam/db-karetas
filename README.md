# Karetas — evaluación final transversal BDY1103

> Evaluación final: la aplicación Flask está en [web/README.md](web/README.md). Esta rama conserva los trabajos de las evaluaciones anteriores.

La copia independiente para exponer sin conexiones está en [demo_local/index.html](demo_local/index.html), con un recorrido breve en [demo_local/GUIA.md](demo_local/GUIA.md). Es una simulación identificada como tal; la aplicación Flask es la que utiliza las bases reales.

Para comprobar la aplicación real en el computador del estudiante, configura las variables indicadas en web/README.md y ejecuta python web/diagnostico.py. Ese diagnóstico consulta Oracle y Atlas sin modificar datos. La compilación y la demostración real de PL/SQL siguen requiriendo una instancia Oracle accesible.

## Trabajo previo: Evaluación Parcial 2

Proyecto de BDY1103, Evaluación Parcial 2. Integrantes: Maximiliano Ureta y Francisco Ramirez (004D). La pregunta de negocio es: **¿qué eventos terminados tienen un cierre comercial confiable y cuáles requieren revisión?**

El proyecto usa una base de trabajo de ocho tablas y diez conciertos de electrónica, techno, house, indie, jazz, cumbia, folk pop, synthpop y música urbana. Cada concierto tiene género, artista, fecha, recinto, ciudad, aforo, categorías y precios propios. Conservamos sin modificar la base entregada por el profesor en [`material_profesor/db-karetas.sql`](material_profesor/db-karetas.sql). Ese archivo tiene 4.699 líneas, 3.721 instrucciones `INSERT` y 3.057 inserciones de reservas; se archiva como referencia. Los eventos, recintos, artistas, clientes y ventas de esta versión son sintéticos.

## Caso que se presenta

El evento 400, **Pulso Electrónico**, registra 2.080 compras de 1 a 4 entradas en un parque de aforo 6.000. El procedimiento consolida 5.200 entradas y $187.500.000: 500 VIP ($40.000.000), 1.500 Platea ($67.500.000) y 3.200 General ($80.000.000). Entre los otros conciertos hay aforos de 800, 900, 2.000, 3.000 y 3.500. El sistema detecta que Noche Urbana vendió 2.100 entradas para 2.000 lugares, que un evento tiene reservas pero ninguna venta cargada y que otro carece de boletos. Un concierto futuro conserva sus 500 preventas, pero queda fuera del cierre.

El resumen queda en `CIERRE_EVENTO`; `CIERRE_CATEGORIA` guarda el desglose. `OBSERVADO` indica que alguien debe corregir o revisar un caso. Las reservas no se suman como ventas; el precio usado es el registrado en `DETALLEVENTA`. El sistema no verifica pagos bancarios.

## Ejecutar y comprobar

La forma preparada para la exposición usa **Oracle Database y SQL Developer instalados en el PC**. Conéctate con el usuario destinado a Karetas y, en una base vacía, ejecuta con **F5 — Ejecutar script** los archivos `00_base_proyecto.sql` a `04_wrappers.sql` en orden. El archivo `00` crea y carga la base, por lo que se ejecuta una sola vez.

Después abre `scripts/05_demo.sql` y ejecútalo con F5. La salida comprueba **10 eventos: 9 terminados, 6 CERRADO y 3 OBSERVADO**, las 5.200 entradas de Pulso Electrónico, el rechazo de una cantidad negativa y la invalidación temporal de un cierre. La prueba de modificación termina con `ROLLBACK` y no altera las ventas.

Consulta [Cómo probar](docs/Como_Probar.md) para crear la conexión, instalar, consultar resultados y preparar la demostración en SQL Developer.

## Archivos del proyecto

| Archivo | Uso |
|---|---|
| [`scripts/00_base_proyecto.sql`](scripts/00_base_proyecto.sql) | Ocho tablas y diez conciertos ficticios con ventas de distinto volumen. |
| [`scripts/01_schema.sql`](scripts/01_schema.sql) | Cierre, desglose, auditoría y secuencia. |
| [`scripts/02_package.sql`](scripts/02_package.sql) | Reglas del cierre, funciones y dos cursores privados. |
| [`scripts/03_triggers.sql`](scripts/03_triggers.sql) | Validación por fila e historial de operaciones por sentencia. |
| [`scripts/04_wrappers.sql`](scripts/04_wrappers.sql) | Dos procedimientos y dos funciones independientes que delegan al package. |
| [`scripts/05_demo.sql`](scripts/05_demo.sql) | Demostración verificable con resultados esperados. |
| [`scripts/06_demo_presentacion.sql`](scripts/06_demo_presentacion.sql) | Demostración oral de cinco minutos, ejecutable una sola vez con F5 y revertida al finalizar. |

Los documentos de entrega tienen **un formato por finalidad**:

- [Informe final (DOCX)](docs/Informe_Final_Evaluacion_2.docx)
- [Presentación limpia para exponer o importar en Canva (PPTX)](docs/Presentacion_Evaluacion_2.pptx)
- [Guía de estudio para ambos integrantes (DOCX)](docs/Guia_Estudio_Exposicion.docx)
- [Guion completo y demostración para dos integrantes (DOCX)](docs/Guion_Completo_Presentacion.docx)

La presentación explica el problema, el flujo y por qué se usan procedimientos, funciones, cursores, package y triggers. El informe incorpora el diagrama y el código como anexo. La guía empieza desde los conceptos básicos de Oracle SQL y PL/SQL. El guion separa la exposición cronometrada, la demostración en SQL Developer y las respuestas para las preguntas del profesor.

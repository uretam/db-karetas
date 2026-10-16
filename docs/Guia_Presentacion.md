# Guía de presentación — Evaluación Parcial 2

**Proyecto:** cierre comercial de eventos de Karetas. **Presentan:** dos integrantes. La pauta evalúa individualmente, así que los dos deben poder responder las preguntas de todas las secciones, aunque se repartan las intervenciones. Ajusten el tiempo al límite que indique el docente; estas seis diapositivas son una secuencia para ensayar.

## Diapositiva 1. Problema y relevancia

**En pantalla:** `EVENTO + BOLETO + DETALLEVENTA → cierre por evento`, y una frase: «¿Qué eventos terminaron y cuáles tienen ventas revisables?».

**Integrante A:** «Karetas registra eventos, boletos y ventas en tablas separadas. Después de un evento, una persona necesita conocer cuántas entradas se vendieron, cuánto dinero quedó registrado y si existen datos suficientes para cerrar su registro comercial. Repetir consultas manuales para cada evento consume tiempo y puede dejar eventos sin revisar».

**Integrante B:** «Nuestro sistema procesa eventos terminados y deja un resultado guardado: **CERRADO** cuando se pudo consolidar la venta, u **OBSERVADO** cuando falta información que requiere revisión. El impacto esperado es una revisión uniforme, trazable y repetible. En la base entregada hay 56 eventos pasados y 52 con ventas; también hay eventos sin ventas o sin boletos, por lo que podemos mostrar ambos resultados».

**Idea que deben dominar:** se consolidan registros comerciales disponibles. El cierre no certifica pagos bancarios ni asistencia, porque la base no contiene esos datos.

## Diapositiva 2. Qué hace el proceso

**En pantalla:** un flujo de cinco cajas: `Evento terminado → Validar → Consolidar ventas por categoría → Guardar detalle y estado → Consultar cierre`.

**Integrante B:** «El usuario solicita cerrar un evento. Primero verificamos que exista y que su fecha ya haya pasado. Luego examinamos sus boletos y detalles de venta, calculamos entradas e importes por categoría y guardamos el encabezado, el detalle y el estado. La ejecución para todos los eventos pendientes aplica el mismo proceso a cada evento».

**Integrante A:** «Por ejemplo, el evento **400** tiene **47 entradas vendidas** por **$43.500.000**: VIP 14/$27.000.000, Platea A 12/$9.500.000 y Platea B 21/$7.000.000. Es un caso para mostrar el detalle y el total. El evento **300** no tiene boletos y debe quedar **OBSERVADO** con ese motivo; el **100** tiene boletos, pero no ventas, y también debe quedar observado. Reprocesar un evento actualiza su resultado, sin duplicar filas».

**Límite del cálculo:** el importe por evento sale de `DETALLEVENTA.cantidad × DETALLEVENTA.precio`, relacionado con `BOLETO` y `EVENTO`. Algunas ventas incluyen varios eventos; por eso no se asigna `VENTA.cobro_extra` al total de un solo evento.

## Diapositiva 3. Procedimientos, funciones y cursores

**En pantalla:** una tabla pequeña de responsabilidades, con un ejemplo de llamada y un resultado; el código completo queda en el anexo del informe.

**Integrante A:** «`SP_CERRAR_EVENTO(p_id_evento)` recibe un ID de evento, valida y escribe el resultado. `SP_CERRAR_PENDIENTES`, sin parámetros, recorre los eventos terminados pendientes para procesar muchos en una ejecución. Son procedimientos porque ejecutan tareas y modifican varias tablas. Un cursor recorre esos eventos; otro recorre las categorías del evento para generar el desglose».

**Integrante B:** «`FN_TOTAL_VENDIDO(p_id_evento)` y `FN_MONTO_VENTAS(p_id_evento)` calculan valores reutilizables. `FN_CANTIDAD_PENDIENTES`, sin parámetros, cuenta los eventos pendientes. Una función devuelve un valor y puede utilizarse en un `SELECT` y desde PL/SQL. El procedimiento se invoca desde un bloque PL/SQL o con `CALL`; no se usa como expresión de una consulta. `scripts/04_wrappers.sql` muestra también las versiones independientes de estos objetos».

**Dos líneas de código legibles para proyectar:**

```sql
BEGIN pkg_cierre_eventos.sp_cerrar_evento(400); END;
/
SELECT pkg_cierre_eventos.fn_monto_ventas(400) FROM dual;
```

**Pregunta útil:** «¿Por qué cursor si `SUM` puede sumar ventas?». **Respuesta:** «Usamos `SUM` para cálculos agregados simples; el cursor sirve cuando hay que ejecutar una operación por cada evento o construir una fila de detalle por categoría».

## Diapositiva 4. Package

**En pantalla:** `PKG_CIERRE_EVENTOS` con dos zonas: **especificación pública** (operaciones que invoca el usuario) y **cuerpo** (implementación y rutinas privadas).

**Integrante B:** «`PKG_CIERRE_EVENTOS` reúne el cierre individual, el cierre masivo y las funciones de consulta. Su especificación define qué operaciones puede usar otro programa. En el cuerpo se implementan esas operaciones y se dejan privados `p_validar_evento` y los cursores internos».

**Integrante A:** «Así ambos procedimientos aplican las mismas reglas de cierre y los cálculos pueden reutilizarse. La ventaja es tener una interfaz clara y mantener una sola implementación. La dificultad es que modificar una regla compartida exige revisar y volver a probar las operaciones que la usan».

**Para recordar:** un package es el contenedor; los procedimientos hacen tareas; las funciones entregan valores; los cursores permiten recorrer filas dentro del procesamiento.

## Diapositiva 5. Triggers

**En pantalla:** dos columnas: `Por fila → validar cantidad y precio` y `Por sentencia → registrar operación`.

**Integrante A:** «`TRG_DETALLEVENTA_FILA` se activa por cada fila insertada, modificada o eliminada en `DETALLEVENTA`. Ante inserciones y modificaciones rechaza cantidades o precios no positivos. Si ya hay un cierre del evento, lo marca `OBSERVADO` con el motivo `Ventas modificadas; reprocesar cierre`, porque el resumen guardado pudo quedar desactualizado. Aquí sí se pueden consultar `:NEW` y `:OLD`».

**Integrante B:** «`TRG_DETALLEVENTA_AUDITORIA` registra usuario, fecha y tipo de operación realizada sobre la tabla. Se ejecuta una vez por sentencia SQL, aunque afecte varias filas. No puede leer `:NEW` o `:OLD` de cada fila. Su ventaja es dejar trazabilidad automática; su costo es agregar trabajo a las operaciones sobre la tabla, así que debe mantenerse pequeño».

**Aclaración para preguntas:** una operación rechazada se revierte junto con los cambios y su auditoría transaccional. Una venta modificada después de un cierre lo deja `OBSERVADO` hasta que se vuelva a procesar. El cierre no es una conciliación bancaria.

## Diapositiva 6. Demostración y conclusión

**En pantalla:** tres pasos, cada uno con una consulta de resultado. El código está en `scripts/01_schema.sql` a `scripts/04_wrappers.sql`; la demostración está en `scripts/05_demo.sql`. Ejecútenla desde una copia de prueba de la base y muestren la salida, sin proyectar páginas completas de código.

1. **Integrante B — caso normal:** ejecutar el cierre individual del evento **400** y consultar su estado, sus **47 entradas**, sus **$43.500.000** y sus tres categorías. Explicar de dónde sale cada cifra.
2. **Integrante A — caso observado:** ejecutar el cierre del evento **300** y mostrar `OBSERVADO` con motivo «sin boletos». Si el tiempo alcanza, mostrar también el evento **100**, con boletos y sin ventas.
3. **Integrante A — control automático:** intentar insertar o actualizar un `DETALLEVENTA` con cantidad o precio no positivo dentro de una transacción de prueba. Mostrar el error del trigger. **Integrante B:** mostrar una operación válida y la fila de auditoría; si afecta un cierre anterior, mostrar su estado `OBSERVADO` y luego reprocesarlo. Revertir o limpiar los datos de prueba.

**Si el docente pide procesamiento masivo:** ejecutar el procedimiento sin parámetros sobre una base recién preparada o consultar sus resultados ya generados. Explicar que el cursor recorre eventos terminados pendientes y llama al cierre individual, por lo que aplica las mismas reglas.

**Integrante A, cierre:** «El proyecto convierte los datos de ventas de Karetas en un resultado por evento, con detalle, estado y motivo de revisión. Los procedimientos coordinan el trabajo y las funciones entregan los cálculos».

**Integrante B, cierre:** «El package organiza esas operaciones; los cursores recorren los eventos y categorías; los triggers validan datos y registran cambios. Una siguiente etapa podría permitir revisar observaciones y registrar la decisión de un responsable».

## Preguntas que deben poder responder ambos

| Pregunta | Respuesta breve |
|---|---|
| ¿Qué significa «cerrar»? | Consolidar las ventas registradas de un evento terminado y guardar su estado y detalle. No significa cobrar ni conciliar con un banco. |
| ¿Qué recibe y qué produce el procedimiento individual? | Recibe el ID del evento; valida, calcula y guarda el cierre o la observación. |
| ¿Qué hace el procedimiento sin parámetros? | Recorre eventos terminados pendientes y ejecuta el proceso individual para cada uno. |
| ¿Por qué hay funciones? | Para reutilizar cálculos como entradas e importe vendido; pueden probarse con un `SELECT`. |
| ¿Por qué hay cursores? | Para procesar una fila de evento o categoría a la vez cuando se necesita una acción individual. |
| ¿Qué va en la especificación del package? | Las operaciones públicas; el cuerpo contiene su código y las rutinas privadas. |
| ¿Cuál es la diferencia entre ambos triggers? | El trigger por fila inspecciona los valores de cada detalle; el de sentencia registra una operación por instrucción SQL. |
| ¿Por qué el evento 300 queda observado? | No tiene boletos configurados, por lo que falta información para producir un cierre comercial completo. |
| ¿Qué ocurre si se ejecuta dos veces? | El cierre se actualiza según la regla definida y no se duplican encabezados o detalles. |
| ¿Qué pasa si se cambia una venta después del cierre? | El trigger marca el cierre `OBSERVADO` con motivo de reproceso; al ejecutar el procedimiento de nuevo se recalculan los importes. |
| ¿Por qué el procedimiento no hace `COMMIT`? | La aplicación o el bloque que lo llama controla la transacción completa; puede confirmar o revertir según el resultado. |
| ¿Por qué excluyen `cobro_extra`? | Una venta puede incluir boletos de distintos eventos y el esquema no define cómo repartir ese cargo. |
| ¿Se puede saber qué reserva se pagó? | No de forma confiable: la base no vincula cada reserva con una venta. |

**Ensayo obligatorio:** cada integrante debe poder abrir un script del proyecto y señalar dónde se valida, dónde se calcula y dónde se guarda el resultado. Ensayen los tres casos sin leer esta guía en voz alta.

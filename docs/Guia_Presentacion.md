# Guía para presentar Karetas — Evaluación Parcial 2

**Tema:** cierre comercial de eventos. **Presentan:** dos integrantes. La pauta evalúa **individualmente**: ambos deben poder explicar el problema, los procedimientos y funciones, el package, los triggers y la conclusión, aunque se repartan el relato. Ensayen estas seis diapositivas con sus propias palabras.

## Diapositiva 1 — El problema

**En pantalla:** `Ventas dispersas → cierre por evento → CERRADO / OBSERVADO`. Una sola frase: «¿Qué eventos terminados tienen sus ventas revisadas y cuáles requieren atención?».

**Integrante A:** «Karetas guarda eventos, boletos y ventas en varias tablas. Después de un evento, la empresa necesita conocer cuántas entradas vendió y cuánto dinero quedó registrado. Revisar cada evento manualmente puede dejar casos pendientes o producir resultados inconsistentes».

**Integrante B:** «Proponemos un cierre comercial: el sistema reúne los detalles vendidos, guarda un resumen y un desglose por categoría, y deja el evento `CERRADO` u `OBSERVADO` con un motivo. En los datos entregados hay 56 eventos pasados: 52 con ventas y cuatro sin ellas. El resultado permite saber cuáles fueron procesados y cuáles necesitan revisión».

**Idea clave:** se revisan los registros comerciales disponibles. Este cierre no certifica pagos bancarios ni asistencia del público.

## Diapositiva 2 — Un caso que explica para qué sirve

**En pantalla:** una tabla simple del festival de prueba, evento `9000`:

| Categoría | Ventas | Entradas | Importe |
|---|---:|---:|---:|
| VIP | 50 | 500 | $15.000.000 |
| Platea A | 30 | 300 | $6.000.000 |
| Platea B | 20 | 200 | $2.000.000 |
| **Total** | **100** | **1.000** | **$23.000.000** |

**Integrante B:** «Este festival ficticio tiene capacidad para 2.500 personas. Cargamos 100 ventas de 10 entradas cada una. El proceso calcula 1.000 entradas y $23 millones y guarda el detalle por las tres categorías. Es un ejemplo de volumen que podemos comprobar, no una cifra puesta manualmente en el cierre».

**Integrante A:** «El proceso también toma decisiones: el evento 300 queda `OBSERVADO` porque no tiene boletos; el 100 tiene boletos, pero no ventas, así que queda observado con otro motivo. Cuando se vuelve a procesar un evento, el cierre se actualiza sin duplicarse».

**Flujo para explicar señalando la pantalla:** `Solicitar cierre → validar evento → calcular ventas → guardar detalle y estado → consultar resultado`.

## Diapositiva 3 — Procedimientos, funciones y cursores

**En pantalla:** `Procedimiento = hace una tarea` · `Función = devuelve un valor` · `Cursor = recorre filas`.

**Integrante A:** «`SP_CERRAR_EVENTO(id)` recibe un evento, valida que terminó y guarda el cierre. `SP_CERRAR_PENDIENTES`, sin parámetros, procesa muchos eventos en una ejecución. Usa un cursor que entrega los eventos pendientes uno a uno; el cierre individual usa otro cursor para guardar el detalle de cada categoría con ventas. Son procedimientos porque ejecutan y guardan el proceso completo».

**Integrante B:** «`FN_TOTAL_VENDIDO(id)` y `FN_MONTO_VENTAS(id)` devuelven cantidad e importe de un evento. `FN_CANTIDAD_PENDIENTES`, sin parámetros, devuelve cuántos eventos quedan por procesar. Usamos funciones porque esos números se necesitan tanto dentro del cierre como en consultas `SELECT`. Para sumar importes usamos `SUM`; el cursor se reserva para hacer una acción por cada evento o categoría».

**Fragmento 1 que conviene mostrar:** en `scripts/02_package.sql`, las tres líneas del `FOR r IN c_pendientes LOOP ... sp_cerrar_evento(r.id_evento) ... END LOOP;`. Señalen que cada fila del cursor llama al mismo procedimiento individual.

**Fragmento 2 que conviene mostrar:** en el mismo archivo, `FN_MONTO_VENTAS`: el `SUM(d.cantidad * d.precio)`, la relación `DETALLEVENTA → BOLETO` y `RETURN v_monto`. Si el profesor pide ver su uso desde SQL, ejecuten `SELECT pkg_cierre_eventos.fn_monto_ventas(400) FROM dual;` sobre los datos originales.

## Diapositiva 4 — Por qué usamos un package

**En pantalla:**

```text
PKG_CIERRE_EVENTOS
├─ Público: cerrar un evento, cerrar pendientes, consultar totales
└─ Privado: validar evento y recorrer eventos/categorías
```

**Integrante B:** «La especificación del package declara lo que pueden llamar otros programas: dos procedimientos y tres funciones. El cuerpo contiene su código y los elementos privados, como `p_validar_evento` y los cursores. Esto deja una entrada clara para el cierre».

**Integrante A:** «El proceso masivo llama al mismo cierre individual, por eso no repetimos las reglas. La ventaja es mantener juntas las operaciones relacionadas; el cuidado es volver a probar las demás operaciones cuando cambiamos una regla compartida».

**Aclaración si preguntan por “constructores”:** en esta pauta se refiere a componentes públicos y privados del package. Las funciones de solo lectura se pueden usar en `SELECT`; los procedimientos se ejecutan desde PL/SQL o mediante el cliente SQL.

## Diapositiva 5 — Por qué usamos triggers

**En pantalla:** `Por fila: validar y avisar que un cierre quedó desactualizado` · `Por sentencia: registrar la operación`.

**Integrante A:** «`TRG_DETALLEVENTA_FILA` se ejecuta por cada fila insertada, modificada o eliminada. Si se inserta o modifica, exige cantidad entera positiva y precio positivo. Si cambian detalles de un evento ya cerrado, lo marca `OBSERVADO` para que se recalcule. Este trigger puede usar `:NEW` y `:OLD`, según la operación».

**Integrante B:** «`TRG_DETALLEVENTA_AUDITORIA` se ejecuta una vez por instrucción SQL sobre `DETALLEVENTA`, aunque afecte muchas filas. Registra la operación, el usuario y el momento. Sirve para saber que hubo un cambio. No guarda los valores de cada fila, porque es un trigger por sentencia».

**Fragmento 3 que conviene mostrar:** en `scripts/03_triggers.sql`, dos recortes breves uno al lado del otro: la condición `:NEW.cantidad <= 0 OR :NEW.precio <= 0` con `RAISE_APPLICATION_ERROR`, y el `INSERT INTO auditoria_detalle_venta` del trigger por sentencia. Debajo pongan «por fila» y «por sentencia»; no proyecten el archivo completo.

**Idea clave:** si una venta cambia, el cierre guardado puede quedar viejo. El trigger lo señala; el procedimiento de cierre vuelve a calcularlo cuando se ejecuta.

## Diapositiva 6 — Demostración breve y conclusión

**En pantalla:** tres resultados grandes, sin mostrar los scripts completos.

1. **Integrante B — volumen:** mostrar la salida de `scripts/06_caso_masivo.sql`: `100 ventas`, `1000 entradas`, `$23.000.000`, `3 categorías`, estado `CERRADO`. El script crea este caso de prueba y lo revierte al terminar.
2. **Integrante A — revisión:** mostrar desde `scripts/05_demo.sql` el evento 300 `OBSERVADO` por falta de boletos y el 100 `OBSERVADO` por falta de ventas. Señalar que ambos tienen motivo distinto.
3. **Ambos — triggers:** mostrar el rechazo `ORA-20020` a una cantidad negativa y, para una operación válida, el cambio a `OBSERVADO` junto con una fila de auditoría. Esa modificación de prueba se revierte.

**Integrante A, conclusión:** «El procedimiento convierte ventas dispersas en un cierre por evento, con cantidades, importes y un estado que indica si hace falta revisar algo. Los cursores procesan eventos y categorías; las funciones entregan los cálculos».

**Integrante B, conclusión:** «El package organiza las operaciones públicas y privadas, mientras los triggers validan cambios y registran actividad. Así Karetas puede repetir el cierre y detectar cuándo un resultado necesita actualizarse».

## Qué mostrar del código y qué dejar fuera de las diapositivas

**Mostrar solo tres fragmentos:** (1) el bucle del cursor que llama al cierre individual; (2) el cálculo de `FN_MONTO_VENTAS`; (3) la comparación corta de los dos triggers. El diagrama del package se explica sin más código.

**Dejar en el informe y el repositorio:** el DDL de tablas nuevas, la lógica para repetir la instalación, las comprobaciones automáticas, las consultas largas y los bloques de limpieza. Son necesarios para ejecutar y verificar el proyecto, pero quitarían tiempo a la explicación del problema y de las decisiones. Si el profesor pide verlos, abran los archivos correspondientes.

## Preguntas para ensayar entre los dos

| Pregunta | Respuesta en lenguaje simple |
|---|---|
| ¿Por qué hace falta este proceso y no una sola consulta? | Una consulta da un número en ese momento. El cierre guarda resultado, detalle, estado, fecha y motivo para saber qué eventos fueron revisados. |
| ¿Qué significa `OBSERVADO`? | El evento se procesó, pero falta información o cambió una venta; una persona debe revisarlo o volver a ejecutar el cierre. |
| ¿Qué pasa si se ejecuta dos veces? | Si no existe un cierre, se inserta; si ya existe, se actualiza. El detalle se reemplaza. No se duplican filas. |
| ¿Por qué un cursor? | Para pasar por cada evento pendiente y luego por cada categoría vendida, aplicando una acción a cada fila. |
| ¿Para qué sirve una función? | Calcula y devuelve un valor que se puede reutilizar en el proceso y en un `SELECT`. |
| ¿Qué es público y privado en el package? | Público es lo que otros programas pueden llamar; privado son pasos internos como validar y recorrer datos. |
| ¿Por qué dos triggers? | Uno ve los datos de cada fila y puede rechazarlos; el otro anota una operación una sola vez. |
| ¿Por qué el evento 100 queda observado? | Tiene boletos, pero no detalles de venta que consolidar. No afirmamos que sea un error o una pérdida. |
| ¿De dónde salen los $23 millones? | VIP: $15 millones; Platea A: $6 millones; Platea B: $2 millones. Se suma cantidad por precio de cada detalle. |
| ¿Incluyen `COBRO_EXTRA`? | No: una venta puede incluir eventos distintos y la base no define cómo repartir ese cargo. |
| ¿El cierre confirma pagos? | No. Resume ventas registradas; la base no contiene pagos bancarios ni vincula cada reserva con una venta. |

**Ensayo final:** que cada integrante explique el caso de 100 ventas, señale los tres fragmentos y responda por qué cada objeto PL/SQL ayuda al cierre. La presentación se califica individualmente.

# Karetas: guía breve para estudiar y exponer

**Evaluación Parcial 2 — 20 de octubre de 2026**  
**Maximiliano Ureta y Francisco Ramirez · Sección 004D · Docente Marco Japke**

Esta guía acompaña la presentación. La exposición se puede hacer en **6 a 7 minutos**. La pauta asigna el **60 % de esta evaluación a la presentación** y evalúa a cada integrante individualmente. Repártanse las frases, pero ambos deben poder contestar las preguntas de la sección final.

## 1. La idea en treinta segundos

> «Karetas registra eventos y ventas de entradas, pero al terminar un evento la información queda repartida entre varias tablas. Proponemos un cierre comercial que reúne las entradas e importes registrados, guarda un resumen por categoría y deja cada evento `CERRADO` u `OBSERVADO` con un motivo. Si cambia una venta después del cierre, el sistema avisa que el resultado debe revisarse».

**Problema concreto:** sin ese proceso, alguien debe juntar y revisar ventas de cada evento manualmente; no queda un resultado guardado con estado, motivo, fecha y usuario. **Utilidad:** la empresa puede consultar qué eventos ya procesó y cuáles requieren revisión. Se trata de ventas registradas, **no** de confirmación bancaria ni de asistencia del público.

## 2. Los datos: seguir una sola entrada

```text
EVENTO (qué se realizó)
   ↑
BOLETO (evento y categoría a los que pertenece la entrada)
   ↑
DETALLEVENTA (cantidad y precio realmente registrados)
   ↓
CIERRE_EVENTO (resultado general) + CIERRE_CATEGORIA (desglose)
```

`VENTA` identifica la operación comercial y contiene sus detalles. Para calcular un evento, el código sigue `DETALLEVENTA → BOLETO → EVENTO`. Suma `DETALLEVENTA.CANTIDAD` para contar entradas y `DETALLEVENTA.CANTIDAD × DETALLEVENTA.PRECIO` para el importe. No cuenta filas de `VENTA`: una venta puede incluir varias entradas. No usa `RESERVA` como pago; una reserva no demuestra que se concretó una venta. No asigna `COBRO_EXTRA` a un evento porque una venta puede contener boletos de varios eventos y la base no establece cómo repartir ese cobro.

**Ejemplo que deben dominar:** el festival temporal, evento 9000, tiene 100 ventas de 10 entradas cada una. Son **1.000 entradas** y **$23.000.000**:

- VIP: 50 ventas → 500 entradas → $15.000.000.
- Platea A: 30 ventas → 300 entradas → $6.000.000.
- Platea B: 20 ventas → 200 entradas → $2.000.000.
- Total: 100 ventas → 1.000 entradas → $23.000.000.

El evento 9000 existe **solo durante** `scripts/06_caso_masivo.sql`: la prueba lo crea, verifica el cierre y lo revierte. En la base original, `scripts/05_demo.sql` procesa 56 eventos pasados: **52 CERRADO** y **4 OBSERVADO**. El evento 400 queda cerrado con 47 entradas y $43.500.000; el 300 se observa por falta de boletos y el 100 por falta de ventas.

## 3. Qué hace cada pieza de PL/SQL

**Función = devuelve un valor.** `FN_MONTO_VENTAS(id)` devuelve el importe; `FN_TOTAL_VENDIDO(id)` devuelve entradas; `FN_CANTIDAD_PENDIENTES` devuelve cuántos eventos hay que revisar. Se pueden reutilizar dentro del cierre y desde `SELECT`.

**Procedimiento = hace una tarea.** `SP_CERRAR_EVENTO(id)` valida, calcula y guarda un cierre. `SP_CERRAR_PENDIENTES`, sin parámetro, procesa todos los eventos pendientes.

**Cursor = recorre filas una por una.** `c_pendientes` permite llamar al cierre individual por cada evento; `c_categorias` permite guardar un desglose por cada categoría vendida. Para sumar importes se usa `SUM` en SQL, no un cursor.

**Package = reúne operaciones relacionadas.** `PKG_CIERRE_EVENTOS` declara públicos dos procedimientos y tres funciones; deja privados la validación y los cursores. El proceso masivo reutiliza el individual.

**Trigger por fila = se activa por cada detalle afectado.** `TRG_DETALLEVENTA_FILA` exige cantidad entera y precio positivos; si cambió una venta de un evento procesado, marca su cierre `OBSERVADO`.

**Trigger por sentencia = se activa una vez por instrucción SQL.** `TRG_DETALLEVENTA_AUDITORIA` registra operación, usuario y fecha. No registra el antes/después de cada fila.

La especificación del package es la **parte pública**: lo que otro programa puede llamar. El cuerpo contiene la implementación y las piezas **privadas** (`p_validar_evento`, `c_pendientes`, `c_categorias`). La pauta llama a esto «constructores públicos y privados»; para explicar este proyecto, digan **componentes públicos y privados**.

`scripts/04_wrappers.sql` agrega dos procedimientos y dos funciones **independientes** con y sin parámetros. Son entradas breves que llaman al package; demuestran la exigencia de la pauta sin copiar las reglas. Por ejemplo, `FN_MONTO_EVENTO(400)` tiene parámetro y `FN_PENDIENTES()` no. Una función se puede consultar con `SELECT`; un procedimiento se ejecuta desde PL/SQL o con `EXEC` del cliente, no como columna de un `SELECT`.

## 4. Guion oral por diapositiva

Las frases son un apoyo, no un texto para leer palabra por palabra. Practiquen señalando el dibujo o el número al que se refieren. **M = Maximiliano; F = Francisco.**

### 1. Título y pregunta

**M:** «Karetas administra eventos y vende entradas. Al terminar un evento, necesita saber cuántas se vendieron y qué importe quedó registrado». **F:** «Queremos que ese resultado quede guardado y que los casos incompletos sean visibles».

### 2. Problema y flujo

**F:** «Los datos están repartidos entre evento, boleto y detalle de venta. El cierre los reúne y guarda estado, motivo y desglose». **M:** «Tomamos ventas registradas; una reserva por sí sola no demuestra pago».

### 3. Caso de 1.000 entradas

**M:** «Generamos cien ventas, diez entradas por venta. El procedimiento no recibe $23 millones escritos a mano: los calcula desde cantidades y precios». **F:** «Quedan 500 VIP, 300 Platea A y 200 Platea B; el desglose permite comprobar el total».

### 4. Procedimientos, funciones y cursores

**F:** «El procedimiento con ID cierra un evento; el procedimiento sin parámetro recorre los pendientes mediante un cursor. Otro cursor guarda cada categoría». **M:** «Las funciones devuelven entradas, importe o cantidad pendiente. Las usamos para calcular y también para consultar».

### 5. Package

**M:** «El package reúne el cierre individual, el masivo y las funciones. La especificación muestra lo público; el cuerpo contiene la validación y los cursores privados». **F:** «El masivo llama al mismo cierre individual: mantenemos una sola regla en vez de repetirla».

### 6. Triggers

**F:** «El trigger por fila comprueba cada cantidad y precio. Si una venta cambia después del cierre, lo marca OBSERVADO». **M:** «El trigger por sentencia registra una operación una vez, con usuario y fecha. Después volvemos a ejecutar el procedimiento para recalcular».

### 7. Resultado y conclusión

**M:** «La prueba original dejó 52 eventos cerrados y cuatro observados con motivo; el festival se cerró con mil entradas». **F:** «Procedimientos y funciones calculan y guardan; package organiza; triggers detectan cambios. El resultado es un control comercial repetible, con casos que se pueden revisar».

**Transición importante:** `OBSERVADO` significa «requiere revisión o reproceso», no «se perdió dinero». Si el profesor les pide menos tiempo, mantengan las diapositivas 1, 3, 4, 5, 6 y 7; expliquen el flujo de la 2 dentro de la 1.

## 5. Preguntas probables del profesor

**¿Por qué no basta con un `SELECT` que sume ventas?** Porque además del número guardamos estado, motivo, fecha, usuario y desglose. Si una venta cambia, se sabe que el cierre guardado necesita actualización.

**¿Por qué 100 ventas resultan en 1.000 entradas?** Cada uno de los cien detalles tiene `CANTIDAD = 10`. Sumamos cantidades, no el número de ventas.

**¿Dónde está el procesamiento masivo?** `SP_CERRAR_PENDIENTES` recorre con `c_pendientes` todos los eventos terminados que no estén cerrados y llama a `SP_CERRAR_EVENTO` para cada uno. El caso de mil entradas prueba volumen de ventas en un solo evento; `demo` prueba el lote de 56 eventos.

**¿Por qué una función y por qué un procedimiento?** La función devuelve un dato reutilizable, como el monto. El procedimiento coordina varias acciones y guarda el cierre. Hay versiones con ID y sin parámetro, según lo que se quiera calcular o procesar.

**¿Qué aporta el package si existen procedimientos independientes?** Es el núcleo de la lógica y separa una interfaz pública de pasos privados. Los objetos independientes de `04_wrappers.sql` delegan al package, así que no repiten la implementación.

**¿Para qué sirve el cursor si SQL ya tiene `SUM`?** `SUM` calcula el total. El cursor sirve cuando debemos **hacer algo por cada fila**: cerrar cada evento o guardar cada categoría.

**¿Qué diferencia hay entre ambos triggers?** El de fila ve `:NEW` y `:OLD`, por eso puede validar cada detalle y detectar el evento afectado. El de sentencia registra una operación SQL una vez, aunque esa instrucción afecte muchas filas o ninguna.

**¿Qué pasa si se modifica una venta después de cerrar?** El trigger marca el cierre `OBSERVADO`; el procedimiento se vuelve a ejecutar y recalcula importes y categorías. No recalculamos automáticamente por cada fila cambiada.

**¿Qué pasa al ejecutar dos veces el cierre?** Si ya existe una fila en `CIERRE_EVENTO`, se actualiza y se reemplaza el desglose. La clave por evento impide duplicar el cierre.

**¿Por qué el evento 100 o el 300 queda observado?** El 100 tiene boletos pero no ventas registradas; el 300 no tiene boletos configurados. Son motivos distintos para que alguien investigue.

**¿El sistema verifica pagos reales?** No. La base del curso no contiene conciliación bancaria. El alcance es un cierre de los detalles de venta registrados.

**¿El festival queda guardado para siempre?** No. El caso 9000 es una prueba temporal; `ROLLBACK TO` deshace sus ventas, boletos y cierre después de verificar los resultados.

## 6. Demostración y ensayo de última hora

En Ubuntu, dentro de `db-karetas`, ejecuten una vez:

```bash
bash scripts/run_local.sh demo
bash scripts/run_local.sh masivo
```

Busquen estas frases en la salida: `OK: 56 eventos, 52 CERRADOS, 4 OBSERVADOS` y `OK: 100 ventas, 1000 entradas, $23.000.000`. El segundo comando revierte el festival al terminar. Durante la exposición pueden mostrar las cifras de la diapositiva 7; ejecuten los comandos en vivo solo si el docente lo pide y el equipo ya está listo.

Ensayo sugerido: cada uno explica **todas** estas cinco frases sin mirar la guía: (1) problema y dato de origen, (2) procedimiento frente a función, (3) para qué sirve cada cursor, (4) público frente a privado, (5) trigger de fila frente a sentencia. Después ensayen el guion completo una vez y háganse mutuamente tres preguntas de la sección anterior.

**Dónde está cada cosa si piden abrir GitHub:** `scripts/02_package.sql` contiene procedimientos, funciones, cursores y package; `scripts/03_triggers.sql` contiene los dos triggers; `scripts/04_wrappers.sql` muestra objetos independientes; `scripts/05_demo.sql` y `scripts/06_caso_masivo.sql` son las pruebas. El informe completo está en `docs/Informe_Final_Evaluacion_2.pdf`.

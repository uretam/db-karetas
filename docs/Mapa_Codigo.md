# Mapa del código para estudiar y presentar

El caso principal es este: un evento ya terminó. Karetas necesita sumar sus entradas vendidas, calcular el importe por categoría y guardar si quedó **CERRADO** u **OBSERVADO**. Para un cierre comercial se usan ventas de `DETALLEVENTA`; una reserva no demuestra un pago.

## La ruta más corta para comprenderlo

1. Lea el bloque público al comienzo de [`02_package.sql`](../scripts/02_package.sql). Es una lista de operaciones disponibles, todavía sin su implementación.
2. Busque `sp_cerrar_evento` en el cuerpo del mismo archivo. Siga este orden: validar evento → contar boletos y ventas → llamar funciones → decidir estado → insertar o actualizar cierre → recorrer categorías y guardar detalle.
3. Busque `sp_cerrar_pendientes`. Su cursor selecciona eventos terminados que aún requieren revisión; el `FOR` llama al procedimiento individual para cada evento.
4. Lea [`03_triggers.sql`](../scripts/03_triggers.sql). El trigger de fila revisa cada cantidad y precio; el de sentencia registra una operación completa.
5. Ejecute [`06_caso_masivo.sql`](../scripts/06_caso_masivo.sql). Genera 100 ventas de 10 entradas, muestra el cierre de 1.000 entradas y revierte el caso de prueba.

El SQL original [`db-karetas.sql`](../db-karetas.sql) crea los datos entregados por el profesor. [`01_schema.sql`](../scripts/01_schema.sql) crea solo tres tablas de resultados y una secuencia. [`04_wrappers.sql`](../scripts/04_wrappers.sql) contiene procedimientos y funciones independientes que llaman al package; permiten demostrar objetos con y sin parámetros sin duplicar sus reglas. [`05_demo.sql`](../scripts/05_demo.sql) verifica la implementación con los datos originales. **No es necesario exponer cada línea de instalación o prueba durante la presentación.**

## Qué hace cada objeto

| Objeto | Entrada | Acción o resultado | Pregunta para explicarlo |
|---|---|---|---|
| `sp_cerrar_evento` | ID de evento | Valida, calcula y guarda estado y detalle. | ¿Por qué es una tarea y no solo un cálculo? |
| `sp_cerrar_pendientes` | Sin parámetros | Recorre muchos eventos y llama al anterior. | ¿Dónde ocurre el procesamiento masivo? |
| `fn_total_vendido` | ID de evento | Devuelve cantidad de entradas. | ¿Por qué se suma `d.cantidad`? |
| `fn_monto_ventas` | ID de evento | Devuelve `SUM(cantidad * precio)` del detalle. | ¿Por qué no usamos `BOLETO.precio` o `cobro_extra`? |
| `fn_cantidad_pendientes` | Sin parámetros | Devuelve cuántos eventos terminados no están CERRADOS. | ¿Qué significa pendiente si está OBSERVADO? |
| `c_pendientes` y `c_categorias` | Uno sin parámetros; otro con ID | Recorren eventos y categorías, respectivamente. | ¿Cuándo sirve `FOR ... LOOP`? |
| `PKG_CIERRE_EVENTOS` | Agrupa los anteriores | Declara públicos los cinco subprogramas y deja privados cursores y validación. | ¿Qué ve un programa externo? |
| `TRG_DETALLEVENTA_FILA` | Fila nueva o antigua | Rechaza valores no positivos; marca un cierre afectado como OBSERVADO. | ¿Para qué sirven `:NEW` y `:OLD`? |
| `TRG_DETALLEVENTA_AUDITORIA` | Sentencia INSERT, UPDATE o DELETE | Guarda una entrada de auditoría por sentencia. | ¿Por qué no conoce cada fila? |

## Tres fragmentos que sí conviene mostrar

**La llamada a una tarea:**

```sql
BEGIN
  pkg_cierre_eventos.sp_cerrar_evento(9000);
END;
/
```

**La consulta de una función:**

```sql
SELECT pkg_cierre_eventos.fn_total_vendido(9000) AS entradas,
       pkg_cierre_eventos.fn_monto_ventas(9000) AS importe
FROM dual;
```

**La idea del cursor:**

```sql
FOR r IN c_pendientes LOOP
  sp_cerrar_evento(r.id_evento);
END LOOP;
```

Un procedimiento se ejecuta desde PL/SQL, `EXEC` o `CALL`; una función puede devolver un valor en `SELECT`. El ejemplo del evento 9000 existe durante la ejecución de `06_caso_masivo.sql` y se revierte al final. Para consultar manualmente después de ejecutar el ejemplo, use el evento 400 de los datos originales, que permanece guardado tras `demo`.

## Términos del código que parecen nuevos

- `SELECT ... INTO`: consulta una fila y guarda sus valores en variables PL/SQL.
- `NVL(valor, 0)`: reemplaza un resultado nulo por cero; se usa cuando no hay ventas.
- `COUNT` y `SUM`: cuentan filas y suman cantidades o importes. Un detalle puede representar diez entradas, por eso contar filas no basta.
- `FOR ... LOOP`: repite una acción por cada fila devuelta por un cursor.
- `:NEW` y `:OLD`: representan los valores nuevos y anteriores en un trigger por fila.
- `RAISE_APPLICATION_ERROR`: rechaza una operación con un mensaje propio.
- `USER` y `SYSTIMESTAMP`: guardan usuario de base de datos y fecha/hora de procesamiento.
- `EXECUTE IMMEDIATE` en `01_schema.sql`: crea tablas mediante SQL dinámico para permitir ejecutar la instalación más de una vez sin borrar cierres; no forma parte de la lógica comercial.
- `SAVEPOINT` y `ROLLBACK TO` en la demostración: permiten insertar datos de prueba y deshacerlos después. No son la operación de cierre que usará Karetas.

El material del profesor utiliza `CREATE OR REPLACE`, `SELECT ... INTO`, funciones con `RETURN`, cursores `FOR LOOP`, packages con especificación y cuerpo, y triggers con `:NEW`/`:OLD`. Esos son los fragmentos a dominar. Las instrucciones de instalación (`WHENEVER SQLERROR`, `SHOW ERRORS`) sirven para que el script falle de forma visible o muestre errores al probarlo.

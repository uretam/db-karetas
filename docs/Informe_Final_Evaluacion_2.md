# Evaluación Parcial N.° 2 — Informe final

## Cierre comercial de eventos en Karetas

**Asignatura:** BDY1103 — Taller de Base de Datos  
**Integrantes:** Maximiliano Ureta, Francisco Ramirez  
**Sección:** 004D  
**Docente:** Marco Japke  
**Fecha de entrega:** 20 de octubre de 2026

## 1. Introducción

### 1.1. Contexto, problema y relevancia

Karetas administra eventos, lugares, boletos, categorías de entrada, reservas y ventas. Al terminar un evento, los registros comerciales quedan distribuidos entre las tablas `EVENTO`, `BOLETO`, `CATEGORIA_BOLETO`, `VENTA` y `DETALLEVENTA`. Para conocer su resultado hay que reunir detalles de distintas ventas, agruparlos por categoría y distinguir los casos que requieren revisión. Este trabajo repetido es propenso a omisiones y no deja por sí mismo constancia de quién procesó el evento, cuándo y con qué resultado.

El proyecto resuelve una necesidad concreta: **cerrar comercialmente cada evento terminado con los importes y cantidades registrados en sus detalles de venta, o dejarlo observado con un motivo comprensible si faltan datos necesarios**. El resultado se guarda para consultarlo y se puede recalcular cuando cambian los detalles. Así, Karetas obtiene una lista de eventos cerrados y eventos que debe revisar, junto con el desglose que sustenta cada resultado.

El cierre propuesto es un control interno sobre los registros de ventas de la base ficticia. No equivale a una conciliación bancaria ni permite concluir qué reservas terminaron pagadas: el modelo no contiene pagos bancarios ni vincula directamente `RESERVA` con `VENTA`.

### 1.2. Objetivo y alcance

El objetivo general es automatizar el cierre comercial individual y masivo de eventos finalizados mediante Oracle PL/SQL. El sistema debe validar si el evento puede procesarse, calcular unidades e importes desde el precio efectivamente registrado en cada detalle de venta, guardar un resumen y un desglose por categoría, señalar observaciones y mantener trazabilidad de cambios posteriores en detalles de venta.

El alcance comprende:

1. Cerrar un evento por identificador y procesar en lote los eventos pendientes.
2. Clasificar cada resultado como `CERRADO` u `OBSERVADO` con un motivo.
3. Registrar cantidad vendida, importe y detalle por categoría.
4. Repetir el proceso sin generar cierres o detalles duplicados.
5. Validar nuevos detalles de venta y auditar las operaciones sobre esa tabla.

La solución no calcula recaudación a partir de reservas ni distribuye `VENTA.cobro_extra` entre eventos. Algunas ventas contienen boletos de varios eventos; por eso cada importe se asigna mediante el `ID_BOLETO` del propio detalle de venta. Tampoco se invalida una venta únicamente porque su fecha sea posterior a la del evento: los datos ficticios entregados contienen esos casos y no hay información suficiente para distinguir carga tardía de una venta errónea.

### 1.3. Datos e información generada

| Origen | Datos que utiliza el cierre |
|---|---|
| `EVENTO` | Identificador, nombre y fecha; la fecha determina si puede cerrarse. |
| `BOLETO` | Vincula cada detalle vendido con su evento y su categoría. |
| `CATEGORIA_BOLETO` | Nombre de la categoría para el desglose. |
| `DETALLEVENTA` | Cantidad y precio registrado de cada línea; son la base del total comercial. |
| `VENTA` | Identifica la operación comercial asociada al detalle; su `COBRO_EXTRA` no forma parte del cierre por evento. |
| `CIERRE_EVENTO` | Resumen persistente: estado, totales, fecha, usuario y motivo. Es una tabla nueva. |
| `CIERRE_CATEGORIA` | Cantidad e importe por evento y categoría. Es una tabla nueva. |
| `AUDITORIA_DETALLE_VENTA` | Usuario, fecha y tipo de operación sobre `DETALLEVENTA`. Es una tabla nueva. |

Las reglas de cálculo son:

```text
Entradas vendidas del evento = SUM(DETALLEVENTA.CANTIDAD)
Importe del evento          = SUM(DETALLEVENTA.CANTIDAD × DETALLEVENTA.PRECIO)
```

En ambas expresiones se consideran solo los detalles cuyos boletos pertenecen al evento. Si el evento no tiene ventas, los totales devuelven cero. Los importes se presentan en pesos según los valores cargados en la base de ejercicio; no se realiza conversión de moneda.

La base inicial contiene 56 eventos con fecha pasada. De ellos, 52 tienen detalles de venta y cuatro no. Los eventos 300 y 600 carecen de boletos configurados. Estos casos permiten demostrar tanto un cierre normal como un cierre observado sin introducir eventos artificiales.

### 1.4. Tecnologías

Se utiliza Oracle Database con SQL y PL/SQL. SQL define las tablas y consulta los resultados; PL/SQL implementa los procedimientos, funciones, cursores, package y triggers. Los archivos `.sql` son ejecutables con un cliente compatible con Oracle, como SQL Developer o SQLcl. El archivo base del profesor es [`db-karetas.sql`](../db-karetas.sql); la ampliación se encuentra en [`scripts/`](../scripts/).

## 2. Flujo del proceso y reglas de negocio

Un usuario solicita cerrar un evento o procesar todos los pendientes. El sistema comprueba primero que el evento exista y que su fecha ya haya pasado. Luego obtiene sus boletos y detalles de venta, calcula los totales y guarda el resultado.

| Condición | Resultado |
|---|---|
| Evento cuya fecha es hoy o futura | Se rechaza la solicitud de cierre; todavía no corresponde finalizarlo. |
| Evento finalizado sin boletos | `OBSERVADO`, motivo: faltan boletos configurados. |
| Evento finalizado con boletos, pero sin ventas | `OBSERVADO`, motivo: no hay ventas registradas para revisar. |
| Datos heredados con cantidad o precio no positivo | `OBSERVADO`, motivo de revisión del detalle inválido. |
| Evento finalizado con boletos y detalles válidos | `CERRADO`, con cantidad e importe total y por categoría. |

Una ausencia de ventas no se interpreta automáticamente como pérdida o error; se deja para revisión. El trigger impide insertar o modificar nuevos detalles con cantidades o precios no positivos, mientras el cierre puede señalar datos inválidos que ya existieran antes de instalarlo.

Cuando cambie un detalle de venta de un evento ya procesado, el cierre anterior se marcará para revisión. El siguiente procesamiento recalculará los resultados. La clave del evento en `CIERRE_EVENTO` y la clave conjunta de evento y categoría en `CIERRE_CATEGORIA` permiten evitar duplicados. El procedimiento comprueba si ya existe un cierre: lo inserta por primera vez o actualiza sus datos si se vuelve a procesar. Sustituye el desglose por categoría dentro de la misma transacción.

**Caso real para explicar el flujo:** el evento 400 tiene 47 entradas vendidas por $43.500.000. El desglose observado en los datos de origen es VIP: 14 entradas y $27.000.000; Platea A: 12 y $9.500.000; Platea B: 21 y $7.000.000. Las cantidades suman 47 y los importes $43.500.000. El evento 300 ilustra el caso observado por ausencia de boletos; el evento 100 tiene boletos, pero carece de ventas registradas.

**Caso didáctico de mayor volumen:** el sexto script crea temporalmente el evento 9000, “Festival Karetas”, con 100 ventas de diez entradas cada una. El cierre reúne 100 detalles y guarda 1.000 entradas vendidas por $23.000.000 en tres categorías:

| Categoría | Ventas | Entradas | Importe registrado |
|---|---:|---:|---:|
| VIP | 50 | 500 | $15.000.000 |
| Platea A | 30 | 300 | $6.000.000 |
| Platea B | 20 | 200 | $2.000.000 |
| **Total** | **100** | **1.000** | **$23.000.000** |

El ejemplo muestra para qué sirve el cierre cuando hay muchas operaciones: entrega un único resultado por evento y un desglose comprobable, sin hacer cuentas manuales venta por venta. El script revierte todo el festival y sus ventas al terminar, de modo que los 56 eventos originales permanecen como estaban.

![Flujo del cierre comercial y reproceso](diagramas/flujo_cierre.png)

## 3. Procedimientos almacenados y funciones

### 3.1. Definición y características

Un **procedimiento almacenado** es un subprograma PL/SQL guardado en la base que realiza una tarea; puede recibir parámetros y modificar tablas. Una **función almacenada** también es un subprograma, pero devuelve un valor. Si su resultado y sus operaciones son compatibles con SQL, puede invocarse en un `SELECT`. En este proyecto las funciones consultan datos y devuelven cifras; los procedimientos coordinan los cambios del cierre.

| Objeto | Parámetros | Aplicación concreta |
|---|---|---|
| `SP_CERRAR_EVENTO` | Recibe `p_id_evento`. | Valida y actualiza el cierre de un evento. |
| `SP_CERRAR_PENDIENTES` | Sin parámetros. | Recorre los eventos finalizados pendientes de procesamiento. |
| `FN_TOTAL_VENDIDO` | Recibe `p_id_evento`. | Devuelve la suma de entradas vendidas en el evento. |
| `FN_MONTO_VENTAS` | Recibe `p_id_evento`. | Devuelve la suma de cantidad por precio de sus detalles. |
| `FN_CANTIDAD_PENDIENTES` | Sin parámetros. | Devuelve cuántos eventos finalizados aún requieren procesamiento. |

Los cursores privados `c_pendientes` y `c_categorias` recorren, respectivamente, eventos por procesar y categorías **con ventas** de un evento. El primero hace útil el procedimiento masivo; el segundo permite construir un desglose persistente para cada evento. `TOTAL_CATEGORIAS` cuenta las categorías con ventas incluidas en ese desglose. Las sumas simples se resuelven con operaciones agregadas SQL, evitando recorrer detalle por detalle cuando no es necesario.

La implementación principal está dentro de `PKG_CIERRE_EVENTOS` en [`scripts/02_package.sql`](../scripts/02_package.sql). Los wrappers independientes de [`scripts/04_wrappers.sql`](../scripts/04_wrappers.sql) exponen ejemplos de procedimientos y funciones con y sin parámetros que delegan al package y pueden reutilizarse desde otros bloques PL/SQL.

Una precisión para interpretar la pauta: en Oracle, **los procedimientos no se invocan como expresiones dentro de `SELECT`**. Se ejecutan desde PL/SQL o con `EXEC` del cliente SQL. Las funciones de solo lectura sí pueden emplearse en una sentencia `SELECT`, por ejemplo para consultar el total vendido de un evento.

### 3.2. Justificación, ventajas y límites

El procedimiento individual tiene sentido porque cerrar un evento comprende varias acciones coordinadas: comprobar reglas, calcular, escribir resumen, sustituir detalle y fijar estado. El procedimiento sin parámetros automatiza el trabajo repetido sobre muchos eventos y reutiliza el cierre individual. Las funciones concentran los cálculos de cantidad e importe para que la misma regla pueda ser utilizada por el cierre y por consultas externas.

| Objeto | Ventaja en Karetas | Desventaja o cuidado necesario |
|---|---|---|
| Procedimiento | Ejecuta una operación completa y reutilizable desde programas PL/SQL; admite control de errores y cambios en varias tablas. | Puede generar cambios persistentes, por lo que su ejecución y transacción deben manejarse conscientemente; no puede ponerse directamente como expresión en un `SELECT`. |
| Función | Devuelve un resultado reutilizable dentro de PL/SQL y SQL; evita repetir fórmulas de totalización. | Una llamada por cada fila de una consulta grande puede aumentar el trabajo; se mantiene sin efectos laterales para poder usarla desde SQL. |
| Cursor | Permite aplicar la misma tarea a cada evento y generar detalle por categoría. | Procesar fila a fila puede ser más costoso que una única instrucción SQL; por eso se reserva para las etapas que requieren una acción por entidad. |

### 3.3. Demostración de uso

El archivo [`scripts/05_demo.sql`](../scripts/05_demo.sql) reúne consultas de estado y llamadas a los objetos. El recorrido didáctico usa tres casos: evento 400 como cierre con ventas y categorías; evento 300 observado por falta de boletos; evento 100 observado por falta de ventas. Llama a funciones independientes desde `SELECT` y a procedimientos independientes desde un bloque PL/SQL. Luego ejecuta dos veces el proceso masivo para comprobar que las claves del cierre no se duplican.

La demostración se ejecutó en Oracle con estos resultados:

| Comprobación | Resultado observado |
|---|---|
| Proceso masivo | 56 filas de cierre: 52 `CERRADO` y 4 `OBSERVADO`. |
| Evento 400 | 47 entradas, $43.500.000 y tres categorías con ventas. |
| Eventos 300 y 100 | `OBSERVADO` por falta de boletos y por falta de ventas, respectivamente. |
| Compilación | Package, cuerpo, dos procedimientos independientes, dos funciones independientes y dos triggers con estado `VALID`. |

La función sin parámetros `FN_PENDIENTES` devuelve cuatro después del proceso masivo, porque los cuatro eventos observados siguen requiriendo revisión. Al volver a procesarlos, se actualiza su resultado sin agregar otra fila por evento.

El archivo [`scripts/06_caso_masivo.sql`](../scripts/06_caso_masivo.sql) agrega una prueba didáctica con 100 ventas y 100 líneas de detalle para el evento temporal 9000. El procedimiento lo cerró con **1.000 entradas, $23.000.000 y tres categorías**; las cantidades e importes del resumen coincidieron con los detalles de origen y con `CIERRE_CATEGORIA`. El script confirmó que el `ROLLBACK TO` retiró el evento, sus ventas y el cierre de prueba. Este caso demuestra que el mismo procedimiento individual sirve cuando el volumen de ventas aumenta; el lote de 56 eventos se demuestra por separado en `05_demo.sql`.

## 4. Package

### 4.1. Definición y características

Un **package** agrupa elementos PL/SQL relacionados. Tiene una **especificación**, que declara los subprogramas públicos, y un **cuerpo**, que implementa esos subprogramas y puede incluir otros privados. La pauta usa la palabra “constructores”; en PL/SQL, para este caso corresponde hablar de **subprogramas públicos y privados**.

`PKG_CIERRE_EVENTOS` presenta una interfaz de negocio pequeña: cerrar un evento, procesar pendientes y consultar tres indicadores. En su cuerpo deja los cursores y pasos de apoyo necesarios para validar, calcular y guardar el desglose. Así, otro bloque PL/SQL llama a una operación reconocible, sin repetir la secuencia interna ni consultar directamente varias tablas para recrear la misma regla.

### 4.2. Ventajas, desventajas y relación con procedimientos y funciones

La agrupación hace visible qué operaciones se ofrecen a otros programas y permite mantener privados los detalles de implementación. También concentra reglas compartidas entre el procedimiento individual, el masivo y las funciones. Su costo es que un cambio en la especificación pública puede obligar a recompilar objetos dependientes; además, un package demasiado grande sería difícil de mantener. Por eso el alcance del package se limita al cierre comercial.

Los procedimientos y funciones públicos se declaran en la especificación y se implementan en el cuerpo. Los wrappers independientes llaman al package para mostrar su reutilización, sin duplicar el cálculo central. Los triggers operan sobre las tablas y no sustituyen al package como interfaz de cierre.

La demostración se encuentra en [`scripts/02_package.sql`](../scripts/02_package.sql), [`scripts/04_wrappers.sql`](../scripts/04_wrappers.sql) y [`scripts/05_demo.sql`](../scripts/05_demo.sql).

## 5. Triggers

### 5.1. Definición y características

Un **trigger** ejecuta automáticamente código PL/SQL cuando ocurre una operación definida sobre una tabla. Uno **por fila** se activa para cada fila afectada y puede evaluar los valores antiguos y nuevos. Uno **por sentencia** se activa una vez por instrucción, aun si esta afecta varias filas. Se usan aquí para proteger la calidad de nuevos detalles de venta y registrar cambios, sin obligar a cada usuario a recordar una llamada adicional.

### 5.2. Aplicación en el cierre comercial

El trigger por fila sobre `DETALLEVENTA` comprueba que la cantidad nueva sea entera y positiva y que el precio nuevo sea positivo en inserciones y actualizaciones. Cuando un detalle cambia o se elimina, señala que el cierre ya guardado para su evento debe revisarse y procesarse nuevamente. El trigger por sentencia guarda en `AUDITORIA_DETALLE_VENTA` el tipo de operación, usuario y momento. No pretende identificar cada fila afectada: esa tabla documenta una operación SQL por sentencia, incluso cuando afecta cero filas. El registro de auditoría participa en la misma transacción y se revierte si la operación se revierte.

La validación del detalle se hace por fila porque cada cantidad y precio puede ser distinto. La auditoría se hace por sentencia porque interesa registrar que ocurrió una operación, sin duplicar una entrada por cada línea de venta. En el caso didáctico de `06_caso_masivo.sql`, la inserción de cien detalles es una sola sentencia: la validación se aplica a cada una de sus cien filas y el trigger de auditoría se activa una vez. El cierre completo sigue siendo una ejecución explícita del procedimiento; no se recalcula automáticamente después de cada cambio.

| Ventaja | Límite que se debe comprender |
|---|---|
| Protege reglas básicas incluso cuando una aplicación modifica la tabla fuera del package. | Sus efectos son automáticos y deben documentarse para no sorprender a otros desarrolladores. |
| Permite marcar datos calculados como pendientes de revisión cuando cambia su origen. | No reemplaza una revisión humana de los motivos observados ni constituye un sistema de pagos. |
| La auditoría por sentencia deja trazabilidad de operaciones. | No registra el contenido antiguo y nuevo de cada fila. |

Los triggers están en [`scripts/03_triggers.sql`](../scripts/03_triggers.sql). En la demostración, un intento de dejar una cantidad negativa fue rechazado con `ORA-20020`. Una modificación válida de un detalle del evento 400 marcó su cierre `OBSERVADO` y añadió exactamente una entrada de auditoría de sentencia. Esa modificación de prueba se revirtió con `ROLLBACK TO`; se comprobó que el cierre volvió a `CERRADO` y los datos originales de venta permanecieron intactos.

## 6. Conclusión

La propuesta responde a una pregunta concreta para Karetas: **¿qué eventos finalizados tienen sus registros comerciales procesados y cuáles necesitan revisión?** Los procedimientos ejecutan el cierre individual o masivo; las funciones entregan cálculos reutilizables; los cursores recorren eventos y categorías; el package organiza la interfaz pública y los pasos internos; y los triggers cuidan la integridad de nuevos detalles y registran operaciones.

El impacto esperado es disponer de un resultado persistente, reproducible y explicable por evento, en lugar de reconstruir manualmente los importes cada vez. El caso de cien ventas y mil entradas muestra cómo se consolida un volumen mayor en un cierre verificable. El desglose por categoría permite comprobar el total y el estado `OBSERVADO` muestra dónde se requiere intervención. La ejecución idempotente permite reprocesar luego de corregir los datos.

Como mejoras futuras se podrían agregar un flujo de revisión con responsables, una regla explícita para repartir `COBRO_EXTRA` cuando una venta incluya varios eventos y una relación formal entre reservas y ventas si Karetas necesita estudiar conversiones. Esas ampliaciones requerirían decisiones de negocio y cambios de modelo que exceden el cierre implementado aquí.

## Anexo A. Código completo y orden de ejecución

Los siguientes archivos son parte íntegra de la entrega y contienen el código completo, sin fragmentos omitidos. Se ejecutan en este orden:

1. [`db-karetas.sql`](../db-karetas.sql): carga original de Karetas.
2. [`scripts/01_schema.sql`](../scripts/01_schema.sql): tablas y secuencia nuevas para el cierre y la auditoría.
3. [`scripts/02_package.sql`](../scripts/02_package.sql): especificación y cuerpo del package.
4. [`scripts/03_triggers.sql`](../scripts/03_triggers.sql): triggers por fila y por sentencia.
5. [`scripts/04_wrappers.sql`](../scripts/04_wrappers.sql): procedimientos y funciones independientes de demostración.
6. [`scripts/05_demo.sql`](../scripts/05_demo.sql): escenarios y consultas de comprobación.
7. [`scripts/06_caso_masivo.sql`](../scripts/06_caso_masivo.sql): caso temporal de 100 ventas y verificación de reversión.

### A.01. 01_schema.sql

```sql
-- Objetos propios de la evaluacion 2. Seguro de repetir: no borra cierres existentes.
-- Ejecutar conectado al esquema KARETAS (ver README).
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

BEGIN
  EXECUTE IMMEDIATE q'[
    CREATE TABLE cierre_evento (
      id_evento       NUMBER PRIMARY KEY REFERENCES evento(id_evento),
      estado          VARCHAR2(12) NOT NULL CHECK (estado IN ('CERRADO','OBSERVADO')),
      total_vendido   NUMBER NOT NULL,
      monto_ventas    NUMBER NOT NULL,
      total_categorias NUMBER NOT NULL,
      motivo          VARCHAR2(200),
      fecha_proceso   TIMESTAMP NOT NULL,
      usuario_proceso VARCHAR2(128) NOT NULL
    )]';
EXCEPTION WHEN OTHERS THEN
  IF SQLCODE != -955 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE q'[
    CREATE TABLE cierre_categoria (
      id_evento     NUMBER NOT NULL REFERENCES evento(id_evento),
      id_categoria  NUMBER NOT NULL REFERENCES categoria_boleto(id_categoria),
      cantidad      NUMBER NOT NULL,
      monto         NUMBER NOT NULL,
      CONSTRAINT cierre_categoria_pk PRIMARY KEY (id_evento,id_categoria)
    )]';
EXCEPTION WHEN OTHERS THEN
  IF SQLCODE != -955 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE q'[
    CREATE TABLE auditoria_detalle_venta (
      id_auditoria NUMBER PRIMARY KEY,
      operacion    VARCHAR2(10) NOT NULL,
      usuario_bd   VARCHAR2(128) NOT NULL,
      fecha_accion TIMESTAMP NOT NULL
    )]';
EXCEPTION WHEN OTHERS THEN
  IF SQLCODE != -955 THEN RAISE; END IF;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'CREATE SEQUENCE seq_auditoria_detalle_venta START WITH 1 INCREMENT BY 1';
EXCEPTION WHEN OTHERS THEN
  IF SQLCODE != -955 THEN RAISE; END IF;
END;
/
```

### A.02. 02_package.sql

```sql
-- Interfaz publica e implementacion privada del cierre comercial.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE OR REPLACE PACKAGE pkg_cierre_eventos AS
  PROCEDURE sp_cerrar_evento(p_id_evento IN evento.id_evento%TYPE);
  PROCEDURE sp_cerrar_pendientes;
  FUNCTION fn_total_vendido(p_id_evento IN evento.id_evento%TYPE) RETURN NUMBER;
  FUNCTION fn_monto_ventas(p_id_evento IN evento.id_evento%TYPE) RETURN NUMBER;
  FUNCTION fn_cantidad_pendientes RETURN NUMBER;
END pkg_cierre_eventos;
/

CREATE OR REPLACE PACKAGE BODY pkg_cierre_eventos AS
  -- Privado: procesa masivamente eventos finalizados sin cierre aprobado.
  CURSOR c_pendientes IS
    SELECT e.id_evento
      FROM evento e
     WHERE e.fecha < TRUNC(SYSDATE)
       AND NOT EXISTS (
         SELECT 1 FROM cierre_evento c
          WHERE c.id_evento = e.id_evento AND c.estado = 'CERRADO')
     ORDER BY e.id_evento;

  -- Privado: un registro consolidado por categoria vendida del evento.
  CURSOR c_categorias(p_id_evento evento.id_evento%TYPE) IS
    SELECT b.id_categoria,
           SUM(d.cantidad) cantidad,
           SUM(d.cantidad * d.precio) monto
      FROM detalleventa d
      JOIN boleto b ON b.id_boleto = d.id_boleto
     WHERE b.id_evento = p_id_evento
     GROUP BY b.id_categoria
     ORDER BY b.id_categoria;

  PROCEDURE p_validar_evento(p_id_evento IN evento.id_evento%TYPE) IS
    v_fecha evento.fecha%TYPE;
  BEGIN
    SELECT fecha INTO v_fecha FROM evento WHERE id_evento = p_id_evento;
    IF v_fecha >= TRUNC(SYSDATE) THEN
      RAISE_APPLICATION_ERROR(-20011, 'El evento aun no ha finalizado');
    END IF;
  EXCEPTION
    WHEN NO_DATA_FOUND THEN
      RAISE_APPLICATION_ERROR(-20010, 'Evento inexistente');
  END p_validar_evento;

  FUNCTION fn_total_vendido(p_id_evento IN evento.id_evento%TYPE) RETURN NUMBER IS
    v_total NUMBER;
  BEGIN
    SELECT NVL(SUM(d.cantidad),0) INTO v_total
      FROM detalleventa d JOIN boleto b ON b.id_boleto = d.id_boleto
     WHERE b.id_evento = p_id_evento;
    RETURN v_total;
  END fn_total_vendido;

  FUNCTION fn_monto_ventas(p_id_evento IN evento.id_evento%TYPE) RETURN NUMBER IS
    v_monto NUMBER;
  BEGIN
    SELECT NVL(SUM(d.cantidad * d.precio),0) INTO v_monto
      FROM detalleventa d JOIN boleto b ON b.id_boleto = d.id_boleto
     WHERE b.id_evento = p_id_evento;
    RETURN v_monto;
  END fn_monto_ventas;

  FUNCTION fn_cantidad_pendientes RETURN NUMBER IS
    v_cantidad NUMBER;
  BEGIN
    SELECT COUNT(*) INTO v_cantidad FROM evento e
     WHERE e.fecha < TRUNC(SYSDATE)
       AND NOT EXISTS (
         SELECT 1 FROM cierre_evento c
          WHERE c.id_evento = e.id_evento AND c.estado = 'CERRADO');
    RETURN v_cantidad;
  END fn_cantidad_pendientes;

  PROCEDURE sp_cerrar_evento(p_id_evento IN evento.id_evento%TYPE) IS
    v_boletos NUMBER;
    v_detalles NUMBER;
    v_incorrectos NUMBER;
    v_total NUMBER;
    v_monto NUMBER;
    v_categorias NUMBER := 0;
    v_ya_existe NUMBER;
    v_estado VARCHAR2(12);
    v_motivo VARCHAR2(200);
  BEGIN
    p_validar_evento(p_id_evento);

    SELECT COUNT(*) INTO v_boletos FROM boleto WHERE id_evento = p_id_evento;
    SELECT COUNT(*),
           NVL(SUM(CASE WHEN d.cantidad <= 0 OR d.precio <= 0 THEN 1 ELSE 0 END),0)
      INTO v_detalles, v_incorrectos
      FROM detalleventa d JOIN boleto b ON b.id_boleto = d.id_boleto
     WHERE b.id_evento = p_id_evento;

    v_total := fn_total_vendido(p_id_evento);
    v_monto := fn_monto_ventas(p_id_evento);
    IF v_boletos = 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Evento sin boletos configurados';
    ELSIF v_detalles = 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Evento sin ventas registradas';
    ELSIF v_incorrectos > 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Detalle de venta con cantidad o precio no positivo';
    ELSE
      v_estado := 'CERRADO'; v_motivo := NULL;
    END IF;

    -- Si existe un cierre anterior, se actualiza; si no, se crea uno nuevo.
    -- Asi repetir el procedimiento no duplica la cabecera.
    SELECT COUNT(*) INTO v_ya_existe FROM cierre_evento
     WHERE id_evento = p_id_evento;
    IF v_ya_existe = 0 THEN
      INSERT INTO cierre_evento
        (id_evento, estado, total_vendido, monto_ventas, total_categorias,
         motivo, fecha_proceso, usuario_proceso)
      VALUES
        (p_id_evento, v_estado, v_total, v_monto, 0,
         v_motivo, SYSTIMESTAMP, USER);
    ELSE
      UPDATE cierre_evento
         SET estado = v_estado,
             total_vendido = v_total,
             monto_ventas = v_monto,
             motivo = v_motivo,
             fecha_proceso = SYSTIMESTAMP,
             usuario_proceso = USER
       WHERE id_evento = p_id_evento;
    END IF;

    DELETE FROM cierre_categoria WHERE id_evento = p_id_evento;
    FOR r IN c_categorias(p_id_evento) LOOP
      INSERT INTO cierre_categoria(id_evento,id_categoria,cantidad,monto)
      VALUES(p_id_evento,r.id_categoria,r.cantidad,r.monto);
      v_categorias := v_categorias + 1;
    END LOOP;
    UPDATE cierre_evento
       SET total_categorias = v_categorias
     WHERE id_evento = p_id_evento;
  END sp_cerrar_evento;

  PROCEDURE sp_cerrar_pendientes IS
  BEGIN
    FOR r IN c_pendientes LOOP
      sp_cerrar_evento(r.id_evento);
    END LOOP;
  END sp_cerrar_pendientes;
END pkg_cierre_eventos;
/

SHOW ERRORS PACKAGE pkg_cierre_eventos
SHOW ERRORS PACKAGE BODY pkg_cierre_eventos
```

### A.03. 03_triggers.sql

```sql
-- Nivel fila: reglas basicas e invalidacion de un cierre que quedo desactualizado.
-- Nivel sentencia: una entrada de auditoria por sentencia (incluso si afecta 0 filas).
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE OR REPLACE TRIGGER trg_detalleventa_fila
BEFORE INSERT OR UPDATE OR DELETE ON detalleventa
FOR EACH ROW
DECLARE
  v_evento_nuevo boleto.id_evento%TYPE;
  v_evento_anterior boleto.id_evento%TYPE;
BEGIN
  IF INSERTING OR UPDATING THEN
    IF :NEW.cantidad IS NULL OR :NEW.cantidad <= 0 OR
       :NEW.cantidad != TRUNC(:NEW.cantidad) OR
       :NEW.precio IS NULL OR :NEW.precio <= 0 THEN
      RAISE_APPLICATION_ERROR(-20020, 'Cantidad entera y precio deben ser positivos');
    END IF;
    SELECT id_evento INTO v_evento_nuevo FROM boleto
     WHERE id_boleto = :NEW.id_boleto;
  END IF;

  IF UPDATING OR DELETING THEN
    SELECT id_evento INTO v_evento_anterior FROM boleto
     WHERE id_boleto = :OLD.id_boleto;
  END IF;

  IF INSERTING OR UPDATING THEN
    UPDATE cierre_evento
       SET estado = 'OBSERVADO',
           motivo = 'Ventas modificadas; reprocesar cierre'
     WHERE id_evento = v_evento_nuevo;
  END IF;
  IF DELETING OR (UPDATING AND v_evento_anterior != v_evento_nuevo) THEN
    UPDATE cierre_evento
       SET estado = 'OBSERVADO',
           motivo = 'Ventas modificadas; reprocesar cierre'
     WHERE id_evento = v_evento_anterior;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_detalleventa_auditoria
AFTER INSERT OR UPDATE OR DELETE ON detalleventa
DECLARE
  v_operacion VARCHAR2(10);
BEGIN
  IF INSERTING THEN v_operacion := 'INSERT';
  ELSIF UPDATING THEN v_operacion := 'UPDATE';
  ELSE v_operacion := 'DELETE';
  END IF;
  INSERT INTO auditoria_detalle_venta
    (id_auditoria, operacion, usuario_bd, fecha_accion)
  VALUES
    (seq_auditoria_detalle_venta.NEXTVAL, v_operacion,
     USER, SYSTIMESTAMP);
END;
/

SHOW ERRORS TRIGGER trg_detalleventa_fila
SHOW ERRORS TRIGGER trg_detalleventa_auditoria
```

### A.04. 04_wrappers.sql

```sql
-- Entradas independientes para demostrar objetos almacenados con/sin parametros.
-- Las funciones se pueden invocar desde SELECT; los procedimientos, desde PL/SQL.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE OR REPLACE PROCEDURE sp_cerrar_evento(p_id_evento IN evento.id_evento%TYPE) AS
BEGIN
  pkg_cierre_eventos.sp_cerrar_evento(p_id_evento);
END;
/

CREATE OR REPLACE PROCEDURE sp_cerrar_pendientes AS
BEGIN
  pkg_cierre_eventos.sp_cerrar_pendientes;
END;
/

CREATE OR REPLACE FUNCTION fn_monto_evento(p_id_evento IN evento.id_evento%TYPE)
RETURN NUMBER AS
BEGIN
  RETURN pkg_cierre_eventos.fn_monto_ventas(p_id_evento);
END;
/

CREATE OR REPLACE FUNCTION fn_pendientes RETURN NUMBER AS
BEGIN
  RETURN pkg_cierre_eventos.fn_cantidad_pendientes;
END;
/

SHOW ERRORS PROCEDURE sp_cerrar_evento
SHOW ERRORS PROCEDURE sp_cerrar_pendientes
SHOW ERRORS FUNCTION fn_monto_evento
SHOW ERRORS FUNCTION fn_pendientes
```

### A.05. 05_demo.sql

```sql
-- Demostracion verificable. Ejecutar despues de 01-04 en KARETAS.
-- Solo modifica tablas nuevas; la prueba de UPDATE sobre DETALLEVENTA se revierte.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SERVEROUTPUT ON
SET SQLBLANKLINES ON
SET DEFINE OFF
SET PAGESIZE 100
SET LINESIZE 180

PROMPT 1. Funciones desde SELECT y procedimiento individual
SELECT fn_pendientes() AS pendientes_antes,
       fn_monto_evento(400) AS monto_evento_400
  FROM dual;
BEGIN
  sp_cerrar_evento(400);
  sp_cerrar_evento(100);
  sp_cerrar_evento(300);
END;
/

SELECT id_evento, estado, total_vendido, monto_ventas,
       total_categorias, NVL(motivo,'OK') AS motivo
  FROM cierre_evento
 WHERE id_evento IN (100,300,400)
 ORDER BY id_evento;

PROMPT 2. Procesamiento masivo y repeticion sin duplicados
BEGIN sp_cerrar_pendientes; END;
/
BEGIN sp_cerrar_pendientes; END;
/
DECLARE
  v_total NUMBER;
  v_cerrados NUMBER;
  v_observados NUMBER;
  v_detalle NUMBER;
  v_monto NUMBER;
BEGIN
  SELECT COUNT(*),
         SUM(CASE WHEN estado='CERRADO' THEN 1 ELSE 0 END),
         SUM(CASE WHEN estado='OBSERVADO' THEN 1 ELSE 0 END)
    INTO v_total,v_cerrados,v_observados FROM cierre_evento;
  SELECT SUM(cantidad),SUM(monto) INTO v_detalle,v_monto
    FROM cierre_categoria WHERE id_evento=400;
  IF v_total!=56 OR v_cerrados!=52 OR v_observados!=4 OR
     v_detalle!=47 OR v_monto!=43500000 OR fn_pendientes()!=4 THEN
    RAISE_APPLICATION_ERROR(-20090,'El resultado masivo no coincide con el control');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: 56 eventos, 52 CERRADOS, 4 OBSERVADOS; evento 400: 47 / 43500000');
END;
/
COMMIT;

PROMPT 3. Trigger por fila: rechazo de cantidad invalida
DECLARE
  v_boleto NUMBER;
  v_venta NUMBER;
  v_error NUMBER := 0;
BEGIN
  SELECT d.id_boleto,d.id_venta
    INTO v_boleto,v_venta
    FROM boleto b JOIN detalleventa d ON d.id_boleto=b.id_boleto
   WHERE b.id_evento=400
   FETCH FIRST 1 ROW ONLY;
  BEGIN
    UPDATE detalleventa SET cantidad=-1
     WHERE id_venta=v_venta AND id_boleto=v_boleto;
  EXCEPTION WHEN OTHERS THEN
    IF SQLCODE=-20020 THEN v_error:=1; ELSE RAISE; END IF;
  END;
  IF v_error!=1 THEN
    RAISE_APPLICATION_ERROR(-20091,'El trigger no rechazo la cantidad invalida');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: cantidad negativa rechazada con ORA-20020');
END;
/

PROMPT 4. Trigger por fila: cierre desactualizado; trigger por sentencia: auditoria
SAVEPOINT prueba_triggers;
DECLARE
  v_boleto NUMBER;
  v_venta NUMBER;
  v_estado cierre_evento.estado%TYPE;
  v_audit_antes NUMBER;
  v_audit_despues NUMBER;
BEGIN
  SELECT d.id_boleto,d.id_venta
    INTO v_boleto,v_venta
    FROM boleto b JOIN detalleventa d ON d.id_boleto=b.id_boleto
   WHERE b.id_evento=400
   FETCH FIRST 1 ROW ONLY;
  SELECT COUNT(*) INTO v_audit_antes FROM auditoria_detalle_venta;
  UPDATE detalleventa SET cantidad=cantidad+1
   WHERE id_venta=v_venta AND id_boleto=v_boleto;
  SELECT estado INTO v_estado FROM cierre_evento WHERE id_evento=400;
  SELECT COUNT(*) INTO v_audit_despues FROM auditoria_detalle_venta;
  IF v_estado!='OBSERVADO' OR v_audit_despues!=v_audit_antes+1 THEN
    RAISE_APPLICATION_ERROR(-20092,'Invalidacion o auditoria no funciono');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: el cierre paso a OBSERVADO y se creo una auditoria de sentencia');
END;
/
ROLLBACK TO prueba_triggers;

DECLARE
  v_estado cierre_evento.estado%TYPE;
BEGIN
  SELECT estado INTO v_estado FROM cierre_evento WHERE id_evento=400;
  IF v_estado!='CERRADO' THEN
    RAISE_APPLICATION_ERROR(-20093,'ROLLBACK no restauro el cierre');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: ROLLBACK restauro datos y cierre; no altera ventas originales');
END;
/

PROMPT 5. Resumen final y objetos compilados
SELECT estado, COUNT(*) AS eventos FROM cierre_evento GROUP BY estado ORDER BY estado;
SELECT object_type, object_name, status
  FROM all_objects
 WHERE object_name IN ('PKG_CIERRE_EVENTOS','SP_CERRAR_EVENTO','SP_CERRAR_PENDIENTES',
                       'FN_MONTO_EVENTO','FN_PENDIENTES',
                       'TRG_DETALLEVENTA_FILA','TRG_DETALLEVENTA_AUDITORIA')
   AND owner = SYS_CONTEXT('USERENV','CURRENT_SCHEMA')
 ORDER BY object_type,object_name;
```

### A.06. 06_caso_masivo.sql

```sql
-- Caso didactico: 100 ventas de 10 entradas para un evento con capacidad 2500.
-- El festival y sus ventas se deshacen al final; no altera la base original.
-- Ejecutar despues de instalar 01_schema.sql a 04_wrappers.sql.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SERVEROUTPUT ON
SET SQLBLANKLINES ON
SET DEFINE OFF
SET PAGESIZE 100
SET LINESIZE 180
COLUMN nombre_evento FORMAT A38
COLUMN nombre_categoria FORMAT A20

PROMPT Caso masivo: 100 ventas, 1000 entradas, tres categorias

-- IDs reservados solo para esta demostracion. Fallamos si otro trabajo ya los usa.
DECLARE
  v_conflictos NUMBER;
  v_capacidad lugar.capacidad%TYPE;
  v_categorias NUMBER;
BEGIN
  SELECT (SELECT COUNT(*) FROM evento WHERE id_evento = 9000)
       + (SELECT COUNT(*) FROM boleto WHERE id_boleto BETWEEN 9001 AND 9003)
       + (SELECT COUNT(*) FROM venta WHERE id_venta BETWEEN 900001 AND 900100)
       + (SELECT COUNT(*) FROM detalleventa
           WHERE id_boleto BETWEEN 9001 AND 9003
              OR id_venta BETWEEN 900001 AND 900100)
    INTO v_conflictos
    FROM dual;
  IF v_conflictos > 0 THEN
    RAISE_APPLICATION_ERROR(-20096, 'Los IDs de la demostracion ya estan en uso');
  END IF;

  SELECT capacidad INTO v_capacidad FROM lugar WHERE id_lugar = 500;
  SELECT COUNT(*) INTO v_categorias
    FROM categoria_boleto WHERE id_categoria IN (1, 2, 3);
  IF v_capacidad < 1000 OR v_categorias != 3 THEN
    RAISE_APPLICATION_ERROR(-20097, 'Falta el lugar o las categorias del caso masivo');
  END IF;
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    RAISE_APPLICATION_ERROR(-20097, 'Falta el lugar 500 del caso masivo');
END;
/

SAVEPOINT caso_masivo;

INSERT INTO evento (id_evento, nombre_evento, fecha, id_lugar)
VALUES (9000, 'Festival Karetas (demostracion)', DATE '2025-09-20', 500);

INSERT INTO boleto (id_boleto, id_evento, id_categoria, precio)
VALUES (9001, 9000, 1, 30000);
INSERT INTO boleto (id_boleto, id_evento, id_categoria, precio)
VALUES (9002, 9000, 2, 20000);
INSERT INTO boleto (id_boleto, id_evento, id_categoria, precio)
VALUES (9003, 9000, 3, 10000);

-- Cien ventas distintas, todas anteriores a la fecha del festival.
INSERT INTO venta (id_venta, fecha_venta, cobro_extra)
SELECT 900000 + LEVEL, DATE '2025-09-10', 0
  FROM dual CONNECT BY LEVEL <= 100;

-- Cada venta incluye diez entradas. 50 ventas VIP, 30 Platea A, 20 Platea B.
INSERT INTO detalleventa (cantidad, precio, id_venta, id_boleto)
SELECT 10, b.precio, v.id_venta, b.id_boleto
  FROM venta v
  JOIN boleto b
    ON b.id_boleto = CASE
                      WHEN v.id_venta <= 900050 THEN 9001
                      WHEN v.id_venta <= 900080 THEN 9002
                      ELSE 9003
                     END
 WHERE v.id_venta BETWEEN 900001 AND 900100;

BEGIN
  pkg_cierre_eventos.sp_cerrar_evento(9000);
END;
/

PROMPT Resultado del cierre del festival
SELECT e.id_evento, e.nombre_evento, l.capacidad,
       c.estado, c.total_vendido, c.monto_ventas, c.total_categorias
  FROM evento e
  JOIN lugar l ON l.id_lugar = e.id_lugar
  JOIN cierre_evento c ON c.id_evento = e.id_evento
 WHERE e.id_evento = 9000;

PROMPT Desglose por categoria
SELECT cb.nombre_categoria, cc.cantidad, cc.monto
  FROM cierre_categoria cc
  JOIN categoria_boleto cb ON cb.id_categoria = cc.id_categoria
 WHERE cc.id_evento = 9000
 ORDER BY cc.id_categoria;

-- Verificamos datos de origen y resultado, para evitar una demo convincente pero falsa.
DECLARE
  v_ventas NUMBER;
  v_detalles NUMBER;
  v_entradas NUMBER;
  v_monto NUMBER;
  v_estado cierre_evento.estado%TYPE;
  v_total_cierre NUMBER;
  v_monto_cierre NUMBER;
  v_categorias NUMBER;
  v_cantidad_detalle NUMBER;
  v_monto_detalle NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_ventas FROM venta
   WHERE id_venta BETWEEN 900001 AND 900100;
  SELECT COUNT(*), SUM(d.cantidad), SUM(d.cantidad * d.precio)
    INTO v_detalles, v_entradas, v_monto
    FROM detalleventa d
   WHERE d.id_venta BETWEEN 900001 AND 900100;
  SELECT estado, total_vendido, monto_ventas, total_categorias
    INTO v_estado, v_total_cierre, v_monto_cierre, v_categorias
    FROM cierre_evento WHERE id_evento = 9000;
  SELECT SUM(cantidad), SUM(monto)
    INTO v_cantidad_detalle, v_monto_detalle
    FROM cierre_categoria WHERE id_evento = 9000;

  IF v_ventas != 100 OR v_detalles != 100 OR v_entradas != 1000
     OR v_monto != 23000000 OR v_estado != 'CERRADO'
     OR v_total_cierre != 1000 OR v_monto_cierre != 23000000
     OR v_categorias != 3 OR v_cantidad_detalle != 1000
     OR v_monto_detalle != 23000000 THEN
    RAISE_APPLICATION_ERROR(-20098, 'El cierre masivo no coincide con las ventas');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: 100 ventas, 1000 entradas, $23.000.000 y tres categorias');
END;
/

ROLLBACK TO caso_masivo;

DECLARE
  v_restos NUMBER;
BEGIN
  SELECT (SELECT COUNT(*) FROM evento WHERE id_evento = 9000)
       + (SELECT COUNT(*) FROM boleto WHERE id_boleto BETWEEN 9001 AND 9003)
       + (SELECT COUNT(*) FROM venta WHERE id_venta BETWEEN 900001 AND 900100)
       + (SELECT COUNT(*) FROM detalleventa WHERE id_venta BETWEEN 900001 AND 900100)
       + (SELECT COUNT(*) FROM cierre_evento WHERE id_evento = 9000)
       + (SELECT COUNT(*) FROM cierre_categoria WHERE id_evento = 9000)
    INTO v_restos FROM dual;
  IF v_restos != 0 THEN
    RAISE_APPLICATION_ERROR(-20099, 'La demostracion no se revirtio por completo');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: se revirtieron el festival, las ventas y su cierre');
END;
/
```

## Anexo B. Modelo de datos utilizado

![Modelo de tablas relacionadas con el cierre](diagramas/modelo_cierre.png)

Las relaciones hacia `CIERRE_EVENTO` y `CIERRE_CATEGORIA` forman parte de la ampliación del proyecto. Las relaciones de venta hacia evento se resuelven por `DETALLEVENTA.ID_BOLETO → BOLETO.ID_EVENTO`; `VENTA` puede contener detalles de más de un evento.

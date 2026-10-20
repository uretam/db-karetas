# Cómo probar Karetas en SQL Developer

## 1. Conectarse

Abre SQL Developer y usa la conexión del usuario donde instalaste Karetas. Antes de continuar, prueba la conexión y verifica el usuario:

```sql
SELECT USER FROM dual;
```

Oracle Database es el servidor que guarda y ejecuta los objetos; SQL Developer es la aplicación desde la que envías el SQL y ves la salida.

## 2. Instalar en una base vacía

Abre cada archivo y usa **F5 — Ejecutar script**, en este orden:

1. `scripts/00_base_proyecto.sql`
2. `scripts/01_schema.sql`
3. `scripts/02_package.sql`
4. `scripts/03_triggers.sql`
5. `scripts/04_wrappers.sql`

`00_base_proyecto.sql` crea y carga las tablas principales; se ejecuta una sola vez por usuario. Si ya instalaste correctamente los cinco archivos, ve directamente a la demostración.

Comprueba que los objetos compilaron:

```sql
SELECT object_type, object_name, status
FROM user_objects
WHERE object_name IN (
  'PKG_CIERRE_EVENTOS', 'SP_CERRAR_EVENTO', 'SP_CERRAR_PENDIENTES',
  'FN_MONTO_EVENTO', 'FN_PENDIENTES',
  'TRG_DETALLEVENTA_FILA', 'TRG_DETALLEVENTA_AUDITORIA'
)
ORDER BY object_type, object_name;
```

Todos deben aparecer como `VALID`. Para ver un error de compilación:

```sql
SELECT name, type, line, position, text
FROM user_errors
ORDER BY name, sequence;
```

## 3. Ejecutar la demostración completa

Abre `scripts/05_demo.sql` y presiona **F5**. Lee la pestaña **Salida de script**. Debes encontrar:

```text
OK: 10 eventos, 9 terminados: 6 CERRADOS y 3 OBSERVADOS; futuro excluido
OK: Pulso Electronico: 2080 ventas, 5200 entradas, aforo 6000 y $187.500.000
OK: cantidad negativa rechazada con ORA-20020
OK: ROLLBACK restauro datos y cierre; no altera ventas originales
```

La modificación usada para demostrar los triggers termina con `ROLLBACK`, así que no cambia las ventas originales. La ejecución normal sí guarda los cierres.

## 4. Pruebas breves para mostrar al profesor

**Función con parámetro, usada desde SQL:**

```sql
SELECT fn_monto_evento(400) AS monto_pulso
FROM dual;
```

Resultado esperado: `187500000`.

**Función sin parámetro:**

```sql
SELECT fn_pendientes() AS pendientes
FROM dual;
```

Después del lote devuelve `3`, porque los tres eventos observados siguen sin un cierre aprobado.

**Procedimiento con parámetro:**

```sql
BEGIN
  sp_cerrar_evento(400);
END;
/
```

**Procedimiento sin parámetro y procesamiento masivo:**

```sql
BEGIN
  sp_cerrar_pendientes;
END;
/
```

**Resultados guardados:**

```sql
SELECT e.nombre_evento, l.capacidad, c.total_vendido,
       c.monto_ventas, c.estado, NVL(c.motivo, 'OK') AS motivo
FROM cierre_evento c
JOIN evento e ON e.id_evento = c.id_evento
JOIN lugar l ON l.id_lugar = e.id_lugar
ORDER BY e.id_evento;
```

**Desglose de Pulso Electrónico:**

```sql
SELECT cb.nombre_categoria, cc.cantidad, cc.monto
FROM cierre_categoria cc
JOIN categoria_boleto cb ON cb.id_categoria = cc.id_categoria
WHERE cc.id_evento = 400
ORDER BY cc.id_categoria;
```

## 5. Qué conviene tener abierto al presentar

Para la demostración oral mantén abierta esta pestaña:

1. `06_demo_presentacion.sql`, para ejecutar toda la demostración una vez con F5.

Deja visible la pestaña **Salida de script**. No necesitas recorrer todo el código: señala cada sección mientras explicas su resultado. Si el profesor pide revisar la implementación, abre `02_package.sql` o `03_triggers.sql`. Si algo falla, consulta `USER_ERRORS` y confirma que estás conectado al mismo usuario donde instalaste las tablas.

El SQL original del profesor permanece en `material_profesor/db-karetas.sql` como referencia y no debe ejecutarse encima de esta base simplificada.

## 6. Demostración breve para la presentación

Abre `scripts/06_demo_presentacion.sql` y ejecútalo completo con **F5**. El bloque muestra los objetos válidos, funciones con y sin parámetros, procedimientos individual y masivo, procesamiento mediante cursor y pruebas de ambos triggers. Al finalizar ejecuta `ROLLBACK`, por lo que no deja modificadas las ventas ni los cierres.

En **Salida de script** deben aparecer, entre otros, estos resultados:

```text
Objetos validos: 8 de 8
Evento 400 - monto registrado: $187.500.000
Evento 400 - entradas vendidas: 5200
SP_CERRAR_EVENTO(400) -> estado: CERRADO, entradas: 5200, categorias: 3
Resultado masivo -> CERRADOS: 6, OBSERVADOS: 3
Cantidad negativa rechazada correctamente: ORA-20020...
Cierre despues del UPDATE: OBSERVADO
Registros de auditoria creados: 1
Despues de ROLLBACK -> estado: CERRADO, entradas: 5200
Los cambios de la demostracion fueron revertidos.
```

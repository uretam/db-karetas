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

-- Demostracion verificable. Ejecutar despues de 00-04 en KARETAS_APP.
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
  sp_cerrar_evento(600);
END;
/

SELECT id_evento, estado, total_vendido, monto_ventas,
       total_categorias, NVL(motivo,'OK') AS motivo
  FROM cierre_evento
 WHERE id_evento IN (100,300,400,600)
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
  v_ventas NUMBER;
  v_cantidad_min NUMBER;
  v_cantidad_max NUMBER;
  v_futuro NUMBER;
  v_eventos NUMBER;
  v_aforo NUMBER;
  v_estado_capacidad cierre_evento.estado%TYPE;
BEGIN
  SELECT COUNT(*),
         SUM(CASE WHEN estado='CERRADO' THEN 1 ELSE 0 END),
         SUM(CASE WHEN estado='OBSERVADO' THEN 1 ELSE 0 END)
    INTO v_total,v_cerrados,v_observados FROM cierre_evento;
  SELECT SUM(cantidad),SUM(monto) INTO v_detalle,v_monto
    FROM cierre_categoria WHERE id_evento=400;
  SELECT COUNT(*),MIN(d.cantidad),MAX(d.cantidad)
    INTO v_ventas,v_cantidad_min,v_cantidad_max
    FROM detalleventa d
   WHERE d.id_venta BETWEEN 400001 AND 402080;
  SELECT COUNT(*) INTO v_futuro FROM cierre_evento WHERE id_evento=1000;
  SELECT COUNT(*) INTO v_eventos FROM evento;
  SELECT l.capacidad INTO v_aforo FROM evento e JOIN lugar l ON l.id_lugar=e.id_lugar
   WHERE e.id_evento=400;
  SELECT estado INTO v_estado_capacidad FROM cierre_evento WHERE id_evento=600;
  IF v_eventos!=10 OR v_total!=9 OR v_cerrados!=6 OR v_observados!=3 OR
     v_detalle!=5200 OR v_monto!=187500000 OR fn_pendientes()!=3 OR
     v_ventas!=2080 OR v_cantidad_min!=1 OR v_cantidad_max!=4 OR
     v_futuro!=0 OR v_aforo!=6000 OR v_estado_capacidad!='OBSERVADO' THEN
    RAISE_APPLICATION_ERROR(-20090,'El resultado masivo no coincide con el control');
  END IF;
  DBMS_OUTPUT.PUT_LINE('OK: 10 eventos, 9 terminados: 6 CERRADOS y 3 OBSERVADOS; futuro excluido');
  DBMS_OUTPUT.PUT_LINE('OK: Pulso Electronico: 2080 ventas, 5200 entradas, aforo 6000 y $187.500.000');
END;
/
COMMIT;

PROMPT 2b. Catalogo, desglose del festival y alerta de capacidad
SELECT e.id_evento,e.nombre_evento,e.genero_musical,l.ciudad,l.capacidad,
       pkg_cierre_eventos.fn_total_vendido(e.id_evento) entradas,
       NVL(c.estado,'FUTURO') estado
  FROM evento e JOIN lugar l ON l.id_lugar=e.id_lugar
  LEFT JOIN cierre_evento c ON c.id_evento=e.id_evento
 ORDER BY e.id_evento;
SELECT cb.nombre_categoria, cc.cantidad, cc.monto
  FROM cierre_categoria cc JOIN categoria_boleto cb
    ON cb.id_categoria = cc.id_categoria
 WHERE cc.id_evento = 400
 ORDER BY cc.id_categoria;
SELECT e.nombre_evento, l.capacidad, c.total_vendido, c.estado, c.motivo
  FROM cierre_evento c JOIN evento e ON e.id_evento = c.id_evento
  JOIN lugar l ON l.id_lugar = e.id_lugar
 WHERE c.id_evento = 600;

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

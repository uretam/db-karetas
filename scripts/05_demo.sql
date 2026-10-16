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

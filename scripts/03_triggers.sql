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
     SYS_CONTEXT('USERENV','SESSION_USER'), SYSTIMESTAMP);
END;
/

SHOW ERRORS TRIGGER trg_detalleventa_fila
SHOW ERRORS TRIGGER trg_detalleventa_auditoria

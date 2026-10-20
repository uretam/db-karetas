-- Demostracion breve para la presentacion de Karetas.
-- Ejecutar una sola vez con F5 en SQL Developer.
-- Utiliza SAVEPOINT y ROLLBACK para no dejar cambios de la demostracion.
SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 180
SET PAGESIZE 100

DECLARE
  v_objetos_validos NUMBER;
  v_monto           NUMBER;
  v_entradas        NUMBER;
  v_pendientes      NUMBER;
  v_estado          cierre_evento.estado%TYPE;
  v_motivo          cierre_evento.motivo%TYPE;
  v_total           cierre_evento.total_vendido%TYPE;
  v_categorias      cierre_evento.total_categorias%TYPE;
  v_cerrados        NUMBER;
  v_observados      NUMBER;
  v_audit_antes     NUMBER;
  v_audit_despues   NUMBER;
BEGIN
  SAVEPOINT inicio_demo;

  DBMS_OUTPUT.PUT_LINE('==============================================');
  DBMS_OUTPUT.PUT_LINE('1. OBJETOS PL/SQL');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  SELECT COUNT(*)
    INTO v_objetos_validos
    FROM user_objects
   WHERE object_name IN (
           'PKG_CIERRE_EVENTOS',
           'SP_CERRAR_EVENTO',
           'SP_CERRAR_PENDIENTES',
           'FN_MONTO_EVENTO',
           'FN_PENDIENTES',
           'TRG_DETALLEVENTA_FILA',
           'TRG_DETALLEVENTA_AUDITORIA'
         )
     AND status = 'VALID';

  DBMS_OUTPUT.PUT_LINE('Objetos validos: ' || v_objetos_validos || ' de 8');

  -- Deja el mismo punto de partida aunque 05_demo.sql no se haya ejecutado.
  -- El ROLLBACK final revierte estos cierres si fueron creados en esta prueba.
  sp_cerrar_pendientes;

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('2. FUNCIONES CON Y SIN PARAMETROS');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  v_monto := fn_monto_evento(400);
  v_entradas := pkg_cierre_eventos.fn_total_vendido(400);
  v_pendientes := fn_pendientes();

  DBMS_OUTPUT.PUT_LINE('Evento 400 - monto registrado: $' ||
                       TO_CHAR(v_monto, 'FM999G999G999G990',
                               'NLS_NUMERIC_CHARACTERS=''.,'''));
  DBMS_OUTPUT.PUT_LINE('Evento 400 - entradas vendidas: ' || v_entradas);
  DBMS_OUTPUT.PUT_LINE('Eventos pendientes antes del proceso: ' || v_pendientes);

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('3. PROCEDIMIENTO CON PARAMETRO');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  sp_cerrar_evento(400);

  SELECT estado, total_vendido, total_categorias
    INTO v_estado, v_total, v_categorias
    FROM cierre_evento
   WHERE id_evento = 400;

  DBMS_OUTPUT.PUT_LINE('SP_CERRAR_EVENTO(400) -> estado: ' || v_estado ||
                       ', entradas: ' || v_total ||
                       ', categorias: ' || v_categorias);
  DBMS_OUTPUT.PUT_LINE('El cursor de categorias guardo el desglose del evento.');

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('4. PROCEDIMIENTO SIN PARAMETRO Y CURSOR');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  sp_cerrar_pendientes;

  SELECT NVL(SUM(CASE WHEN estado = 'CERRADO' THEN 1 ELSE 0 END), 0),
         NVL(SUM(CASE WHEN estado = 'OBSERVADO' THEN 1 ELSE 0 END), 0)
    INTO v_cerrados, v_observados
    FROM cierre_evento;

  DBMS_OUTPUT.PUT_LINE('Resultado masivo -> CERRADOS: ' || v_cerrados ||
                       ', OBSERVADOS: ' || v_observados);
  DBMS_OUTPUT.PUT_LINE('El cursor privado recorrio los eventos pendientes.');

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('5. TRIGGER POR FILA: VALIDACION');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  BEGIN
    UPDATE detalleventa
       SET cantidad = -1
     WHERE id_venta = 400001
       AND id_boleto = 401;

    DBMS_OUTPUT.PUT_LINE('ERROR: la cantidad negativa fue aceptada.');
  EXCEPTION
    WHEN OTHERS THEN
      IF SQLCODE = -20020 THEN
        DBMS_OUTPUT.PUT_LINE('Cantidad negativa rechazada correctamente: ' ||
                             SQLERRM);
      ELSE
        RAISE;
      END IF;
  END;

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('6. TRIGGERS DE FILA Y SENTENCIA');
  DBMS_OUTPUT.PUT_LINE('==============================================');

  SAVEPOINT prueba_triggers;

  SELECT COUNT(*)
    INTO v_audit_antes
    FROM auditoria_detalle_venta;

  UPDATE detalleventa
     SET cantidad = cantidad + 1
   WHERE id_venta = 400001
     AND id_boleto = 401;

  SELECT estado, motivo
    INTO v_estado, v_motivo
    FROM cierre_evento
   WHERE id_evento = 400;

  SELECT COUNT(*)
    INTO v_audit_despues
    FROM auditoria_detalle_venta;

  DBMS_OUTPUT.PUT_LINE('Cierre despues del UPDATE: ' || v_estado);
  DBMS_OUTPUT.PUT_LINE('Motivo: ' || v_motivo);
  DBMS_OUTPUT.PUT_LINE('Registros de auditoria creados: ' ||
                       (v_audit_despues - v_audit_antes));

  ROLLBACK TO prueba_triggers;

  SELECT estado, total_vendido
    INTO v_estado, v_total
    FROM cierre_evento
   WHERE id_evento = 400;

  DBMS_OUTPUT.PUT_LINE('Despues de ROLLBACK -> estado: ' || v_estado ||
                       ', entradas: ' || v_total);

  ROLLBACK TO inicio_demo;

  DBMS_OUTPUT.PUT_LINE(CHR(10) || '==============================================');
  DBMS_OUTPUT.PUT_LINE('DEMOSTRACION FINALIZADA');
  DBMS_OUTPUT.PUT_LINE('Los cambios de la demostracion fueron revertidos.');
  DBMS_OUTPUT.PUT_LINE('==============================================');
EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK TO inicio_demo;
    DBMS_OUTPUT.PUT_LINE('La demostracion se revirtio por un error: ' ||
                         SQLERRM);
    RAISE;
END;
/

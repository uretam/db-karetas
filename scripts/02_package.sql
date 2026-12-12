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
    TYPE t_metricas IS VARRAY(2) OF NUMBER;
    TYPE t_resumen IS RECORD (total NUMBER, monto NUMBER, categorias NUMBER);
    v_resumen t_resumen;
    v_metricas t_metricas;
    v_sumatoria t_metricas := t_metricas(0, 0);
    v_categoria c_categorias%ROWTYPE;
    v_boletos NUMBER;
    v_detalles NUMBER;
    v_incorrectos NUMBER;
    v_capacidad lugar.capacidad%TYPE;
    v_total NUMBER;
    v_monto NUMBER;
    v_ya_existe NUMBER;
    v_estado VARCHAR2(12);
    v_motivo VARCHAR2(200);
  BEGIN
    p_validar_evento(p_id_evento);

    SELECT l.capacidad INTO v_capacidad
      FROM evento e JOIN lugar l ON l.id_lugar = e.id_lugar
     WHERE e.id_evento = p_id_evento;
    SELECT COUNT(*) INTO v_boletos FROM boleto WHERE id_evento = p_id_evento;
    SELECT COUNT(*),
           NVL(SUM(CASE WHEN d.cantidad <= 0 OR d.precio <= 0 THEN 1 ELSE 0 END),0)
      INTO v_detalles, v_incorrectos
      FROM detalleventa d JOIN boleto b ON b.id_boleto = d.id_boleto
     WHERE b.id_evento = p_id_evento;

    v_total := fn_total_vendido(p_id_evento);
    v_monto := fn_monto_ventas(p_id_evento);
    v_resumen.total := v_total;
    v_resumen.monto := v_monto;
    v_resumen.categorias := 0;
    IF v_boletos = 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Evento sin boletos configurados';
    ELSIF v_detalles = 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Evento sin ventas registradas';
    ELSIF v_incorrectos > 0 THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Detalle de venta con cantidad o precio no positivo';
    ELSIF v_total > v_capacidad THEN
      v_estado := 'OBSERVADO'; v_motivo := 'Entradas vendidas superan la capacidad del lugar';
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
        (p_id_evento, v_estado, v_resumen.total, v_resumen.monto, 0,
         v_motivo, SYSTIMESTAMP, USER);
    ELSE
      UPDATE cierre_evento
         SET estado = v_estado,
             total_vendido = v_resumen.total,
             monto_ventas = v_resumen.monto,
             motivo = v_motivo,
             fecha_proceso = SYSTIMESTAMP,
             usuario_proceso = USER
       WHERE id_evento = p_id_evento;
    END IF;

    DELETE FROM cierre_categoria WHERE id_evento = p_id_evento;
    OPEN c_categorias(p_id_evento);
    LOOP
      FETCH c_categorias INTO v_categoria;
      EXIT WHEN c_categorias%NOTFOUND;
      -- Acumula entradas e ingresos por categoria para conciliar con la cabecera.
      v_metricas := t_metricas(v_categoria.cantidad, v_categoria.monto);
      FOR i IN 1 .. v_metricas.COUNT LOOP
        v_sumatoria(i) := v_sumatoria(i) + v_metricas(i);
      END LOOP;
      INSERT INTO cierre_categoria(id_evento,id_categoria,cantidad,monto)
      VALUES(p_id_evento,v_categoria.id_categoria,v_categoria.cantidad,v_categoria.monto);
      v_resumen.categorias := v_resumen.categorias + 1;
    END LOOP;
    CLOSE c_categorias;
    IF v_sumatoria(1) != v_resumen.total OR
       v_sumatoria(2) != v_resumen.monto THEN
      RAISE_APPLICATION_ERROR(-20021, 'Desglose no coincide con el cierre');
    END IF;
    UPDATE cierre_evento
       SET total_categorias = v_resumen.categorias
     WHERE id_evento = p_id_evento;
  EXCEPTION WHEN OTHERS THEN
    IF c_categorias%ISOPEN THEN CLOSE c_categorias; END IF;
    RAISE;
  END sp_cerrar_evento;

  PROCEDURE sp_cerrar_pendientes IS
    v_pendiente c_pendientes%ROWTYPE;
  BEGIN
    OPEN c_pendientes;
    LOOP
      FETCH c_pendientes INTO v_pendiente;
      EXIT WHEN c_pendientes%NOTFOUND;
      sp_cerrar_evento(v_pendiente.id_evento);
    END LOOP;
    CLOSE c_pendientes;
  EXCEPTION WHEN OTHERS THEN
    IF c_pendientes%ISOPEN THEN CLOSE c_pendientes; END IF;
    RAISE;
  END sp_cerrar_pendientes;
END pkg_cierre_eventos;
/

SHOW ERRORS PACKAGE pkg_cierre_eventos
SHOW ERRORS PACKAGE BODY pkg_cierre_eventos

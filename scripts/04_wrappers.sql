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

-- Tablas y secuencia del cierre comercial. Seguro de repetir: no borra cierres existentes.
-- Ejecutar conectado al esquema KARETAS_APP (ver README).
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

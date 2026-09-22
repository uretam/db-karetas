BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DETALLE_ENTRADA_EVENTO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE INFORME_EVENTO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_ab CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_ab CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_aw CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_aw CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_ax CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_ax CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_a CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_a CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE error_proceso CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_lugar CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_obra CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_evento CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalleventa CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE reserva CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE boleto CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE evento CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE funcion CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE elenco CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE venta CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE cliente CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE categoria_boleto CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE lugar CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE obra CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE artista CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_error';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_lugar';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_obra';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_evento';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/

-- ============================================================
-- CREACION DE TABLAS
-- ============================================================

CREATE TABLE artista (
    id_artista        NUMBER NOT NULL,
    nombre_real       VARCHAR2(100) NOT NULL,
    nombre_artistico  VARCHAR2(100),
    fecha_nacimiento  DATE NOT NULL
);

ALTER TABLE artista ADD CONSTRAINT artista_pk PRIMARY KEY ( id_artista );

CREATE TABLE boleto (
    id_boleto     NUMBER NOT NULL,
    id_evento     NUMBER NOT NULL,
    id_categoria  NUMBER NOT NULL,
    precio        NUMBER NOT NULL
);

ALTER TABLE boleto ADD CONSTRAINT boleto_pk PRIMARY KEY ( id_boleto );

CREATE TABLE categoria_boleto (
    id_categoria      NUMBER NOT NULL,
    nombre_categoria  VARCHAR2(50) NOT NULL,
    descripcion       VARCHAR2(200) NOT NULL
);

ALTER TABLE categoria_boleto ADD CONSTRAINT categoria_boleto_pk PRIMARY KEY ( id_categoria );

CREATE TABLE cliente (
    id_cliente        NUMBER NOT NULL,
    nombre_cliente    VARCHAR2(50) NOT NULL,
    apellido_cliente  VARCHAR2(50) NOT NULL,
    email             VARCHAR2(100) NOT NULL
);

ALTER TABLE cliente ADD CONSTRAINT cliente_pk PRIMARY KEY ( id_cliente );

CREATE TABLE detalleventa (
    cantidad   NUMBER NOT NULL,
    precio     NUMBER NOT NULL,
    id_venta   NUMBER NOT NULL,
    id_boleto  NUMBER NOT NULL
);

ALTER TABLE detalleventa ADD CONSTRAINT detalleventa_pk PRIMARY KEY ( id_venta,
                                                                      id_boleto );

CREATE TABLE elenco (
    id_obra     NUMBER NOT NULL,
    id_artista  NUMBER NOT NULL
);

ALTER TABLE elenco ADD CONSTRAINT elenco_pk PRIMARY KEY ( id_obra,
                                                          id_artista );

CREATE TABLE evento (
    id_evento      NUMBER NOT NULL,
    nombre_evento  VARCHAR2(100) NOT NULL,
    fecha          DATE NOT NULL,
    id_lugar       NUMBER NOT NULL
);

ALTER TABLE evento ADD CONSTRAINT evento_pk PRIMARY KEY ( id_evento );

CREATE TABLE funcion (
    fecha     DATE NOT NULL,
    id_obra   NUMBER NOT NULL,
    hora      VARCHAR2(5) NOT NULL,
    id_lugar  NUMBER NOT NULL
);

ALTER TABLE funcion
    ADD CONSTRAINT funcion_pk PRIMARY KEY ( id_obra,
                                            hora,
                                            fecha,
                                            id_lugar );

CREATE TABLE lugar (
    id_lugar      NUMBER NOT NULL,
    nombre_lugar  VARCHAR2(100) NOT NULL,
    direccion     VARCHAR2(200) NOT NULL,
    capacidad     NUMBER NOT NULL
);

ALTER TABLE lugar ADD CONSTRAINT lugar_pk PRIMARY KEY ( id_lugar );

CREATE TABLE obra (
    id_obra  NUMBER NOT NULL,
    titulo   VARCHAR2(100) NOT NULL,
    anio     NUMBER NOT NULL
);

ALTER TABLE obra ADD CONSTRAINT obra_pk PRIMARY KEY ( id_obra );

CREATE TABLE reserva (
    id_reserva     NUMBER NOT NULL,
    id_cliente     NUMBER NOT NULL,
    id_boleto      NUMBER NOT NULL,
    cantidad       NUMBER NOT NULL,
    fecha_reserva  DATE NOT NULL
);

ALTER TABLE reserva ADD CONSTRAINT reserva_pk PRIMARY KEY ( id_reserva );

CREATE TABLE venta (
    id_venta     NUMBER NOT NULL,
    fecha_venta  DATE NOT NULL,
    cobro_extra  NUMBER NOT NULL
);

ALTER TABLE venta ADD CONSTRAINT venta_pk PRIMARY KEY ( id_venta );

ALTER TABLE boleto
    ADD CONSTRAINT boleto_categoria_boleto_fk FOREIGN KEY ( id_categoria )
        REFERENCES categoria_boleto ( id_categoria );

ALTER TABLE boleto
    ADD CONSTRAINT boleto_evento_fk FOREIGN KEY ( id_evento )
        REFERENCES evento ( id_evento );

ALTER TABLE detalleventa
    ADD CONSTRAINT detalleventa_boleto_fk FOREIGN KEY ( id_boleto )
        REFERENCES boleto ( id_boleto );

ALTER TABLE detalleventa
    ADD CONSTRAINT detalleventa_venta_fk FOREIGN KEY ( id_venta )
        REFERENCES venta ( id_venta );

ALTER TABLE elenco
    ADD CONSTRAINT elenco_artista_fk FOREIGN KEY ( id_artista )
        REFERENCES artista ( id_artista );

ALTER TABLE elenco
    ADD CONSTRAINT elenco_obra_fk FOREIGN KEY ( id_obra )
        REFERENCES obra ( id_obra );

ALTER TABLE evento
    ADD CONSTRAINT evento_lugar_fk FOREIGN KEY ( id_lugar )
        REFERENCES lugar ( id_lugar );

ALTER TABLE funcion
    ADD CONSTRAINT funcion_lugar_fk FOREIGN KEY ( id_lugar )
        REFERENCES lugar ( id_lugar );

ALTER TABLE funcion
    ADD CONSTRAINT funcion_obra_fk FOREIGN KEY ( id_obra )
        REFERENCES obra ( id_obra );

ALTER TABLE reserva
    ADD CONSTRAINT reserva_boleto_fk FOREIGN KEY ( id_boleto )
        REFERENCES boleto ( id_boleto );

ALTER TABLE reserva
    ADD CONSTRAINT reserva_cliente_fk FOREIGN KEY ( id_cliente )
        REFERENCES cliente ( id_cliente );

-- Tablas resultado
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_a CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE informe_a
(
	cod_cliente NUMBER PRIMARY KEY,
	nombre_cliente VARCHAR2(100) NOT NULL,
	mes_consulta NUMBER NOT NULL,
	total_reservas NUMBER NOT NULL,
    total_mes_anterior NUMBER NOT NULL,
	cantidad_boletos_reservados NUMBER NOT NULL,
    categoria VARCHAR2(1) NOT NULL,
    CONSTRAINT informe_a_FK FOREIGN KEY(cod_cliente) REFERENCES cliente(id_cliente)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_a CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE detalle_a
(
	cod_cliente NUMBER NOT NULL,
	id_reserva NUMBER NOT NULL,
	id_boleto NUMBER NOT NULL,
	tipo_boleto VARCHAR2(50) NOT NULL,
	cantidad NUMBER NOT NULL,
	precio NUMBER NOT NULL,
	total NUMBER NOT NULL,
	CONSTRAINT detalle_a_PK PRIMARY KEY(cod_cliente, id_reserva),
	CONSTRAINT detalle_ab_FK FOREIGN KEY(cod_cliente) REFERENCES cliente(id_cliente)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_ax CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE informe_ax

(
	cod_lugar NUMBER PRIMARY KEY,
	nombre_lugar VARCHAR2(100) NOT NULL,
	mes_consulta NUMBER NOT NULL,
	total_funciones NUMBER NOT NULL,
    total_mes_anterior NUMBER NOT NULL,
    categoria VARCHAR2(20) NOT NULL,
    CONSTRAINT informe_ax_FK FOREIGN KEY(cod_lugar) REFERENCES lugar(id_lugar)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_ax CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE detalle_ax
(
	cod_lugar NUMBER NOT NULL,
	id_obra NUMBER NOT NULL,
    titulo_obra VARCHAR2(100) NOT NULL,
	fecha DATE NOT NULL,	
    hora VARCHAR2(5) NOT NULL,
	cantidad_artistas NUMBER NOT NULL,
	CONSTRAINT detalle_axb_PK PRIMARY KEY(cod_lugar, id_obra, fecha, hora),
	CONSTRAINT detalle_axb_FK FOREIGN KEY(cod_lugar) REFERENCES lugar(id_lugar)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_aw CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE informe_aw
(
	cod_lugar NUMBER PRIMARY KEY,
	nombre_lugar VARCHAR2(100) NOT NULL,    
	mes_consulta NUMBER NOT NULL,
	total_eventos NUMBER NOT NULL,
    total_mes_anterior NUMBER NOT NULL,
    CONSTRAINT informe_aw_FK FOREIGN KEY(cod_lugar) REFERENCES lugar(id_lugar)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_aw CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE detalle_aw
(
	cod_lugar NUMBER NOT NULL,
	id_evento NUMBER NOT NULL,
    nombre_evento VARCHAR2(100) NOT NULL,	
    fecha DATE NOT NULL,
	precio_promedio_boleto NUMBER NOT NULL,
    categoria VARCHAR2(20) NOT NULL,
	CONSTRAINT detalle_awb_PK PRIMARY KEY(cod_lugar, id_evento),
	CONSTRAINT detalle_awb_FK FOREIGN KEY(cod_lugar) REFERENCES lugar(id_lugar)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE informe_ab CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE informe_ab
(
	codigo NUMBER PRIMARY KEY,
	nombre VARCHAR2(100) NOT NULL,    
	mes_consulta NUMBER NOT NULL,
	total NUMBER NOT NULL,
    total_mes_anterior NUMBER NOT NULL,
    categoria VARCHAR2(20) NOT NULL,
    CONSTRAINT informe_ab_FK FOREIGN KEY(codigo) REFERENCES obra(id_obra)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE detalle_ab CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE detalle_ab
(
	codigo NUMBER NOT NULL,
	id_detalle NUMBER NOT NULL,
    nombre VARCHAR2(100) NOT NULL,	
    alternativo VARCHAR2(100) NOT NULL,
	edad NUMBER NOT NULL,
	CONSTRAINT detalle_abb_PK PRIMARY KEY(codigo, id_detalle),
	CONSTRAINT detalle_abb_FK FOREIGN KEY(codigo) REFERENCES obra(id_obra)
);

-- Tabla de clasificacion
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_evento';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/
CREATE SEQUENCE seq_rango_evento;
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_evento CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE clasificacion_evento
(
	id_rango NUMBER PRIMARY KEY,
	minimo NUMBER NOT NULL,
	maximo NUMBER NOT NULL,
	categoria VARCHAR2(1) NOT NULL
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_obra CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE clasificacion_obra
(
	id_rango NUMBER PRIMARY KEY,
	minimo NUMBER NOT NULL,
	maximo NUMBER NOT NULL,
	categoria VARCHAR2(1) NOT NULL
);
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_obra';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/
CREATE SEQUENCE seq_rango_obra;

-- Tabla de clasificacion
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion_lugar CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE clasificacion_lugar
(
	id_rango NUMBER PRIMARY KEY,
	minimo NUMBER NOT NULL,
	maximo NUMBER NOT NULL,
	categoria VARCHAR2(1) NOT NULL
);
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango_lugar';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/
CREATE SEQUENCE seq_rango_lugar;
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE clasificacion CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE clasificacion
(
	id_rango NUMBER PRIMARY KEY,
	minimo NUMBER NOT NULL,
	maximo NUMBER NOT NULL,
	categoria VARCHAR2(1) NOT NULL
);
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_rango';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/
CREATE SEQUENCE seq_rango;


-- Tabla para excepciones
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE seq_error';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -2289 THEN
            RAISE;
        END IF;
END;
/
CREATE SEQUENCE seq_error;
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE error_proceso CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE error_proceso(
    cod_error NUMBER PRIMARY KEY,
    tipo_error VARCHAR2(30) NOT NULL,
    descripcion VARCHAR2(500) NOT NULL    
);

-- Insercion

INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 0, 16, 'A');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 7, 26, 'B');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 27, 56, 'C');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 56, 9999999, 'D');

INSERT INTO clasificacion_lugar VALUES(seq_rango_lugar.NEXTVAL, 1, 3, 'A');
INSERT INTO clasificacion_lugar VALUES(seq_rango_lugar.NEXTVAL, 2, 5, 'B');
INSERT INTO clasificacion_lugar VALUES(seq_rango_lugar.NEXTVAL, 4, 7, 'C');
INSERT INTO clasificacion_lugar VALUES(seq_rango_lugar.NEXTVAL, 8, 29, 'D');

INSERT INTO clasificacion_evento VALUES(seq_rango_evento.NEXTVAL, 100000, 3000000, 'A');
INSERT INTO clasificacion_evento VALUES(seq_rango_evento.NEXTVAL, 200000, 5000000, 'B');
INSERT INTO clasificacion_evento VALUES(seq_rango_evento.NEXTVAL, 400000, 700000, 'C');
INSERT INTO clasificacion_evento VALUES(seq_rango_evento.NEXTVAL, 800000, 20000000, 'D');

INSERT INTO clasificacion_obra VALUES(seq_rango_obra.NEXTVAL, 1, 3, 'A');
INSERT INTO clasificacion_obra VALUES(seq_rango_obra.NEXTVAL, 2, 5, 'B');
INSERT INTO clasificacion_obra VALUES(seq_rango_obra.NEXTVAL, 4, 7, 'C');
INSERT INTO clasificacion_obra VALUES(seq_rango_obra.NEXTVAL, 8, 50, 'D');

----------------------------
--OBRA
-----------------------------
INSERT INTO OBRA VALUES (10,'La enfermedad incurable',2005);
INSERT INTO OBRA VALUES (20,'La huida (2001)',2001);
INSERT INTO OBRA VALUES (30,'La negra Ester',1999);
INSERT INTO OBRA VALUES (40,'La pérgola de las flores',1985);
INSERT INTO OBRA VALUES (50,'La remolienda',1987);
INSERT INTO OBRA VALUES (60,'La viuda de Apablaza',1992);
INSERT INTO OBRA VALUES (70,'Las tres pascualas (leyenda)',1995);
INSERT INTO OBRA VALUES (80,'¿Quién me escondió los zapatos negros?',1998);
INSERT INTO OBRA VALUES (90,'Amledi, el tonto',2000);
INSERT INTO OBRA VALUES (100,'Ánimas de día claro',2010);
INSERT INTO OBRA VALUES (110,'Aquí están',2020);
INSERT INTO OBRA VALUES (120,'Como en Santiago',2023);
INSERT INTO OBRA VALUES (130,'Corazón mestizo',2023);
INSERT INTO OBRA VALUES (140,'De uno a diez, ¿cuánto me quieres?',1998);
INSERT INTO OBRA VALUES (150,'Lear, rey Y mendigo',1986);
INSERT INTO OBRA VALUES (160,'Los invasores (obra de teatro)',2000);
INSERT INTO OBRA VALUES (170,'La muerte y la doncella (obra de teatro)',2001);

--------------------------------------
--CLIENTE
--------------------------------------
INSERT INTO cliente VALUES (5,'Trini','de Alberdi','uncle@hotmail.com');
INSERT INTO cliente VALUES (10,'Dani','Baena','vsprintf@hotmail.com');
INSERT INTO cliente VALUES (15,'Abel','Villanueva','bartak@sbcglobal.net');
INSERT INTO cliente VALUES (20,'Adelardo','Novoa','msherr@yahoo.com');
INSERT INTO cliente VALUES (25,'Ovidio','Lamas','policies@sbcglobal.net');
INSERT INTO cliente VALUES (30,'África','Morcillo','claypool@comcast.net');
INSERT INTO cliente VALUES (35,'Febe','Amaya','bryam@outlook.com');
INSERT INTO cliente VALUES (40,'Imelda','de Perea','geoffr@aol.com');
INSERT INTO cliente VALUES (45,'Abel','Uribe Cerr','british@me.com');
INSERT INTO cliente VALUES (50,'Jordi','de Perea','parkes@hotmail.com');
INSERT INTO cliente VALUES (55,'Teodosio','Niño','zwood@verizon.net');
INSERT INTO cliente VALUES (60,'Delfina','Donoso','lishoy@gmail.com');
INSERT INTO cliente VALUES (65,'Manola','Criado','jsmith@mac.com');
INSERT INTO cliente VALUES (70,'Josué','Rocha Juan','meder@outlook.com');
INSERT INTO cliente VALUES (75,'Celia','Verdú','hauma@gmail.com');
INSERT INTO cliente VALUES (80,'Sosimo','Roig Bayo','tbeck@gmail.com');
INSERT INTO cliente VALUES (85,'Conrado','Torre','anicolao@optonline.net');
INSERT INTO cliente VALUES (90,'Marcia','Tomas','mleary@yahoo.ca');
INSERT INTO cliente VALUES (95,'Maristela','Mármol','dgatwood@live.com');
INSERT INTO cliente VALUES (100,'Carmina','Cervera','jhardin@hotmail.com');
INSERT INTO cliente VALUES (105,'Mario','Roldán','euice@outlook.com');
INSERT INTO cliente VALUES (110,'Jesusa','Fuentes','camenisch@yahoo.ca');
INSERT INTO cliente VALUES (115,'Aura','Vidal-Roma','rddesign@icloud.com');
INSERT INTO cliente VALUES (120,'Vera','Ribes-Case','tjensen@att.net');
INSERT INTO cliente VALUES (125,'Humberto','Vila','qrczak@verizon.net');
INSERT INTO cliente VALUES (130,'Ciro','Ledesma Br','rnewman@optonline.net');
INSERT INTO cliente VALUES (135,'Dora','del Segarr','jshearer@yahoo.ca');
INSERT INTO cliente VALUES (140,'Miguel','Mur Cruz','zavadsky@verizon.net');
INSERT INTO cliente VALUES (145,'Teófilo','de Nuñez','hampton@outlook.com');
INSERT INTO cliente VALUES (150,'Elena','del Tomé','yfreund@me.com');
INSERT INTO cliente VALUES (155,'Joel','Estévez','wiseb@aol.com');
INSERT INTO cliente VALUES (160,'Amparo','del Ayuso','dalamb@msn.com');
INSERT INTO cliente VALUES (165,'Nieves','Lladó','arathi@comcast.net');
INSERT INTO cliente VALUES (170,'Marciano','Díaz','nwiger@verizon.net');
INSERT INTO cliente VALUES (175,'Ema','del Garrid','manuals@yahoo.ca');
INSERT INTO cliente VALUES (180,'Óscar','de Mascaró','mastinfo@outlook.com');
INSERT INTO cliente VALUES (185,'Loreto','Burgos','redingtn@hotmail.com');
INSERT INTO cliente VALUES (190,'Nilda','de Garrido','ghost@yahoo.ca');
INSERT INTO cliente VALUES (195,'Edmundo','de Marco','frosal@msn.com');
INSERT INTO cliente VALUES (200,'Morena','Roura','curly@icloud.com');
INSERT INTO cliente VALUES (205,'Odalys','Benítez','jacks@outlook.com');
INSERT INTO cliente VALUES (210,'Emma','del Amor','mbswan@optonline.net');
INSERT INTO cliente VALUES (215,'Catalina','Méndez','johnh@yahoo.ca');
INSERT INTO cliente VALUES (220,'Anabel','Pou Lasa','noneme@me.com');
INSERT INTO cliente VALUES (225,'Vito','del Abad','sherzodr@att.net');
INSERT INTO cliente VALUES (230,'Elodia','Pinto','gastown@comcast.net');
INSERT INTO cliente VALUES (235,'Rubén','de Arribas','mbswan@msn.com');
INSERT INTO cliente VALUES (240,'Bibiana','Azcona','alias@comcast.net');
INSERT INTO cliente VALUES (245,'Eladio','Querol','rhialto@yahoo.com');
INSERT INTO cliente VALUES (250,'Seve','Laguna-Bas','ovprit@aol.com');
INSERT INTO cliente VALUES (255,'Cruz','Benítez','danneng@att.net');
INSERT INTO cliente VALUES (260,'Pío','Roma-Estev','telbij@yahoo.com');
INSERT INTO cliente VALUES (265,'Roberta','de Lamas','dburrows@gmail.com');
INSERT INTO cliente VALUES (270,'Olivia','Goñi','timlinux@att.net');
INSERT INTO cliente VALUES (275,'Calisto','Menéndez','tubajon@yahoo.ca');
INSERT INTO cliente VALUES (280,'Pacífica','Córdoba','formis@yahoo.com');
INSERT INTO cliente VALUES (285,'Martirio','Bonet','amaranth@icloud.com');
INSERT INTO cliente VALUES (290,'Ruy','Roldan Lar','chaki@verizon.net');
INSERT INTO cliente VALUES (295,'Lino','de Busquet','parents@outlook.com');
INSERT INTO cliente VALUES (300,'Roque','Bejarano','jonathan@att.net');
INSERT INTO cliente VALUES (305,'Ruben','del Azorin','ccohen@hotmail.com');
INSERT INTO cliente VALUES (310,'Jordana','Riba','quantaman@att.net');
INSERT INTO cliente VALUES (315,'Brunilda','Giralt','sthomas@optonline.net');
INSERT INTO cliente VALUES (320,'Pío','del Lastra','goresky@aol.com');
INSERT INTO cliente VALUES (325,'Amílcar','Valera','staffelb@comcast.net');
INSERT INTO cliente VALUES (330,'Samanta','Olmedo','jeffcovey@verizon.net');
INSERT INTO cliente VALUES (335,'Julio','Corominas','wojciech@live.com');
INSERT INTO cliente VALUES (340,'Juana','Valls Ruiz','dmath@live.com');
INSERT INTO cliente VALUES (345,'Azahar','Solsona','esbeck@msn.com');
INSERT INTO cliente VALUES (350,'Piedad','Casanova','flavell@aol.com');
INSERT INTO cliente VALUES (355,'Nadia','Tormo','evans@icloud.com');
INSERT INTO cliente VALUES (360,'Adelaida','de Egea','kramulous@aol.com');
INSERT INTO cliente VALUES (365,'Roldán','Guardia','jgmyers@gmail.com');
INSERT INTO cliente VALUES (370,'Nerea','de Portero','wonderkid@yahoo.ca');
INSERT INTO cliente VALUES (375,'Bibiana','Barrio','pdbaby@icloud.com');
INSERT INTO cliente VALUES (380,'José','Reyes Leal','mglee@msn.com');
INSERT INTO cliente VALUES (385,'Goyo','Ríos Guerr','bogjobber@msn.com');
INSERT INTO cliente VALUES (390,'Loida','Morera','shaffei@msn.com');
INSERT INTO cliente VALUES (395,'Milagros','Cadenas','breegster@live.com');
INSERT INTO cliente VALUES (400,'Ema','Saura','pplinux@yahoo.com');
INSERT INTO cliente VALUES (405,'Nuria','Mur','jfinke@optonline.net');
INSERT INTO cliente VALUES (410,'Fortunata','Jordán','pplinux@icloud.com');
INSERT INTO cliente VALUES (415,'Áurea','Guzman','neuffer@verizon.net');
INSERT INTO cliente VALUES (420,'Miguel','Llopis','noticias@hotmail.com');
INSERT INTO cliente VALUES (425,'Anita','Roca-Soler','mlewan@mac.com');
INSERT INTO cliente VALUES (430,'Paz','Giner Reig','mhoffman@me.com');
INSERT INTO cliente VALUES (435,'Clemente','Nevado','petersko@sbcglobal.net');
INSERT INTO cliente VALUES (440,'Salomé','Pla Pons','crowemojo@optonline.net');
INSERT INTO cliente VALUES (445,'Manu','Vega Giron','thowell@me.com');
INSERT INTO cliente VALUES (450,'Emiliano','Marín','mfburgo@sbcglobal.net');
INSERT INTO cliente VALUES (455,'Eli','Montero','gamma@live.com');
INSERT INTO cliente VALUES (460,'Hugo','Tamarit Ho','jschauma@gmail.com');
INSERT INTO cliente VALUES (465,'Fabio','de Arrieta','aukjan@sbcglobal.net');
INSERT INTO cliente VALUES (470,'Isaac','del Amaya','atmarks@mac.com');
INSERT INTO cliente VALUES (475,'Víctor','Gisbert','jugalator@optonline.net');
INSERT INTO cliente VALUES (480,'Pepita','Roig','wainwrig@optonline.net');
INSERT INTO cliente VALUES (485,'Moreno','del Armas','ranasta@mac.com');
INSERT INTO cliente VALUES (490,'Mayte','Arjona Mir','frikazoyd@live.com');
INSERT INTO cliente VALUES (495,'José','Mas Diaz','eurohack@optonline.net');
INSERT INTO cliente VALUES (500,'Nerea','Leon Puga','claesjac@aol.com');
INSERT INTO cliente VALUES (505,'Tecla','Conesa','slaff@me.com');
INSERT INTO cliente VALUES (510,'Gerónimo','Asenjo','hermanab@live.com');
INSERT INTO cliente VALUES (515,'Baudelio','Asensio','dsugal@me.com');
INSERT INTO cliente VALUES (520,'Pepita','del Grau','openldap@outlook.com');
INSERT INTO cliente VALUES (525,'Corona','Feijoo Pi','wilsonpm@aol.com');
INSERT INTO cliente VALUES (530,'Aníbal','Acero','jgmyers@att.net');
INSERT INTO cliente VALUES (535,'Hernando','Garay','martyloo@sbcglobal.net');
INSERT INTO cliente VALUES (540,'Albina','de Fiol','dpitts@sbcglobal.net');
INSERT INTO cliente VALUES (545,'Estefanía','Peñas','gerlo@optonline.net');
INSERT INTO cliente VALUES (550,'Berta','Mena Rivas','timtroyr@gmail.com');
INSERT INTO cliente VALUES (555,'Hilda','del Tapia','wildfire@mac.com');
INSERT INTO cliente VALUES (560,'Porfirio','Cal Bru','staffelb@mac.com');
INSERT INTO cliente VALUES (565,'Darío','Dávila','bmidd@gmail.com');
INSERT INTO cliente VALUES (570,'Marcela','Saura','scottzed@gmail.com');
INSERT INTO cliente VALUES (575,'Elena','Pons','jrifkin@outlook.com');
INSERT INTO cliente VALUES (580,'Manolo','de Pavón','airship@verizon.net');
INSERT INTO cliente VALUES (585,'Joan','Lobo-Haro','fudrucker@live.com');
INSERT INTO cliente VALUES (590,'África','del Conde','shaffei@outlook.com');
INSERT INTO cliente VALUES (595,'Melisa','Guitart','munson@icloud.com');
INSERT INTO cliente VALUES (600,'Vicente','Calleja','epeeist@gmail.com');
INSERT INTO cliente VALUES (605,'Marco','Ropero','krueger@comcast.net');
INSERT INTO cliente VALUES (610,'Modesto','Morante','djupedal@yahoo.com');
INSERT INTO cliente VALUES (615,'Guiomar','Ferrera','kevinm@live.com');
INSERT INTO cliente VALUES (620,'Isa','Trillo Roz','monkeydo@att.net');
INSERT INTO cliente VALUES (625,'Damián','Andrade','kidehen@msn.com');
INSERT INTO cliente VALUES (630,'Patricio','Velasco','rjones@yahoo.com');
INSERT INTO cliente VALUES (635,'Belen','Chaparro','rnewman@verizon.net');
INSERT INTO cliente VALUES (640,'Poncio','Cerdán','oracle@hotmail.com');
INSERT INTO cliente VALUES (645,'Severo','de Goñi','bulletin@att.net');
INSERT INTO cliente VALUES (650,'Valeria','Ríos','sfoskett@yahoo.com');
INSERT INTO cliente VALUES (655,'Calista','de Abril','cumarana@att.net');
INSERT INTO cliente VALUES (660,'Milagros','Cabañas','hutton@me.com');
INSERT INTO cliente VALUES (665,'Daniela','Arana','scarolan@aol.com');
INSERT INTO cliente VALUES (670,'Pascual','del Haro','mobileip@yahoo.ca');
INSERT INTO cliente VALUES (675,'Dionisia','Llamas','horrocks@yahoo.com');
INSERT INTO cliente VALUES (680,'Ibán','Rios Calve','kempsonc@aol.com');
INSERT INTO cliente VALUES (685,'Lucho','Aznar','facet@gmail.com');
INSERT INTO cliente VALUES (690,'Héctor','Galván','weidai@att.net');
INSERT INTO cliente VALUES (695,'Íñigo','Pavón Pol','psharpe@me.com');
INSERT INTO cliente VALUES (700,'Olivia','del Grau','kevinm@me.com');
INSERT INTO cliente VALUES (705,'Vito','del Lara','wkrebs@icloud.com');
INSERT INTO cliente VALUES (710,'Olivia','del Martí','dgriffith@sbcglobal.net');
INSERT INTO cliente VALUES (715,'Adriana','Zabala','zeller@yahoo.com');
INSERT INTO cliente VALUES (720,'Yésica','Carnero','parasite@comcast.net');
INSERT INTO cliente VALUES (725,'Montserrat','Tomé','hmbrand@optonline.net');
--------------------------
--ARTISTA
-------------------------------
INSERT INTO ARTISTA VALUES (15,' Bartolome Alfaro','Bart Pitt',TO_DATE('24-10-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (60,' Daniel Carmona','Dani Car',TO_DATE('22-11-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (43,' Devlahovi Briones','Devlahovi',TO_DATE('02-01-2000','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (65,' Marío Carú','Don Pancho',TO_DATE('26-01-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (25,' Emilio Aranguiz','Emilio Stone',TO_DATE('25-04-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (54,' Jorge Calderón','Jorge Clooney',TO_DATE('15-08-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (57,' Juan Campos','Juanín J.J.',TO_DATE('27-03-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (44,' Elizabeth Bustamante','Liz Diamonds',TO_DATE('09-05-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (13,' Luis Albornoz','Louis Alb',TO_DATE('27-12-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (1,' Luis Abarza','Lucho Jara',TO_DATE('09-01-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (38,' Luis Balmaceda','Luis Pascal',TO_DATE('19-12-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (45,' Miguel Bustos','MB',TO_DATE('29-08-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (77,' Nancy Concha','N. Cage',TO_DATE('06-12-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (6,' José Acevedo','Pepe Jr.',TO_DATE('06-06-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (10,' Rodrigo Aguilera','Ro de niro',TO_DATE('06-11-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (20,' Victoria Araneda','Vicky A',TO_DATE('09-01-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (41,' Washingto Blanco','White Wild',TO_DATE('12-12-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (2,' Palmira Aburto',null,TO_DATE('05-12-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (3,' Esteban Acevedo',null,TO_DATE('04-05-1978','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (4,' Jorge Acevedo',null,TO_DATE('10-02-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (5,' Gloria Acevedo',null,TO_DATE('05-10-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (7,' Carlos Acosta',null,TO_DATE('05-06-1978','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (8,' Luisa Adasme',null,TO_DATE('07-11-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (9,' Ivan Aguilera',null,TO_DATE('14-02-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (11,' Sergio Alarcón',null,TO_DATE('24-10-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (12,' Luis Alarcón',null,TO_DATE('17-05-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (14,' Sergio Alfaro',null,TO_DATE('28-01-1978','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (16,' Ángel Almeida',null,TO_DATE('14-03-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (17,' Claudio Altamirano',null,TO_DATE('29-08-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (18,' Jose Altamirano',null,TO_DATE('18-07-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (19,' Erick Alvarez',null,TO_DATE('14-03-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (21,' Ruben Araneda',null,TO_DATE('17-01-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (22,' Victor Araneda',null,TO_DATE('12-09-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (23,' Gustavo Araneda',null,TO_DATE('11-10-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (24,' Carlos Aranguiz',null,TO_DATE('15-04-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (26,' Pablo Aravena',null,TO_DATE('03-09-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (27,' Alicia Araya',null,TO_DATE('21-08-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (28,' Jorge Arias',null,TO_DATE('28-03-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (29,' Leonardo Armijo',null,TO_DATE('27-03-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (30,' Emilio Arriagada',null,TO_DATE('25-11-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (31,' Pablo Arteaga',null,TO_DATE('26-09-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (32,' Pedro Astudillo',null,TO_DATE('12-03-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (33,' Carlos Astudillo',null,TO_DATE('06-11-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (34,' Verónica Astudillo',null,TO_DATE('01-03-1978','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (35,' Herminda Azócar',null,TO_DATE('01-07-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (36,' Carlos Bacián',null,TO_DATE('28-02-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (37,' Juana Baez',null,TO_DATE('03-01-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (39,' Alfredo Bascuñán',null,TO_DATE('10-02-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (40,' Rodrigo Belmar',null,TO_DATE('18-06-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (42,' Eduardo Bravo',null,TO_DATE('11-04-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (46,' Guido Bustos',null,TO_DATE('23-05-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (47,' Gustavo Bustos',null,TO_DATE('11-01-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (48,' Oscar Bustos',null,TO_DATE('17-05-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (49,' Carlos Cabello',null,TO_DATE('01-08-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (50,' Julio Cabezas',null,TO_DATE('10-02-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (51,' Cesar Calderón',null,TO_DATE('20-12-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (52,' Jose Calderón',null,TO_DATE('05-10-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (53,' Luisa Calderon',null,TO_DATE('28-09-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (55,' Isabel Campos',null,TO_DATE('21-11-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (56,' Sergio Campos',null,TO_DATE('26-04-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (58,' Raul Cantillana',null,TO_DATE('08-12-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (59,' Roberto Cárcamo',null,TO_DATE('31-01-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (61,' Angel Caro',null,TO_DATE('22-09-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (62,' Karina Caro',null,TO_DATE('01-04-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (63,' Georgina Carrasco',null,TO_DATE('20-07-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (64,' Juan Carrasco',null,TO_DATE('27-12-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (66,' Marcos Carvajal',null,TO_DATE('20-06-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (67,' Silvia Castro',null,TO_DATE('16-04-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (68,' Richard Castro',null,TO_DATE('25-02-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (69,' Bernardo Castro',null,TO_DATE('10-10-1999','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (70,' Armanda Catalán',null,TO_DATE('31-05-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (72,' Eliana Catrileo',null,TO_DATE('08-11-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (73,' Isolina Chamorro',null,TO_DATE('02-04-1978','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (74,' Myriam Chaparro',null,TO_DATE('24-02-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (75,' Elsa Chávez',null,TO_DATE('01-05-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (76,' Nancy  Cofré',null,TO_DATE('18-06-1977','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (78,' Sonia Conejeros',null,TO_DATE('13-09-1970','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (79,' Laura Contreras',null,TO_DATE('11-04-1971','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (80,' Jose Muñoz',null,TO_DATE('08-12-1976','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (81,' Maite Muñoz',null,TO_DATE('25-10-1998','dd-mm-yyyy'));
INSERT INTO ARTISTA VALUES (82,' Vanessa Muñoz',null,TO_DATE('04-07-1999','dd-mm-yyyy'));

---------------------------------
--LUGAR
---------------------------------
INSERT INTO LUGAR VALUES (100,'Teatro Camino','Antupirén 9400, Comunidad Ecológica de Peñalolén',600);
INSERT INTO LUGAR VALUES (200,'Teatro Cariola','San Diego n.º 246, Santiago',650);
INSERT INTO LUGAR VALUES (300,'Teatro Carrera',' Avenida Libertador General Bernardo O Higgins, entre calles Maturana y Concha y Toro',525);
INSERT INTO LUGAR VALUES (400,'Teatro Caupolicán','San Diego 850, Santiago',1100);
INSERT INTO LUGAR VALUES (500,'Teatro Coliseo (Santiago de Chile)','Nataniel Cox 59, Santiago',2500);
INSERT INTO LUGAR VALUES (600,'Centro Mori','Constitución 183, Providencia',162);
INSERT INTO LUGAR VALUES (700,'Teatro Municipal de Las Condes','Barrio el golf, Las Condes',646);
INSERT INTO LUGAR VALUES (800,'Teatro Municipal de Santiago','Moneda 880, Santiago',1350);
INSERT INTO LUGAR VALUES (900,'Teatro Nacional Chileno','Morande 25, Santiago',525);
INSERT INTO LUGAR VALUES (1000,'Teatro Nescafé de las Artes','Manuel Montt 032, Providencia',983);
INSERT INTO LUGAR VALUES (1100,'Teatro Teletón','Mario Kreutzberger 1531, Santiago',2000);

INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 0, 16, 'A');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 7, 26, 'B');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 27, 56, 'C');
INSERT INTO clasificacion VALUES(seq_rango.NEXTVAL, 56, 9999999, 'D');
---------------------------------
-- CATEGORIA_BOLETO
---------------------------------
INSERT INTO Categoria_Boleto (id_categoria, nombre_categoria, descripcion)
VALUES (1, 'VIP', 'Zona VIP');
INSERT INTO Categoria_Boleto (id_categoria, nombre_categoria, descripcion)
VALUES (2, 'Platea A', 'Platea Alta');
INSERT INTO Categoria_Boleto (id_categoria, nombre_categoria, descripcion)
VALUES (3, 'Platea B', 'Platea Baja');
INSERT INTO Categoria_Boleto (id_categoria, nombre_categoria, descripcion)
VALUES (4, 'Galeria', 'Galeria');

---------------------------------
-- EVENTO
---------------------------------
INSERT INTO evento VALUES(100, 'Concierto de Richard Clayderman', TO_DATE('05-04-2024','dd-mm-yyyy'), 900);
INSERT INTO evento VALUES(200, 'Concierto de André Rieu', TO_DATE('15-09-2024','dd-mm-yyyy'), 500);
INSERT INTO evento VALUES(300, 'Concierto de André Rieu', TO_DATE('14-09-2024','dd-mm-yyyy'), 500);

---------------------------------
INSERT INTO evento VALUES(400, 'Concierto de Europe', TO_DATE('05-04-2025','dd-mm-yyyy'), 900);
INSERT INTO evento VALUES(500, 'Concierto de Pet shop boys', TO_DATE('15-09-2025','dd-mm-yyyy'), 500);
INSERT INTO evento VALUES(600, 'Concierto de DJ Bobo', TO_DATE('14-09-2025','dd-mm-yyyy'), 500);

INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4000','200','2','400000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4001','100','3','250000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4002','100','2','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4003','200','3','600000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4004','100','1','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4005','200','1','4000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4006','200','1','4000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4007','200','1','3000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4008','200','2','700000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4009','100','3','250000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4010','100','2','1400000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4011','200','2','800000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4012','100','3','450000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4013','200','3','300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4014','100','2','1200000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4015','100','3','250000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4016','200','3','300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4017','200','3','700000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4018','100','1','4000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4019','200','2','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4020','100','2','300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4021','200','3','400000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4022','100','2','1300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4023','200','2','300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4024','100','3','700000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4025','200','3','600000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4026','200','1','2000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4027','200','1','3000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4028','100','2','1300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4029','200','2','1400000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4030','100','3','200000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4031','200','2','900000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4032','200','2','600000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4033','200','2','500000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4034','100','3','500000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4035','100','3','550000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4036','200','1','2000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4037','100','1','3000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4038','100','2','1300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4039','200','2','600000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4040','100','1','2000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4041','200','1','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4042','200','1','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4043','100','2','700000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4044','200','1','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4045','200','3','550000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4046','100','3','550000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4047','100','3','550000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4048','100','1','2000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4049','100','2','1400000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4050','200','1','3000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4051','200','2','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4052','100','3','700000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4053','200','2','300000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4054','100','3','350000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4055','100','1','1000000');
INSERT INTO BOLETO (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4056','100','2','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4057','200','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4058','100','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4059','200','3','450000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4060','100','2','600000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4061','200','3','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4062','100','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4063','100','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4064','200','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4065','100','3','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4066','200','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4067','200','2','1100000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4068','100','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4069','100','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4070','100','2','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4071','100','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4072','100','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4073','100','2','1100000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4074','100','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4075','100','2','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4076','100','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4077','100','2','900000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4078','100','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4079','100','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4080','200','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4081','200','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4082','100','3','350000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4083','200','2','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4084','200','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4085','200','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4086','200','3','450000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4087','200','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4088','100','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4089','100','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4090','100','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4091','200','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4092','200','3','600000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4093','100','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4094','100','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4095','100','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4096','200','3','150000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4097','200','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4098','200','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4099','100','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('4100','200','3','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5000','500','3','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5001','400','3','150000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5002','400','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5003','400','2','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5004','500','3','150000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5005','400','2','800000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5006','400','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5007','500','2','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5008','400','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5009','400','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5010','400','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5011','400','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5012','400','2','1400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5013','500','2','900000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5014','400','3','350000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5015','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5016','400','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5017','500','2','900000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5018','500','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5019','400','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5020','500','3','350000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5021','500','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5022','500','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5023','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5024','500','2','600000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5025','500','2','800000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5026','400','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5027','400','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5028','400','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5029','500','2','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5030','400','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5031','400','3','200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5032','500','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5033','500','3','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5034','400','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5035','400','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5036','500','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5037','500','2','1400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5038','400','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5039','400','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5040','400','3','200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5041','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5042','400','3','350000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5043','400','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5044','500','3','350000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5045','500','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5046','500','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5047','400','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5048','400','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5049','400','2','800000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5050','400','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5051','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5052','400','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5053','400','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5054','500','3','600000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5055','500','3','200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5056','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5057','400','2','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5058','400','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5059','400','2','1200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5060','500','2','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5061','400','3','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5062','500','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5063','400','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5064','400','3','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5065','400','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5066','400','3','150000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5067','400','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5068','500','3','200000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5069','500','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5070','500','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5071','400','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5072','500','2','1400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5073','400','3','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5074','500','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5075','400','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5076','500','3','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5077','500','2','1300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5078','500','2','800000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5079','500','1','1000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5080','400','2','300000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5081','400','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5082','500','2','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5083','500','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5084','400','1','3000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5085','500','2','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5086','400','2','900000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5087','400','3','600000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5088','500','2','500000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5089','500','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5090','400','2','1400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5091','500','2','900000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5092','500','2','700000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5093','500','1','2000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5094','400','3','550000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5095','400','3','250000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5096','400','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5097','400','3','650000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5098','500','2','400000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5099','400','1','4000000');
INSERT INTO boleto (ID_BOLETO,ID_EVENTO,ID_CATEGORIA,PRECIO) VALUES ('5100','400','3','250000');

INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('08/10/23','DD/MM/RR'),'10','18:00','400');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('16/08/23','DD/MM/RR'),'20','18:00','700');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('04/11/23','DD/MM/RR'),'30','20:00','1100');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('27/06/23','DD/MM/RR'),'40','19:00','500');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('22/10/23','DD/MM/RR'),'50','18:00','1100');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('08/09/23','DD/MM/RR'),'60','18:00','600');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('14/04/23','DD/MM/RR'),'70','19:00','1000');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('13/04/23','DD/MM/RR'),'80','19:00','900');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('17/10/23','DD/MM/RR'),'90','21:00','900');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('17/09/23','DD/MM/RR'),'100','18:00','200');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('02/05/23','DD/MM/RR'),'110','20:00','900');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('14/03/23','DD/MM/RR'),'120','20:00','800');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('04/09/23','DD/MM/RR'),'130','21:00','800');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('07/02/23','DD/MM/RR'),'140','21:00','900');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('06/04/23','DD/MM/RR'),'150','19:00','800');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('28/07/23','DD/MM/RR'),'160','21:00','500');
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('23/04/23','DD/MM/RR'),'170','18:00','200');

INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('09-10-2023','DD/MM/RR'),10,'18:00',400);
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('17-08-2023','DD/MM/RR'),20,'18:00',700);
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('05-11-2023','DD/MM/RR'),30,'20:00',1100);
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('28-06-2023','DD/MM/RR'),40,'19:00',500);
INSERT INTO funcion (FECHA,ID_OBRA,HORA,ID_LUGAR) VALUES (TO_DATE('23-10-2023','DD/MM/RR'),50,'18:00',1100);

INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('274','710','4038','9',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('275','575','4053','5',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('276','315','4076','10',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('277','590','4096','3',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('278','585','4047','1',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('279','225','4010','3',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('280','620','4016','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('281','655','4094','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('282','370','4074','1',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('283','695','4024','5',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('284','165','4018','1',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('285','100','4069','10',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('286','225','4039','7',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('287','15','4067','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('288','490','4047','10',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('289','15','4043','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('290','30','4033','5',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('291','295','4029','3',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('292','10','4025','7',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('293','695','4076','7',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('294','580','4092','10',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('295','285','4020','6',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('296','160','4073','3',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('297','360','4079','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('298','360','4069','3',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('299','635','4044','8',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('300','495','4023','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('301','85','4072','7',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('302','30','4050','10',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('303','425','4075','5',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('304','640','4025','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('305','170','4080','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('306','205','4088','8',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('307','130','4084','10',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('308','500','4083','5',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('309','220','4028','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('310','470','4032','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('311','345','4047','1',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('312','175','4000','6',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('313','475','4068','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('314','110','4044','4',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('315','395','4056','7',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('316','120','4045','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('317','70','4036','3',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('318','520','4008','10',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('319','100','4049','2',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('320','55','4043','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('321','705','4087','6',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('322','615','4063','6',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('323','575','4009','9',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('324','435','4040','10',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('325','335','4058','8',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('326','655','4063','1',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('327','10','4042','6',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('328','580','4021','9',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('329','590','4087','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('330','635','4008','6',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('331','225','4089','10',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('332','485','4078','2',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('333','90','4063','10',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('334','325','4089','1',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('335','395','4022','8',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('336','530','4046','9',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('337','695','4094','10',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('338','630','4009','4',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('339','580','4033','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('340','720','4032','10',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('341','320','4063','8',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('342','660','4062','5',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('343','455','4074','2',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('344','65','4051','1',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('345','220','4069','5',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('346','25','4022','2',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('347','605','4090','6',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('348','575','4086','7',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('349','190','4072','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('350','70','4042','1',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('351','305','4062','7',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('352','540','4066','10',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('353','705','4046','4',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('354','460','4054','10',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('355','450','4077','8',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('356','255','4079','9',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('357','290','4063','8',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('358','195','4065','2',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('359','275','4083','1',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('360','655','4035','7',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('361','100','4004','8',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('362','140','4097','5',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('363','595','4006','6',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('364','665','4072','1',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('365','570','4091','9',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('366','180','4067','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('367','145','4093','9',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('368','520','4083','8',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('369','25','4047','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('370','285','4076','9',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('371','550','4014','6',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('372','205','4029','5',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('373','210','4017','5',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('374','310','4077','5',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('375','440','4075','5',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('376','590','4031','6',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('377','100','4043','3',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('378','680','4020','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('379','440','4011','9',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('380','655','4089','1',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('381','235','4037','6',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('382','295','4095','9',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('383','390','4043','9',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('384','370','4011','7',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('385','480','4038','6',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('386','675','4066','4',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('387','305','4063','10',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('388','385','4083','3',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('389','275','4074','7',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('390','440','4063','10',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('391','255','4056','5',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('392','410','4030','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('393','200','4037','5',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('394','290','4096','8',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('395','315','4049','4',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('396','570','4099','2',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('397','70','4001','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('398','345','4019','3',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('399','320','4011','6',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('400','55','4014','6',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('401','405','4006','5',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('402','190','4034','4',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('403','535','4039','3',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('404','650','4085','7',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('405','170','4040','9',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('406','720','4057','6',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('407','5','4054','3',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('408','510','4027','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('409','710','4093','7',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('410','200','4001','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('411','190','4037','10',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('412','685','4006','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('413','255','4034','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('414','155','4010','6',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('415','330','4083','7',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('416','710','4067','9',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('417','320','4083','9',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('418','655','4049','4',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('419','265','4063','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('420','305','4015','8',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('421','315','4046','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('422','130','4036','7',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('423','330','4050','9',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('424','345','4025','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('425','360','4047','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('426','140','4025','8',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('427','680','4010','4',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('428','295','4000','3',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('429','665','4095','9',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('430','45','4010','9',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('431','625','4065','3',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('432','615','4065','6',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('433','255','4030','8',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('434','500','4091','10',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('435','345','4017','4',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('436','345','4053','3',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('437','290','4011','5',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('438','540','4096','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('439','480','4035','6',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('440','235','4064','8',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('441','330','4058','1',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('442','150','4012','8',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('443','710','4005','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('444','675','4005','8',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('445','320','4057','3',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('446','490','4049','1',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('447','295','4098','9',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('448','650','4032','6',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('449','200','4094','1',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('450','305','4029','7',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('451','460','4008','3',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('452','240','4026','6',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('453','240','4053','8',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('454','160','4095','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('455','140','4032','7',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('456','95','4098','6',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('457','40','4013','2',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('458','605','4031','2',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('459','300','4065','1',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('460','430','4016','10',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('461','315','4048','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('462','355','4021','3',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('463','310','4031','7',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('464','370','4037','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('465','430','4036','7',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('466','690','4092','9',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('467','215','4042','1',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('468','450','4062','4',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('469','285','4074','5',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('470','160','4016','5',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('471','195','4075','4',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('472','335','4043','9',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('473','620','4050','8',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('474','315','4093','4',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('475','220','4076','9',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('476','185','4058','8',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('477','245','4018','7',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('478','25','4088','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('479','280','4048','9',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('480','720','4017','4',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('481','435','4047','3',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('482','705','4001','10',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('483','400','4077','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('484','255','4054','6',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('485','140','4032','8',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('486','535','4075','10',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('487','380','4018','3',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('488','550','4016','7',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('489','575','4043','3',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('490','495','4083','4',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('491','365','4036','7',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('492','190','4021','10',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('493','30','4053','2',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('494','370','4052','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('495','550','4034','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('496','225','4000','7',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('497','215','4026','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('498','200','4044','5',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('499','425','4020','2',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('500','585','4094','8',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('501','340','4059','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('502','700','4067','7',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('503','580','4050','3',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('504','185','4081','6',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('505','230','4011','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('506','240','4014','10',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('507','290','4047','3',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('508','150','4022','1',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('509','645','4024','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('510','360','4045','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('511','25','4026','9',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('512','615','4092','9',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('513','420','4007','2',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('514','175','4071','5',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('515','175','4071','9',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('516','230','4061','9',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('517','385','4017','3',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('518','455','4032','2',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('519','185','4080','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('520','85','4048','7',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('521','140','4069','7',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('522','505','4057','5',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('523','285','4044','1',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('524','540','4070','5',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('525','410','4096','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('526','165','4082','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('527','380','4080','6',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('528','245','4087','9',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('529','690','4071','6',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('530','235','4055','8',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('531','595','4004','7',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('532','600','4091','6',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('533','195','4010','4',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1055','160','4008','6',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1056','280','4090','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1057','75','4073','4',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1058','45','4030','7',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1059','535','4015','7',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1060','440','4032','8',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1061','150','4003','10',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1062','475','4040','3',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1063','485','4044','9',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1064','50','4001','9',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1065','550','4034','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1066','530','4068','9',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1067','75','4011','2',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1068','50','4038','9',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1069','125','4097','1',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1070','270','4021','7',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1071','60','4008','2',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1072','600','4076','7',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1073','375','4050','4',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1074','125','4050','3',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1075','410','4018','9',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1076','680','4071','9',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1077','50','4076','10',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1078','170','4094','10',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1079','10','4090','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1080','585','4014','6',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1081','305','4078','9',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1082','125','4002','9',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1083','560','4082','5',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1084','530','4074','3',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1085','585','4051','2',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1086','390','4099','10',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1087','490','4013','7',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1088','220','4093','10',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1089','320','4072','8',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1090','45','4063','1',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1091','470','4095','2',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1092','160','4032','9',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1093','80','4070','10',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1094','650','4013','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1095','85','4018','1',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1096','380','4057','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1097','645','4064','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1098','205','4035','10',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1099','30','4004','7',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1100','430','4061','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1101','30','4075','3',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1102','100','4047','7',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1103','40','4021','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1104','25','4098','4',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1105','145','4016','5',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1106','200','4077','7',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1107','195','4061','6',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1108','260','4077','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1109','590','4040','2',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1110','270','4007','7',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1111','390','4081','1',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1112','680','4002','1',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1113','460','4074','3',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1114','665','4057','3',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1115','510','4079','8',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1116','460','4053','5',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1117','105','4031','5',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1118','515','4055','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1119','585','4041','2',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1120','370','4033','8',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1121','710','4078','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1122','560','4045','6',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1123','60','4017','4',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1124','420','4045','9',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1125','330','4038','7',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1126','485','4030','1',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1127','460','4052','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1128','620','4008','9',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1129','360','4063','8',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1130','205','4098','7',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1131','285','4078','2',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1132','135','4044','8',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1133','420','4008','2',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1134','160','4003','5',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1135','330','4095','5',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1136','65','4066','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1137','340','4070','9',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1138','275','4070','8',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1139','115','4066','10',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1140','55','4085','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1141','255','4044','6',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1142','575','4087','8',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1143','590','4091','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1144','465','4046','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1145','300','4018','1',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1146','390','4002','4',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1147','525','4001','2',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1148','605','4050','8',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1149','360','4052','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1150','105','4030','5',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1151','140','4026','10',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1152','85','4098','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1153','110','4059','9',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1154','270','4075','10',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1155','460','4096','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1156','380','4032','5',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1157','405','4021','7',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1158','260','4013','2',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1159','380','4065','4',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1160','420','4089','5',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1161','430','4094','5',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1162','230','4078','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1163','280','4054','9',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1164','395','4095','10',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1165','145','4028','7',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1166','495','4054','3',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1167','200','4091','4',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1168','120','4053','4',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1169','315','4052','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1170','350','4019','3',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1171','170','4008','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1172','225','4062','10',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1173','285','4006','2',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1174','355','4070','4',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1175','275','4038','5',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1176','650','4076','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1177','640','4078','4',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1178','720','4022','10',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1179','535','4092','5',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1180','270','4001','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1181','705','4057','7',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1182','210','4098','5',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1183','170','4051','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1184','30','4006','5',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1185','470','4044','3',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1186','5','4076','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1187','635','4073','4',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1188','650','4007','3',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1189','700','4046','5',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1190','710','4096','6',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1191','105','4066','8',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1192','145','4057','5',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1193','80','4086','2',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1194','590','4041','9',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1195','40','4002','9',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1196','120','4042','3',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1197','275','4090','2',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1198','425','4093','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1199','50','4018','2',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1200','620','4027','9',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1201','240','4002','6',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1202','365','4083','3',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1203','415','4095','4',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1204','715','4045','2',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1205','390','4047','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1206','595','4088','2',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1207','240','4075','3',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1208','710','4041','10',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1209','395','4050','10',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1210','135','4016','7',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1211','70','4081','4',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1212','700','4084','5',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1213','205','4015','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1214','695','4093','8',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1215','135','4099','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1216','385','4065','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1217','215','4097','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1218','210','4072','2',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1219','510','4069','2',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1220','225','4047','9',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1221','350','4035','7',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1222','20','4034','1',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1223','15','4013','5',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1224','340','4044','8',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1225','385','4064','5',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1226','705','4030','2',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1227','555','4014','6',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1228','285','4000','4',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1229','465','4074','3',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1230','660','4016','6',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1231','215','4000','5',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1232','685','4032','10',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1233','290','4011','2',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1234','80','4052','5',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1235','190','4009','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1236','190','4055','7',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1237','360','4059','2',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1238','280','4008','9',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1239','700','4040','5',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1240','10','4084','8',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1241','460','4042','7',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1242','660','4026','1',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1243','210','4082','6',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1244','485','4049','3',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1245','250','4049','9',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1246','135','4009','3',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1247','330','4019','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1248','5','4050','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1249','695','4037','7',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1250','370','4006','10',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1251','200','4018','3',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1252','25','4060','8',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1253','410','4071','3',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1254','690','4082','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1255','310','4046','7',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1256','600','4000','9',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1257','65','4037','5',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1258','390','4022','7',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1259','205','4007','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1260','120','4033','6',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1261','55','4049','4',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1262','690','4001','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1263','250','4069','2',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1264','50','4025','5',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1265','185','4010','1',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1266','515','4062','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1267','690','4008','4',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1268','480','4032','6',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1269','330','4056','4',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1270','450','4014','4',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1271','550','4058','7',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1272','655','4020','1',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1273','45','4097','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1274','150','4035','5',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1275','210','4071','1',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1276','485','4072','3',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1277','120','4038','6',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1278','575','4099','6',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1279','300','4038','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1280','420','4077','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1281','235','4042','1',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1282','640','4025','4',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1283','350','4037','5',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1284','485','4076','4',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1285','405','4077','9',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1286','425','4028','9',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1287','505','4005','7',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1288','80','4027','8',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1289','520','4047','10',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1290','690','4005','3',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1291','675','4033','5',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1292','550','4001','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1293','10','4095','4',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1294','600','4048','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1295','20','4048','9',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1296','690','4072','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1297','405','4022','2',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1298','585','4080','7',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1299','180','4028','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1300','560','4030','5',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1301','450','4008','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1302','670','4028','2',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1303','215','4057','6',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1304','720','4076','3',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1305','555','4073','10',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1306','565','4025','2',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1307','135','4034','10',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1308','105','4015','5',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1309','185','4010','3',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1310','30','4028','6',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1311','235','4007','2',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1312','590','4086','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1313','180','4046','6',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1314','560','4072','8',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1315','550','4001','4',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('534','650','4078','10',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('535','240','4066','3',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('536','5','4029','9',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('537','255','4065','4',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('538','30','4063','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('539','310','4014','10',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('540','50','4061','4',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('541','660','4088','5',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('542','55','4004','10',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('543','660','4027','2',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('544','20','4013','10',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('545','480','4021','1',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('546','625','4072','9',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('547','280','4020','8',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('548','155','4073','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('549','470','4054','8',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('550','340','4016','1',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('551','340','4027','6',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('552','235','4075','2',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('553','575','4043','2',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('554','460','4048','9',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('555','565','4078','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('556','720','4068','3',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('557','600','4019','2',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('558','450','4052','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('559','130','4052','9',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('560','590','4018','3',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('561','300','4094','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('562','240','4027','3',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('563','350','4058','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('564','35','4005','7',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('565','605','4065','5',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('566','190','4060','7',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('567','215','4009','2',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('568','695','4052','4',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('569','555','4001','1',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('570','600','4056','9',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('571','530','4001','9',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('572','290','4020','5',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('573','385','4056','4',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('574','640','4054','10',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('575','45','4082','7',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('576','440','4048','10',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('577','675','4033','7',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('578','260','4049','4',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('579','340','4005','10',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('580','490','4089','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('581','330','4063','7',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('582','565','4061','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('583','95','4013','8',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('584','370','4092','9',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('585','130','4001','10',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('586','15','4049','6',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('587','240','4094','7',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('588','610','4011','3',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('589','40','4062','6',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('590','180','4056','9',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('591','565','4007','7',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('592','290','4064','2',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('593','635','4094','4',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('594','200','4097','9',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('595','175','4097','5',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('596','30','4025','6',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('597','210','4028','7',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('598','690','4034','3',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('599','430','4098','3',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('600','45','4089','5',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('601','470','4080','9',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('602','630','4011','9',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('603','380','4093','5',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('604','715','4090','7',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('605','320','4057','9',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('606','250','4002','4',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('607','550','4090','4',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('608','280','4015','8',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('609','260','4086','2',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('610','575','4097','2',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('611','400','4033','1',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('612','710','4015','9',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('613','595','4087','8',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('614','230','4031','7',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('615','475','4026','6',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('616','195','4036','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('617','65','4058','8',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('618','420','4088','6',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('619','580','4097','7',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('620','275','4018','6',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('621','225','4063','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('622','5','4060','5',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('623','650','4023','5',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('624','375','4045','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('625','110','4011','6',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('626','170','4064','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('627','395','4067','5',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('628','475','4058','4',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('629','460','4078','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('630','440','4049','2',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('631','655','4033','7',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('632','655','4086','1',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('633','15','4015','2',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('634','670','4089','1',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('635','590','4009','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('636','525','4072','1',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('637','150','4054','1',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('638','665','4058','4',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('639','415','4060','5',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('640','250','4071','7',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('641','170','4030','2',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('642','280','4005','4',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('643','185','4006','6',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('644','125','4007','7',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('645','550','4046','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('646','150','4043','2',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('647','275','4096','4',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('648','235','4093','1',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('649','350','4083','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('650','330','4077','6',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('651','535','4047','1',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('652','575','4050','7',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('653','635','4043','4',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('654','580','4039','6',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('655','400','4055','6',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('656','320','4092','5',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('657','25','4017','7',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('658','420','4075','9',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('659','160','4081','6',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('660','310','4063','9',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('661','490','4032','1',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('662','305','4091','1',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('663','705','4054','9',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('664','25','4001','1',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('665','515','4061','4',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('666','390','4098','2',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('667','55','4060','8',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('668','525','4059','6',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('669','630','4073','5',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('670','710','4084','6',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('671','285','4035','5',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('672','395','4087','1',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('673','660','4099','7',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('674','230','4026','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('675','190','4089','9',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('676','460','4059','2',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('677','20','4037','6',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('678','135','4014','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('679','75','4051','6',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('680','265','4004','8',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('681','460','4010','5',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('682','125','4098','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('683','110','4089','5',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('684','415','4017','8',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('685','695','4036','10',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('686','230','4025','9',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('687','95','4022','3',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('688','320','4054','6',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('689','250','4029','6',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('690','425','4008','8',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('691','95','4001','1',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('692','585','4041','8',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('693','120','4011','3',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('694','215','4033','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('695','415','4051','1',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('696','320','4095','10',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('697','605','4038','9',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('698','540','4003','8',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('699','360','4070','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('700','710','4058','9',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('701','145','4065','3',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('702','450','4044','1',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('703','195','4025','1',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('704','205','4086','3',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('705','620','4083','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('706','160','4050','7',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('707','175','4015','7',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('708','240','4000','4',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('709','165','4030','10',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('710','185','4098','5',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('711','595','4044','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('712','145','4087','8',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('713','605','4069','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('714','50','4058','2',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('715','375','4009','6',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('716','510','4008','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('717','155','4032','1',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('718','715','4035','6',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('719','470','4084','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('720','585','4036','6',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('721','540','4050','6',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('722','680','4014','8',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('723','620','4009','1',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('724','335','4068','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('725','615','4022','10',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('726','380','4089','10',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('727','120','4082','2',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('728','380','4026','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('729','120','4021','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('730','355','4030','7',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('731','185','4021','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('732','110','4002','5',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('733','330','4030','6',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('734','570','4061','4',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('735','140','4084','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('736','520','4071','3',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('737','600','4014','2',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('738','190','4097','3',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('739','505','4072','6',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('740','245','4099','3',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('741','445','4049','6',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('742','460','4093','5',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('743','15','4085','7',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('744','220','4056','6',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('745','675','4031','1',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('746','145','4017','8',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('747','655','4033','8',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('748','50','4078','2',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('749','490','4099','1',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('750','375','4002','2',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('751','705','4093','6',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('752','455','4068','8',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('753','230','4084','9',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('754','60','4091','5',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('755','525','4024','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('756','340','4082','1',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('757','495','4015','7',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('758','680','4096','5',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('759','335','4010','10',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('760','700','4007','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('761','340','4075','4',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('762','505','4040','4',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('763','80','4037','9',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('764','260','4078','8',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('765','70','4037','6',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('766','350','4021','7',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('767','375','4029','9',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('768','520','4085','1',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('769','685','4007','9',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('770','410','4045','8',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('771','610','4016','4',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('772','285','4023','6',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('773','660','4091','7',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('774','450','4009','8',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('775','625','4073','9',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('776','530','4094','10',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('777','720','4005','9',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('778','25','4068','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('779','205','4076','10',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('780','200','4069','10',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('781','560','4032','5',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('782','130','4089','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('783','55','4023','7',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('784','95','4094','4',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('785','585','4037','5',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('786','495','4000','6',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('787','60','4072','3',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('788','60','4023','8',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('789','545','4076','4',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('790','515','4089','10',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('791','370','4050','3',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('792','545','4000','5',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('793','500','4097','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('794','280','4031','9',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('795','230','4070','2',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('796','350','4008','4',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('797','665','4051','1',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('798','95','4047','3',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('799','460','4092','7',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('800','120','4014','7',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('801','245','4020','7',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('802','195','4098','4',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('803','630','4092','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('804','635','4010','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('805','645','4095','8',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('806','545','4086','3',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('807','250','4042','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('808','640','4078','1',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('809','600','4034','3',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('810','675','4080','8',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('811','535','4003','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('812','125','4096','6',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('813','305','4032','8',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('814','190','4081','8',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('815','80','4094','9',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('816','480','4088','6',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('817','545','4060','4',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('818','65','4059','6',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('819','180','4020','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('820','600','4060','1',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('821','260','4090','8',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('822','350','4070','5',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('823','520','4071','2',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('824','545','4041','4',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('825','145','4005','10',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('826','700','4077','5',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('827','540','4024','5',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('828','380','4008','1',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('829','360','4031','3',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('830','425','4095','8',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('831','465','4080','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('832','505','4087','6',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('833','140','4044','8',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('834','600','4023','3',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('835','615','4090','8',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('836','715','4064','10',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('837','20','4041','3',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('838','375','4093','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('839','75','4027','5',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('840','225','4014','6',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('841','290','4080','7',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('842','280','4079','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('843','245','4089','10',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('844','605','4096','7',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('845','685','4033','5',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('846','155','4021','9',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('847','475','4004','8',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('848','385','4080','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('849','560','4027','3',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('850','420','4011','5',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('851','30','4009','9',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('852','295','4001','10',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('853','190','4044','8',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('854','5','4042','8',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('855','280','4073','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('856','250','4092','6',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('857','150','4024','10',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('858','470','4044','8',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('859','10','4006','5',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('860','160','4028','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('861','505','4049','2',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('862','435','4044','8',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('863','205','4022','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('864','545','4009','3',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('865','395','4043','8',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('866','415','4095','3',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('867','40','4061','1',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('868','70','4084','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('869','285','4072','10',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('870','215','4082','6',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('871','550','4082','2',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('872','165','4006','2',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('873','525','4049','4',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('874','695','4031','1',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('875','335','4048','10',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('876','660','4073','7',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('877','130','4071','1',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('878','420','4084','2',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('879','410','4057','9',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('880','40','4068','4',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('881','125','4028','1',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('882','410','4073','9',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('883','290','4024','9',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('884','155','4007','3',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('885','490','4087','6',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('886','335','4053','7',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('887','375','4090','9',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('888','145','4027','8',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('889','375','4024','5',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('890','545','4079','10',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('891','530','4036','2',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('892','5','4074','7',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('893','470','4025','8',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('894','125','4044','2',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('895','485','4059','5',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('896','345','4063','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('897','675','4026','1',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('898','180','4090','7',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('899','680','4092','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('900','680','4041','9',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('901','385','4046','6',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('902','195','4083','9',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('903','25','4068','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('904','430','4050','7',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('905','135','4038','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('906','720','4053','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('907','105','4016','9',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('908','205','4053','9',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('909','60','4093','4',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('910','440','4052','6',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('911','330','4059','3',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('912','485','4045','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('913','555','4097','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('914','520','4096','5',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('915','575','4058','7',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('916','320','4098','6',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('917','595','4099','5',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('918','525','4083','4',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('919','260','4029','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('920','420','4065','3',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('921','15','4032','2',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('922','685','4003','3',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('923','610','4027','2',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('924','195','4070','9',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('925','690','4032','8',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('926','75','4016','3',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('927','570','4000','9',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('928','340','4094','6',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('929','555','4068','6',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('930','280','4056','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('931','625','4061','7',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('932','125','4042','3',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('933','595','4082','3',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('934','490','4074','1',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('935','235','4047','6',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('936','155','4071','3',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('937','585','4003','9',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('938','25','4017','4',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('939','165','4076','4',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('940','290','4035','4',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('941','430','4088','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('942','25','4082','4',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('943','645','4023','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('944','580','4085','4',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('945','310','4097','9',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('946','590','4087','9',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('947','10','4030','2',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('948','370','4006','8',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('949','515','4006','6',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('950','510','4056','2',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('951','665','4078','4',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('952','135','4070','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('953','95','4083','7',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('954','505','4074','4',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('955','105','4056','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('956','715','4067','4',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('957','40','4079','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('958','495','4048','9',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('959','380','4019','6',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('960','590','4076','3',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('961','155','4071','8',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('962','485','4077','10',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('963','405','4075','7',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('964','700','4052','2',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('965','340','4026','6',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('966','15','4038','3',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('967','45','4088','1',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('968','405','4046','5',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('969','315','4004','7',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('970','120','4016','1',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('971','155','4023','6',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('972','280','4073','2',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('973','25','4083','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('974','125','4031','2',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('975','675','4095','2',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('976','620','4042','8',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('977','215','4059','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('978','145','4027','9',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('979','440','4049','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('980','15','4022','10',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('981','285','4010','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('982','410','4008','10',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('983','235','4002','8',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('984','440','4003','2',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('985','175','4092','7',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('986','90','4096','4',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('987','225','4081','9',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('988','420','4015','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('989','330','4059','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('990','545','4010','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('991','415','4045','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('992','70','4022','10',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('993','720','4039','8',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('994','135','4060','9',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('995','110','4049','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('996','145','4067','8',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('997','265','4054','9',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('998','70','4090','1',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('999','595','4015','10',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1000','630','4078','5',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1001','680','4025','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1002','605','4065','6',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1003','285','4058','6',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1004','90','4048','7',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1005','250','4043','1',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1006','370','4035','6',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1007','435','4061','10',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1008','365','4038','5',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1009','385','4030','7',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1010','635','4027','5',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1011','305','4012','9',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1012','690','4076','2',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1013','510','4025','2',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1014','30','4008','10',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1015','490','4001','10',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1016','460','4030','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1017','560','4078','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1018','265','4056','8',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1019','10','4008','8',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1020','300','4034','8',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1021','200','4094','5',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1022','475','4076','2',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1023','355','4054','10',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1024','160','4062','8',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1025','400','4009','1',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1026','455','4042','4',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1027','405','4058','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1028','430','4043','5',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1029','660','4006','3',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1030','560','4030','4',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1031','650','4089','9',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1032','120','4057','9',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1033','350','4032','8',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1034','390','4014','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1035','490','4053','8',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1036','410','4086','4',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1037','535','4032','3',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1038','620','4074','9',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1039','530','4091','8',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1040','490','4059','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1041','715','4098','10',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1042','675','4046','8',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1043','185','4031','2',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1044','650','4017','6',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1045','310','4087','3',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1046','260','4020','4',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1047','360','4085','3',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1048','215','4026','7',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1049','655','4099','2',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1050','25','4081','10',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1051','380','4002','4',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1052','325','4034','2',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1053','645','4095','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1054','240','4061','5',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('10','115','4018','8',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('11','690','4009','8',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('12','105','4034','4',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('13','395','4073','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('14','280','4082','6',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('15','340','4073','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('16','485','4055','8',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('17','205','4062','4',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('18','25','4062','5',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('19','345','4066','3',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('20','210','4050','9',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('21','335','4065','5',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('22','65','4076','3',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('23','475','4061','10',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('24','700','4076','5',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('25','240','4029','3',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('26','710','4002','5',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('27','370','4000','5',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('28','285','4070','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('29','675','4027','1',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('30','170','4063','10',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('31','485','4083','2',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('32','695','4063','6',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('33','125','4027','3',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('34','300','4001','7',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('35','5','4069','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('36','290','4053','9',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('37','315','4070','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('38','530','4096','1',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('39','605','4087','4',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('40','695','4069','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('41','240','4063','7',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('42','240','4022','7',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('43','95','4006','3',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('44','330','4000','3',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('45','640','4085','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('46','70','4065','5',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('47','485','4086','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('48','610','4003','6',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('49','235','4009','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('50','525','4033','4',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('51','440','4057','9',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('52','25','4073','4',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('53','655','4089','6',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('54','530','4091','3',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('55','595','4032','4',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('56','270','4057','9',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('57','235','4026','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('58','360','4089','3',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('59','190','4093','5',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('60','695','4083','1',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('61','520','4015','7',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('62','60','4094','5',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('63','435','4005','7',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('64','670','4039','5',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('65','155','4017','2',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('66','570','4028','2',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('67','290','4029','1',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('68','610','4034','10',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('69','170','4049','4',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('70','420','4086','9',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('71','10','4004','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('72','250','4094','10',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('73','450','4034','8',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('74','275','4090','10',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('75','185','4062','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('76','430','4075','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('77','440','4029','3',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('78','290','4063','10',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('79','510','4097','4',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('80','410','4087','3',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('81','200','4011','5',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('82','55','4064','10',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('83','10','4054','3',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('84','290','4074','5',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('85','405','4060','10',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('86','650','4019','8',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('87','620','4003','2',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('88','425','4036','9',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('89','140','4065','6',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('90','105','4037','1',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('91','325','4043','9',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('92','80','4001','7',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('93','75','4049','1',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('94','455','4013','7',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('95','325','4093','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('96','255','4074','4',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('97','595','4064','3',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('98','225','4013','2',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('99','675','4047','4',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('100','160','4028','7',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('101','105','4082','10',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('102','110','4078','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('103','350','4083','3',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('104','30','4080','2',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('105','710','4006','2',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('106','665','4015','4',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('107','465','4088','2',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('108','385','4078','10',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('109','5','4061','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('110','340','4051','2',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('111','90','4026','8',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('112','515','4074','2',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('113','215','4042','5',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('114','320','4036','1',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('115','135','4080','8',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('116','200','4053','7',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('117','695','4027','7',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('118','565','4060','9',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('119','485','4008','5',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('120','675','4006','4',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('121','545','4069','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('122','130','4053','3',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('123','15','4070','5',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('124','720','4020','1',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('125','250','4003','2',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('126','475','4074','9',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('127','370','4028','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('128','420','4045','2',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('129','690','4061','6',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('130','680','4007','7',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('131','185','4040','4',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('132','170','4035','8',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('133','330','4004','6',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('134','600','4028','9',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('135','625','4015','7',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('136','555','4097','3',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('137','250','4099','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('138','75','4052','7',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('139','90','4090','2',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('140','90','4045','9',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('141','425','4094','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('142','275','4017','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('143','695','4069','8',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('144','85','4014','1',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('145','715','4040','8',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('146','165','4027','2',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('147','625','4055','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('148','585','4037','5',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('149','485','4048','4',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('150','700','4002','4',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('151','15','4043','3',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('152','105','4016','1',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('153','125','4004','10',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('154','440','4050','1',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('155','270','4081','6',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('156','530','4037','9',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('157','530','4029','6',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('158','595','4070','4',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('159','670','4054','5',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('160','715','4009','9',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('161','350','4039','2',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('162','255','4016','7',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('163','475','4089','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('164','300','4086','7',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('165','210','4043','7',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('166','300','4080','7',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('167','350','4086','2',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('168','540','4065','8',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('169','700','4035','3',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('170','700','4095','4',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('171','85','4038','4',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('172','415','4080','10',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('173','160','4064','6',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('174','490','4064','1',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('175','655','4083','10',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('176','400','4040','6',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('177','420','4092','1',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('178','500','4043','1',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('179','110','4086','4',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('180','335','4003','9',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('181','425','4086','2',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('182','295','4093','8',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('183','620','4038','9',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('184','180','4033','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('185','600','4079','9',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('186','615','4029','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('187','100','4098','5',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('188','90','4032','10',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('189','495','4029','4',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('190','165','4011','8',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('191','190','4086','7',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('192','210','4071','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('193','615','4007','7',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('194','225','4050','3',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('195','25','4001','3',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('196','100','4002','10',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('197','180','4055','9',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('198','295','4028','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('199','670','4018','1',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('200','440','4060','10',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('201','500','4014','8',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('202','190','4099','8',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('203','30','4096','1',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('204','240','4048','10',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('205','670','4043','4',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('206','20','4062','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('207','405','4071','2',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('208','355','4081','9',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('209','60','4031','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('210','495','4051','6',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('211','655','4053','4',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('212','180','4017','4',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('213','480','4055','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('214','55','4045','9',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('215','595','4056','3',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('216','430','4011','10',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('217','280','4053','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('218','95','4095','4',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('219','350','4047','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('220','635','4038','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('221','85','4033','1',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('222','425','4012','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('223','615','4055','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('224','635','4068','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('225','180','4093','3',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('226','335','4044','7',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('227','130','4023','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('228','175','4011','6',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('229','265','4081','9',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('230','400','4035','2',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('231','120','4063','6',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('232','460','4080','6',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('233','330','4030','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('234','590','4079','1',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('235','585','4004','2',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('236','685','4049','7',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('237','395','4060','4',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('238','75','4087','1',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('239','115','4057','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('240','255','4062','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('241','115','4016','2',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('242','595','4058','1',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('243','465','4034','2',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('244','585','4040','6',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('245','590','4095','6',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('246','510','4039','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('247','500','4064','9',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('248','675','4042','10',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('249','345','4051','4',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('250','480','4038','3',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('251','435','4044','7',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('252','700','4086','6',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('253','625','4027','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('254','230','4028','6',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('255','220','4088','1',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('256','120','4061','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('257','440','4000','3',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('258','210','4062','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('259','205','4028','2',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('260','335','4082','7',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('261','550','4068','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('262','185','4060','3',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('263','405','4047','6',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('264','625','4056','3',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('265','355','4056','9',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('266','535','4034','9',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('267','555','4037','7',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('268','660','4025','9',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('269','705','4017','2',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('270','145','4015','8',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('271','450','4031','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('272','75','4042','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('273','615','4037','7',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3141','105','4054','2',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3142','415','4085','8',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3143','585','4059','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3144','615','4049','3',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3145','375','4010','8',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3146','200','4078','3',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3147','515','4081','1',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3148','705','4053','9',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3149','585','4022','7',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3150','290','4033','10',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3151','520','4006','8',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3152','365','4081','10',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3153','470','4056','6',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3154','60','4057','1',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3155','445','4030','5',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3156','525','4050','1',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3157','350','4050','4',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3158','175','4031','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3159','335','4018','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3160','25','4030','3',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3161','675','4095','3',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3162','50','4079','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3163','355','4029','5',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3164','345','4079','9',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3165','15','4003','3',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3166','20','4033','8',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3167','45','4043','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3168','520','4057','2',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3169','330','4081','2',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3170','460','4066','2',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3171','700','4032','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3172','210','4097','6',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3173','110','4085','8',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3174','415','4001','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3175','95','4025','7',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3176','700','4067','9',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3177','655','4029','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3178','665','4072','10',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3179','170','4071','10',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3180','425','4038','2',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3181','565','4078','5',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3182','25','4029','10',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3183','235','4087','9',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3184','150','4077','5',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3185','390','4025','8',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3186','445','4083','1',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3187','50','4045','7',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3188','285','4033','4',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3189','350','4004','9',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3190','210','4092','8',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3191','140','4092','4',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3192','450','4040','3',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3193','155','4035','5',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3194','510','4026','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3195','105','4025','5',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3196','350','4053','7',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3197','685','4002','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3198','215','4007','1',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3199','450','4054','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3200','140','4075','2',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3201','600','4006','1',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3202','90','4041','10',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3203','440','4035','4',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3204','160','4064','5',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3205','355','4088','8',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3206','460','4044','3',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3207','585','4036','8',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3208','715','4014','4',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3209','295','4068','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3210','720','4076','4',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3211','230','4023','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3212','200','4070','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3213','415','4021','4',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3214','175','4034','5',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3215','495','4005','2',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3216','475','4088','6',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3217','570','4076','5',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3218','190','4064','5',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3219','645','4072','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3220','310','4091','8',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3221','325','4045','5',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3222','120','4089','10',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3223','70','4049','3',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3224','205','4048','10',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3225','550','4023','2',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3226','225','4048','1',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3227','440','4033','10',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3228','30','4093','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3229','170','4073','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3230','495','4000','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3231','595','4068','1',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3232','205','4075','10',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3233','130','4050','3',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3234','335','4053','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3235','535','4071','7',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3236','485','4091','2',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3237','365','4030','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3238','
690','4061','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3239','125','4010','9',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3240','135','4020','5',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3241','210','4074','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3242','585','4035','10',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3243','315','4026','3',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3244','380','4045','9',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3245','325','4070','3',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3246','655','4090','9',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3247','255','4020','10',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3248','130','4011','2',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3249','565','4005','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3250','150','4062','4',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3251','30','4064','2',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3252','700','4064','8',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3253','410','4070','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3254','430','4043','4',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3255','265','4023','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3256','595','4090','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3257','350','4094','6',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3258','490','4017','6',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3259','560','4068','9',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3260','650','4064','5',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3261','60','4099','6',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3262','35','4047','1',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3263','425','4012','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3264','260','4037','4',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3265','465','4021','1',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3266','450','4013','6',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3267','500','4098','9',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3268','320','4098','1',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3269','10','4075','7',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3270','310','4003','2',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3271','15','4028','7',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3272','670','4061','8',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3273','395','4016','1',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3274','55','4056','7',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3275','60','4039','1',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3276','75','4063','1',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3277','605','4015','9',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3278','635','4091','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3279','135','4052','2',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3280','670','4083','3',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3281','140','4011','6',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3282','570','4039','3',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3283','50','4044','9',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3284','415','4004','10',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3285','15','4074','2',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3286','450','4031','10',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3287','715','4083','2',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3288','495','4094','3',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3289','410','4098','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3290','240','4010','3',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3291','100','4084','10',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3292','80','4074','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3293','615','4038','1',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3294','405','4013','9',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3295','150','4061','10',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3296','195','4007','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3297','365','4045','8',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3298','340','4093','10',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3299','305','4078','7',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3300','255','4054','1',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3301','100','4030','9',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3302','370','4011','1',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3303','85','4024','4',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3304','260','4084','1',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3305','230','4055','6',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3306','460','4096','5',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3307','70','4021','6',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3308','485','4096','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3309','545','4005','2',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3310','20','4014','5',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3311','95','4086','7',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3312','495','4093','8',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3313','615','4021','3',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3314','120','4091','4',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3315','420','4060','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3316','60','4057','8',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3317','570','4009','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3318','100','4089','6',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3319','165','4081','1',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3320','485','4021','1',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3321','410','4072','1',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3322','190','4093','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3323','5','4072','9',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3324','545','4034','2',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3325','530','4014','2',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3326','60','4027','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3327','515','4014','5',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3328','605','4035','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3329','635','4090','3',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3330','580','4056','5',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3331','20','4094','3',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3332','245','4080','4',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3333','45','4064','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3334','115','4056','3',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3335','690','4023','1',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3336','115','4094','7',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3337','275','4029','3',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3338','210','4048','3',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3339','645','4041','10',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3340','305','4006','8',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3341','450','4051','7',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3342','500','4010','2',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3343','370','4018','7',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3344','480','4093','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3345','320','4045','7',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3346','670','4065','2',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3347','525','4056','3',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3348','510','4099','4',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3349','170','4098','5',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3350','135','4007','9',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3351','95','4050','3',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3352','35','4044','4',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3353','675','4082','8',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3354','125','4088','7',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3355','545','4016','9',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3356','70','4064','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3357','675','4077','7',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3358','260','4060','7',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3359','620','4092','2',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3360','140','4016','4',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3361','650','4083','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3362','475','4060','10',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3363','660','4037','1',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3364','305','4018','4',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3365','340','4073','6',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3366','395','4035','10',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3367','325','4054','6',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3368','310','4043','3',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3369','660','4051','1',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3370','70','4034','4',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3371','350','4062','1',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3372','565','4037','4',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3373','490','4004','5',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3374','50','4080','6',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3375','645','4009','9',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3376','40','4083','10',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3377','505','4083','7',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3378','485','4032','10',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3379','525','4010','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3380','300','4058','9',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3381','235','4024','5',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3382','135','4067','10',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3383','130','4007','3',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3384','550','4071','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3385','355','4053','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3386','675','4050','5',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3387','125','4015','2',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3388','170','4002','4',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3389','80','4050','1',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3390','665','4087','1',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3391','165','4007','4',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3392','715','4017','10',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3393','585','4085','1',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3394','685','4030','3',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3395','620','4082','3',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3396','585','4044','5',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3397','365','4073','6',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3398','100','4014','4',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3399','715','4082','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3400','150','4045','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('3401','645','4072','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1316','315','4076','3',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1317','455','4058','3',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1318','715','4016','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1319','565','4039','9',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1320','535','4087','10',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1321','480','4004','6',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1322','680','4050','10',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1323','540','4049','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1324','615','4045','7',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1325','245','4050','2',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1326','215','4075','2',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1327','175','4042','3',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1328','585','4052','8',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1329','640','4090','4',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1330','460','4024','4',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1331','195','4021','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1332','470','4033','3',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1333','250','4074','4',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1334','515','4030','1',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1335','720','4034','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1336','150','4013','4',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1337','340','4002','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1338','70','4007','7',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1339','220','4086','5',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1340','290','4061','7',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1341','470','4023','7',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1342','285','4042','7',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1343','505','4080','4',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1344','475','4084','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1345','645','4060','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1346','705','4074','3',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1347','80','4078','7',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1348','470','4041','9',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1349','240','4077','5',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1350','430','4052','4',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1351','580','4051','3',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1352','130','4021','5',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1353','160','4052','5',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1354','300','4045','8',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1355','175','4017','3',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1356','505','4019','5',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1357','310','4054','8',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1358','365','4096','9',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1359','360','4063','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1360','475','4018','9',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1361','215','4076','5',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1362','290','4021','5',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1363','470','4064','10',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1364','510','4002','4',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1365','10','4094','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1366','505','4082','5',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1367','680','4049','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1368','565','4094','10',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1369','515','4061','5',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1370','200','4034','4',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1371','360','4019','9',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1372','590','4046','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1373','655','4014','10',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1374','215','4042','10',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1375','245','4074','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1376','160','4022','7',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1377','615','4032','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1378','695','4030','8',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1379','675','4085','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1380','165','4090','9',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1381','325','4067','2',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1382','610','4041','1',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1383','375','4032','7',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1384','490','4010','3',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1385','370','4035','8',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1386','270','4096','9',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1387','720','4066','4',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1388','120','4016','1',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1389','95','4082','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1390','525','4053','3',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1391','260','4041','3',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1392','710','4004','1',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1393','460','4041','8',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1394','285','4048','9',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1395','305','4023','1',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1396','655','4008','4',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1397','395','4032','4',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1398','305','4064','5',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1399','370','4079','5',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1400','405','4021','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1401','155','4095','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1402','540','4032','4',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1403','100','4059','5',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1404','480','4083','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1405','235','4098','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1406','360','4079','4',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1407','360','4029','3',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1408','645','4007','7',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1409','510','4078','1',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1410','100','4046','3',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1411','235','4053','6',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1412','105','4045','3',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1413','145','4081','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1414','10','4048','5',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1415','190','4054','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1416','445','4012','1',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1417','245','4012','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1418','520','4043','8',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1419','690','4027','5',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1420','210','4079','5',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1421','270','4072','9',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1422','605','4015','7',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1423','635','4078','4',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1424','225','4053','1',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1425','665','4044','8',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1426','505','4082','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1427','655','4049','8',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1428','685','4095','1',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1429','615','4031','6',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1430','180','4058','10',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1431','295','4071','10',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1432','600','4041','7',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1433','415','4005','2',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1434','430','4073','4',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1435','110','4038','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1436','510','4069','4',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1437','520','4023','7',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1438','460','4033','3',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1439','605','4052','1',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1440','510','4090','3',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1441','295','4073','4',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1442','310','4042','7',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1443','410','4013','9',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1444','220','4069','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1445','190','4057','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1446','370','4008','3',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1447','285','4009','1',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1448','600','4066','2',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1449','575','4089','4',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1450','680','4082','8',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1451','665','4017','9',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1452','425','4024','5',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1453','475','4081','8',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1454','680','4096','6',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1455','260','4048','4',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1456','395','4051','7',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1457','430','4001','5',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1458','25','4068','4',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1459','215','4031','10',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1460','535','4083','4',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1461','650','4018','3',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1462','280','4071','4',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1463','190','4083','5',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1464','680','4084','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1465','175','4026','9',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1466','600','4022','3',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1467','400','4041','9',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1468','535','4039','2',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1469','285','4094','2',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1470','675','4026','8',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1471','680','4007','6',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1472','320','4001','5',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1473','465','4027','8',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1474','570','4057','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1475','695','4023','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1476','650','4019','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1477','35','4016','3',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1478','145','4085','9',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1479','190','4003','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1480','520','4073','8',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1481','60','4022','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1482','620','4097','8',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1483','710','4006','7',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1484','395','4046','7',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1485','280','4083','10',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1486','410','4095','2',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1487','65','4027','4',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1488','130','4002','3',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1489','170','4083','10',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1490','535','4058','10',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1491','355','4012','6',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1492','360','4078','10',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1493','260','4006','1',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1494','650','4023','7',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1495','160','4069','5',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1496','255','4057','5',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1497','450','4043','3',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1498','175','4077','2',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1499','695','4038','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1500','465','4073','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1501','680','4080','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1502','250','4047','2',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1503','565','4040','4',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1504','255','4030','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1505','215','4019','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1506','10','4034','2',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1507','675','4052','3',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1508','50','4078','7',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1509','185','4055','6',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1510','710','4073','7',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1511','275','4002','4',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1512','670','4081','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1513','695','4040','7',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1514','275','4047','2',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1515','240','4055','4',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1516','280','4017','8',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1517','25','4072','3',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1518','350','4044','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1519','55','4074','2',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1520','525','4093','1',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1521','295','4006','3',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1522','590','4041','6',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1523','380','4084','7',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1524','285','4088','2',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1525','335','4055','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1526','420','4028','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1527','635','4058','9',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1528','605','4054','7',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1529','460','4097','10',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1530','720','4013','10',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1531','430','4039','6',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1532','660','4064','5',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1533','85','4028','2',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1534','80','4068','3',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1535','310','4052','2',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1536','175','4055','1',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1537','155','4087','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1538','625','4049','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1539','310','4065','10',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1540','440','4007','7',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1541','285','4056','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1542','390','4063','2',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1543','460','4085','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1544','135','4015','7',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1545','720','4010','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1546','660','4013','2',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1547','245','4094','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1548','135','4041','4',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1549','255','4012','4',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1550','270','4084','1',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1551','625','4007','8',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1552','275','4047','7',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1553','545','4097','1',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1554','485','4003','8',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1555','55','4050','8',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1556','650','4047','8',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1557','265','4099','3',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1558','475','4031','1',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1559','90','4017','4',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1560','615','4079','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1561','565','4091','6',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1562','570','4097','3',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1563','420','4084','7',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1564','85','4063','4',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1565','145','4016','10',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1566','280','4035','6',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1567','115','4025','7',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1568','95','4078','3',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1569','190','4090','10',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1570','560','4028','10',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1571','15','4099','6',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1572','515','4029','10',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1573','110','4013','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1574','545','4097','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1575','240','4089','3',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1576','350','4093','3',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1577','155','4037','6',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1578','60','4096','10',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1579','435','4094','4',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1580','515','4065','10',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1581','255','4061','9',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1582','360','4048','5',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1583','390','4051','3',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1584','660','4021','5',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1585','320','4057','4',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1586','15','4060','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1587','540','4028','9',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1588','360','4086','1',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1589','445','4050','5',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1590','250','4085','6',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1591','685','4009','5',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1592','240','4063','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1593','535','4022','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1594','395','4000','2',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1595','225','4082','10',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1596','150','4091','3',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1597','75','4055','1',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1598','260','4061','5',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1599','105','4060','3',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1600','430','4004','5',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1601','610','4016','5',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1602','180','4029','5',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1603','100','4073','10',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1604','90','4058','4',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1605','475','4015','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1606','155','4042','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1607','45','4075','4',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1608','5','4079','4',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1609','650','4074','3',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1610','470','4072','9',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1611','345','4070','6',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1612','640','4037','9',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1613','570','4035','2',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1614','520','4073','8',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1615','630','4047','2',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1616','640','4080','6',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1617','85','4089','7',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1618','195','4064','8',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1619','130','4058','7',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1620','565','4046','10',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1621','305','4060','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1622','175','4058','4',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1623','630','4048','8',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1624','250','4062','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1625','45','4091','4',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1626','285','4025','7',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1627','410','4022','2',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1628','185','4013','3',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1629','470','4051','3',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1630','155','4093','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1631','600','4052','9',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1632','455','4099','6',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1633','490','4015','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1634','690','4074','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1635','295','4027','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1636','625','4012','4',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1637','320','4008','2',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1638','275','4085','2',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1639','435','4081','5',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1640','385','4047','1',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1641','365','4033','6',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1642','570','4039','1',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1643','60','4043','7',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1644','130','4053','5',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1645','530','4034','7',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1646','60','4080','9',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1647','290','4062','7',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1648','200','4087','6',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1649','445','4093','6',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1650','35','4098','10',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1651','345','4020','4',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1652','490','4041','4',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1653','370','4079','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1654','90','4071','6',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1655','40','4014','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1656','265','4039','7',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1657','340','4028','1',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1658','90','4030','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1659','650','4038','4',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1660','610','4005','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1661','425','4004','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1662','100','4057','8',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1663','155','4088','7',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1664','485','4091','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1665','395','4061','10',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1666','690','4099','5',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1667','270','4098','8',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1668','85','4042','6',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1669','720','4051','10',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1670','470','4005','3',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1671','330','4059','9',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1672','630','4099','2',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1673','30','4094','8',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1674','385','4099','1',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1675','685','4091','5',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1676','260','4026','10',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1677','680','4045','1',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1678','65','4085','8',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1679','195','4045','6',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1680','120','4004','10',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1681','205','4000','2',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1682','85','4095','2',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1683','595','4094','6',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1684','70','4003','6',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1685','70','4025','6',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1686','35','4007','5',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1687','115','4054','10',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1688','700','4056','1',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1689','540','4067','7',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1690','570','4055','6',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1691','530','4014','3',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1692','370','4005','3',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1693','650','4011','7',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1694','650','4090','2',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1695','195','4077','3',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1696','705','4005','1',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1697','485','4080','7',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1698','325','4005','1',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1699','700','4046','2',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1700','355','4057','6',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1701','595','4081','4',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1702','210','4011','3',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1703','670','4072','1',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1704','260','4055','8',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1705','435','4087','7',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1706','380','4026','9',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1707','150','4087','10',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1708','340','4009','8',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1709','580','4097','8',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1710','110','4082','8',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1711','395','4017','5',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1712','20','4034','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1713','695','4031','2',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1714','555','4019','2',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1715','425','4036','8',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1716','400','4002','5',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1717','635','4081','1',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1718','660','4089','3',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1719','5','4005','1',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1720','400','4074','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1721','555','4041','1',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1722','680','4072','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1723','90','4022','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1724','275','4023','1',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1725','630','4019','2',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1726','370','4090','5',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1727','370','4079','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1728','60','4075','8',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1729','590','4001','5',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1730','510','4043','4',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1731','215','4061','2',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1732','670','4092','10',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1733','580','4024','3',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1734','590','4029','2',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1735','690','4005','1',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1736','175','4090','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1737','270','4020','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1738','400','4072','8',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1739','35','4055','10',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1740','700','4082','8',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1741','25','4039','4',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1742','325','4085','1',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1743','480','4029','2',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1744','210','4079','10',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1745','405','4034','8',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1746','410','4002','9',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1747','440','4093','10',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1748','475','4065','10',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1749','705','4038','1',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1750','665','4084','8',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1751','250','4038','2',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1752','180','4095','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1753','135','4046','10',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1754','715','4095','9',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1755','15','4077','4',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1756','310','4026','6',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1757','705','4036','3',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1758','685','4018','10',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1759','105','4083','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1760','100','4037','1',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1761','530','4086','6',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1762','80','4081','4',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1763','240','4093','8',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1764','175','4040','2',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1765','550','4009','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1766','720','4091','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1767','235','4099','5',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1768','190','4047','1',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1769','25','4051','9',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1770','685','4007','8',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1771','295','4013','2',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1772','325','4086','5',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1773','70','4013','4',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1774','465','4019','3',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1775','125','4043','7',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1776','160','4003','8',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1777','125','4032','9',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1778','465','4044','4',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1779','330','4056','2',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1780','290','4014','1',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1781','330','4024','3',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1782','390','4035','2',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1783','170','4002','8',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1784','690','4077','9',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1785','670','4064','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1786','315','4083','9',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1787','300','4049','10',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1788','310','4085','3',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1789','120','4067','4',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1790','480','4052','10',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1791','370','4007','8',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1792','30','4068','1',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1793','540','4076','7',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1794','535','4045','7',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1795','310','4093','5',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1796','60','4030','4',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1797','235','4034','9',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1798','395','4052','7',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1799','610','4060','1',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1800','80','4041','8',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1801','30','4094','10',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1802','105','4015','1',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1803','370','4000','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1804','595','4031','2',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1805','580','4029','3',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1806','360','4004','9',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1807','230','4034','3',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1808','125','4048','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1809','420','4003','7',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1810','105','4041','4',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1811','390','4021','1',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1812','175','4044','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1813','670','4047','4',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1814','260','4017','9',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1815','60','4089','3',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1816','215','4043','7',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1817','600','4058','2',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1818','470','4058','8',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1819','545','4040','6',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1820','305','4039','9',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1821','270','4049','3',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1822','605','4050','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1823','320','4027','6',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1824','75','4012','10',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1825','340','4092','3',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1826','565','4031','7',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1827','205','4081','2',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1828','80','4042','7',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1829','285','4002','10',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1830','115','4051','7',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1831','15','4086','8',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1832','650','4028','6',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1833','640','4078','4',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1834','620','4038','10',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1835','235','4051','10',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1836','700','4008','8',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1837','460','4032','5',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1838','205','4070','5',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1839','120','4030','5',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1840','555','4088','4',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1841','650','4083','2',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1842','660','4083','9',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1843','500','4091','9',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1844','700','4007','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1845','75','4054','3',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1846','540','4028','9',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1847','330','4098','7',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1848','445','4024','4',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1849','680','4039','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1850','570','4027','5',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1851','205','4098','10',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1852','220','4057','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1853','50','4028','9',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1854','530','4053','1',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1855','635','4001','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1856','465','4033','6',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1857','575','4056','9',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1858','250','4028','3',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1859','60','4030','6',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1860','305','4013','9',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1861','605','4015','5',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1862','575','4062','3',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1863','295','4037','1',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1864','525','4063','2',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1865','660','4061','5',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1866','170','4043','6',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1867','565','4016','7',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1868','610','4035','5',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1869','75','4069','6',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1870','680','4003','3',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1871','110','4004','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1872','105','4038','10',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1873','290','4040','5',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1874','470','4022','4',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1875','325','4073','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1876','60','4055','5',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1877','185','4058','7',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1878','95','4031','1',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1879','555','4075','9',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1880','170','4033','9',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1881','325','4048','10',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1882','105','4012','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1883','605','4064','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1884','370','4053','8',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1885','415','4098','2',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1886','670','4096','2',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1887','515','4000','10',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1888','380','4072','8',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1889','645','4014','8',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1890','45','4026','5',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1891','480','4091','8',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1892','5','4041','10',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1893','535','4084','1',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1894','525','4016','3',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1895','405','4042','9',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1896','575','4004','4',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1897','180','4062','1',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1898','500','4000','4',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1899','615','4047','6',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1900','40','4087','9',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1901','560','4082','9',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1902','660','4070','9',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1903','240','4066','6',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1904','55','4053','1',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1905','705','4002','8',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1906','355','4048','8',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1907','35','4082','3',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1908','95','4053','8',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1909','315','4033','1',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1910','25','4054','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1911','390','4085','10',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1912','705','4031','4',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1913','170','4074','7',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1914','220','4079','1',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1915','365','4096','4',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1916','470','4005','3',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1917','465','4001','6',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1918','640','4079','6',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1919','345','4076','6',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1920','565','4063','9',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1921','650','4004','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1922','650','4050','10',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1923','515','4095','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1924','245','4063','5',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1925','480','4026','9',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1926','180','4074','1',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1927','370','4094','4',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1928','35','4091','1',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1929','315','4050','5',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1930','145','4010','2',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1931','35','4030','1',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1932','80','4029','9',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1933','175','4001','10',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1934','270','4000','3',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1935','355','4006','10',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1936','15','4046','10',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1937','590','4079','4',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1938','70','4005','7',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1939','360','4015','2',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1940','550','4087','5',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1941','190','4058','3',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1942','420','4031','6',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1943','90','4011','7',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1944','310','4010','10',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1945','720','4049','5',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1946','715','4082','9',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1947','325','4072','6',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1948','490','4036','7',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1949','395','4018','8',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1950','50','4058','3',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1951','490','4087','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1952','420','4058','1',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1953','450','4076','3',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1954','645','4079','10',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1955','320','4064','2',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1956','650','4056','10',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1957','330','4050','8',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1958','55','4030','2',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1959','235','4099','5',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1960','75','4007','6',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1961','210','4001','9',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1962','585','4077','6',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1963','90','4003','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1964','425','4084','6',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1965','195','4011','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1966','600','4074','3',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1967','540','4084','1',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1968','425','4031','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1969','85','4042','2',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1970','515','4057','3',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1971','580','4033','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1972','310','4085','7',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1973','90','4052','4',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1974','35','4062','9',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1975','330','4095','10',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1976','680','4082','6',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1977','545','4055','6',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1978','690','4027','9',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1979','655','4043','1',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1980','310','4046','9',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1981','285','4003','3',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1982','165','4028','5',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1983','35','4060','2',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1984','435','4048','7',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1985','410','4052','4',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1986','175','4037','5',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1987','305','4021','6',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1988','270','4077','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1989','565','4031','5',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1990','15','4003','5',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1991','455','4003','4',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1992','540','4027','6',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1993','170','4070','7',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1994','95','4097','10',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1995','575','4026','10',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1996','185','4054','4',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1997','570','4000','5',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1998','505','4096','9',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('1999','365','4001','6',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2000','315','4044','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2001','275','4083','8',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2002','635','4028','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2003','315','4005','6',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2004','105','4040','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2005','95','4048','10',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2006','205','4069','5',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2007','695','4092','2',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2008','405','4088','8',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2009','200','4039','10',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2010','345','4015','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2011','370','4057','10',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2012','460','4011','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2013','95','4024','9',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2014','315','4061','5',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2015','220','4067','1',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2016','395','4096','2',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2017','675','4020','10',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2018','170','4056','4',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2019','5','4001','1',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2020','650','4082','6',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2021','125','4045','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2022','440','4012','9',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2023','310','4004','7',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2024','235','4047','4',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2025','120','4062','5',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2026','640','4057','9',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2027','115','4013','6',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2028','475','4081','2',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2029','25','4098','4',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2030','35','4033','6',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2031','15','4098','2',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2032','280','4034','3',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2033','150','4027','1',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2034','555','4070','5',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2035','425','4050','4',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2036','450','4066','9',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2037','150','4059','9',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2038','705','4051','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2039','720','4002','4',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2040','705','4075','1',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2041','410','4092','1',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2042','215','4061','9',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2043','355','4054','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2044','580','4025','6',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2045','355','4070','6',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2046','345','4048','2',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2047','675','4023','8',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2048','435','4089','5',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2049','370','4000','5',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2050','85','4082','7',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2051','200','4024','8',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2052','425','4039','5',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2053','145','4054','1',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2054','600','4015','7',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2055','165','4076','6',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2056','325','4082','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2057','655','4076','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2058','355','4081','2',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2059','105','4008','10',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2060','555','4083','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2061','610','4005','5',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2062','530','4069','6',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2063','470','4030','3',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2064','170','4003','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2065','370','4029','8',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2066','175','4053','4',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2067','60','4066','4',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2068','250','4049','1',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2069','675','4046','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2070','420','4032','1',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2071','180','4034','10',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2072','175','4029','10',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2073','30','4077','3',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2074','225','4064','8',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2075','535','4096','4',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2076','645','4087','2',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2077','720','4078','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2078','265','4090','7',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2079','285','4053','9',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2080','500','4077','1',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2081','365','4006','10',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2082','140','4023','8',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2083','130','4029','8',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2084','700','4013','2',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2085','670','4003','3',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2086','65','4066','2',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2087','5','4037','2',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2088','680','4097','10',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2089','245','4007','10',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2090','690','4050','10',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2091','505','4069','2',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2092','115','4015','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2093','260','4023','2',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2094','5','4023','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2095','450','4047','3',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2096','170','4098','8',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2097','705','4036','9',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2098','495','4053','4',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2099','130','4033','2',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2100','705','4008','3',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2101','595','4012','5',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2102','495','4093','2',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2103','500','4012','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2104','15','4091','7',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2105','600','4041','1',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2106','130','4045','4',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2107','130','4081','10',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2108','265','4004','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2109','625','4021','5',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2110','600','4034','2',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2111','670','4090','7',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2112','105','4030','9',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2113','250','4010','10',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2114','240','4048','1',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2115','690','4078','10',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2116','340','4024','4',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2117','675','4037','3',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2118','685','4095','3',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2119','340','4039','9',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2120','720','4055','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2121','10','4030','9',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2122','150','4037','9',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2123','435','4023','3',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2124','515','4005','9',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2125','290','4095','5',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2126','60','4077','5',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2127','480','4025','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2128','250','4058','6',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2129','470','4055','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2130','650','4010','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2131','685','4094','9',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2132','475','4038','7',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2133','625','4003','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2134','85','4057','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2135','120','4070','5',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2136','80','4085','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2137','435','4072','5',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2138','195','4090','1',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2139','240','4045','7',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2140','130','4067','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2141','380','4027','7',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2142','720','4005','8',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2143','460','4098','5',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2144','260','4030','1',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2145','105','4090','4',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2146','285','4088','2',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2147','35','4037','9',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2148','690','4072','5',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2149','140','4054','1',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2150','555','4080','10',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2151','150','4081','10',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2152','330','4066','5',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2153','705','4009','2',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2154','295','4093','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2155','170','4049','6',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2156','65','4067','2',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2157','335','4008','10',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2158','610','4083','5',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2159','115','4070','6',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2160','25','4094','1',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2161','295','4004','5',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2162','100','4090','7',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2163','525','4012','6',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2164','150','4093','10',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2165','55','4009','9',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2166','235','4052','6',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2167','305','4008','2',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2168','315','4022','9',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2169','310','4056','7',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2170','110','4090','5',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2171','215','4002','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2172','260','4036','10',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2173','65','4032','7',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2174','655','4055','9',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2175','565','4036','6',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2176','425','4024','8',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2177','80','4081','6',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2178','505','4043','6',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2179','230','4031','2',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2180','160','4046','2',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2181','380','4068','9',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2182','395','4060','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2183','410','4047','8',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2184','645','4002','2',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2185','375','4087','2',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2186','625','4058','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2187','565','4077','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2188','155','4035','2',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2189','300','4000','10',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2190','155','4020','3',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2191','115','4098','1',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2192','705','4055','5',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2193','420','4038','2',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2194','400','4068','2',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2195','210','4043','2',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2196','75','4008','4',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2197','705','4074','10',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2198','600','4075','10',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2199','575','4094','6',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2200','315','4055','7',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2201','335','4049','7',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2202','5','4008','2',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2203','455','4053','2',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2204','380','4021','9',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2205','215','4047','1',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2206','495','4087','7',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2207','590','4054','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2208','80','4074','1',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2209','685','4038','6',TO_DATE('27/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2210','650','4046','8',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2211','160','4084','2',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2212','140','4018','6',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2213','640','4089','7',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2214','445','4063','10',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2215','505','4016','3',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2216','545','4037','6',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2217','55','4009','6',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2218','150','4073','1',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2219','670','4063','10',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2220','550','4099','2',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2221','475','4016','10',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2222','690','4060','6',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2223','200','4025','7',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2224','620','4010','5',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2225','450','4056','6',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2226','665','4093','3',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2227','715','4003','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2228','690','4005','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2229','25','4000','3',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2230','435','4048','1',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2231','570','4061','8',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2232','535','4008','9',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2233','425','4059','6',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2234','710','4020','7',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2235','325','4013','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2236','135','4016','1',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2237','135','4072','9',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2238','675','4077','8',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2239','345','4063','8',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2240','165','4099','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2241','470','4093','2',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2242','455','4080','9',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2243','395','4027','6',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2244','500','4052','4',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2245','405','4068','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2246','260','4036','5',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2247','335','4081','1',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2248','550','4034','7',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2249','460','4032','1',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2250','260','4033','3',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2251','475','4055','2',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2252','475','4029','6',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2253','675','4026','8',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2254','355','4002','10',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2255','240','4016','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2256','630','4004','7',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2257','275','4001','10',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2258','130','4047','3',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2259','75','4027','10',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2260','200','4081','1',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2261','355','4066','5',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2262','645','4042','2',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2263','690','4067','6',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2264','5','4043','2',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2265','700','4012','3',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2266','370','4043','5',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2267','425','4053','3',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2268','400','4090','4',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2269','430','4042','10',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2270','265','4028','4',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2271','285','4077','3',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2272','405','4016','9',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2273','635','4001','8',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2274','160','4022','5',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2275','335','4002','7',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2276','680','4049','5',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2277','375','4083','3',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2278','455','4009','5',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2279','700','4078','4',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2280','100','4064','2',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2281','530','4074','4',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2282','400','4071','8',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2283','545','4068','7',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2284','585','4064','9',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2285','675','4019','3',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2286','430','4015','3',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2287','575','4022','3',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2288','250','4038','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2289','265','4084','2',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2290','605','4059','1',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2291','480','4058','4',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2292','680','4033','6',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2293','160','4051','10',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2294','485','4002','1',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2295','135','4000','7',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2296','260','4003','9',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2297','620','4082','9',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2298','665','4016','6',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2299','125','4060','5',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2300','135','4051','2',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2301','620','4077','1',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2302','630','4093','5',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2303','565','4019','4',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2304','460','4042','1',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2305','400','4019','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2306','170','4019','2',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2307','335','4088','7',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2308','280','4069','8',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2309','255','4094','8',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2310','285','4023','10',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2311','455','4006','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2312','690','4000','3',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2313','610','4040','4',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2314','670','4057','1',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2315','475','4077','1',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2316','165','4058','10',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2317','380','4081','3',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2318','535','4083','7',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2319','255','4053','2',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2320','100','4087','4',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2321','325','4089','7',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2322','50','4029','10',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2323','160','4053','1',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2324','190','4014','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2325','400','4092','6',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2326','650','4091','10',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2327','330','4003','9',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2328','595','4088','6',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2329','80','4005','2',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2330','90','4080','4',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2331','375','4043','3',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2332','465','4079','7',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2333','410','4074','10',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2334','505','4035','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2335','35','4025','3',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2336','650','4004','4',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2337','715','4043','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2338','295','4067','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2339','340','4045','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2340','195','4075','6',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2341','470','4084','6',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2342','390','4032','4',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2343','95','4078','1',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2344','520','4014','7',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2345','220','4082','4',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2346','10','4051','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2347','360','4069','3',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2348','70','4096','7',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2349','280','4080','4',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2350','520','4017','5',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2351','595','4005','4',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2352','670','4085','1',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2353','100','4082','1',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2354','85','4088','1',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2355','670','4053','5',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2356','275','4054','6',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2357','545','4033','1',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2358','460','4062','2',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2359','520','4010','6',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2360','690','4091','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2361','645','4009','10',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2362','600','4043','9',TO_DATE('15/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2363','445','4061','5',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2364','515','4046','7',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2365','415','4059','2',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2366','315','4049','4',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2367','445','4043','7',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2368','490','4016','5',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2369','530','4023','8',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2370','150','4081','10',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2371','140','4048','9',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2372','715','4053','5',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2373','215','4004','4',TO_DATE('06/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2374','125','4028','6',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2375','590','4019','9',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2376','370','4080','10',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2377','250','4067','9',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2378','365','4042','2',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2379','40','4046','5',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2380','550','4040','1',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2381','320','4063','2',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2382','360','4099','7',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2383','470','4087','2',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2384','255','4054','8',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2385','715','4034','1',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2386','85','4095','3',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2387','280','4024','6',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2388','265','4017','9',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2389','15','4007','1',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2390','545','4081','1',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2391','120','4040','4',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2392','550','4074','2',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2393','340','4038','10',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2394','540','4023','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2395','665','4056','9',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2396','680','4009','9',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2397','580','4012','7',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2398','505','4000','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2399','370','4064','3',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2400','240','4082','4',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2401','325','4073','7',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2402','65','4034','5',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2403','645','4055','3',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2404','115','4007','10',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2405','410','4074','10',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2406','415','4089','7',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2407','640','4053','7',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2408','680','4020','1',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2409','350','4090','9',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2410','85','4080','4',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2411','400','4039','1',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2412','45','4030','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2413','600','4022','10',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2414','495','4049','5',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2415','315','4056','9',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2416','565','4086','8',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2417','460','4045','1',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2418','65','4059','10',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2419','605','4003','3',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2420','265','4058','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2421','450','4023','9',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2422','680','4017','10',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2423','375','4094','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2424','260','4031','6',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2425','555','4033','5',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2426','645','4093','5',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2427','310','4048','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2428','710','4038','3',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2429','635','4011','9',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2430','395','4039','6',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2431','615','4035','7',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2432','720','4012','9',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2433','670','4060','5',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2434','470','4092','4',TO_DATE('16/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2435','315','4019','7',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2436','145','4088','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2437','325','4078','8',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2438','540','4048','2',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2439','700','4031','9',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2440','115','4076','8',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2441','715','4082','8',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2442','650','4054','6',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2443','580','4057','7',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2444','5','4035','9',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2445','620','4088','7',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2446','40','4034','5',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2447','135','4086','8',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2448','695','4068','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2449','230','4028','8',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2450','215','4032','2',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2451','545','4061','7',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2452','410','4087','2',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2453','620','4073','5',TO_DATE('19/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2454','530','4054','3',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2455','40','4066','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2456','660','4018','10',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2457','250','4009','1',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2458','405','4043','6',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2459','150','4053','1',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2460','635','4001','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2461','400','4037','9',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2462','205','4052','9',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2463','135','4022','2',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2464','280','4029','9',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2465','155','4074','9',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2466','560','4054','3',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2467','80','4073','4',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2468','15','4037','6',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2469','350','4061','9',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2470','605','4092','4',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2471','400','4023','10',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2472','135','4014','4',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2473','30','4063','6',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2474','15','4023','6',TO_DATE('06/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2475','345','4077','6',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2476','230','4057','8',TO_DATE('15/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2477','540','4009','5',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2478','360','4092','6',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2479','235','4041','3',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2480','580','4063','1',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2481','515','4039','2',TO_DATE('22/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2482','375','4054','6',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2483','55','4089','5',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2484','625','4013','6',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2485','190','4055','10',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2486','350','4057','2',TO_DATE('03/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2487','455','4028','2',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2488','570','4061','10',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2489','295','4099','5',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2490','180','4027','4',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2491','640','4089','7',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2492','305','4087','7',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2493','250','4017','9',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2494','530','4068','1',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2495','365','4053','6',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2496','265','4080','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2497','665','4046','1',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2498','275','4071','1',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2499','675','4096','2',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2500','680','4072','1',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2501','270','4077','10',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2502','170','4026','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2503','345','4079','2',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2504','20','4055','6',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2505','215','4061','1',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2506','80','4047','3',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2507','215','4017','1',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2508','140','4069','3',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2509','675','4018','9',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2510','565','4098','8',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2511','580','4002','8',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2512','395','4088','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2513','670','4055','6',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2514','285','4098','9',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2515','585','4049','8',TO_DATE('23/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2516','575','4040','1',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2517','500','4027','3',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2518','155','4072','10',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2519','275','4061','9',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2520','140','4058','9',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2521','545','4079','3',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2522','90','4081','2',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2523','255','4057','7',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2524','20','4076','4',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2525','290','4036','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2526','530','4067','4',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2527','385','4015','9',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2528','60','4040','1',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2529','605','4007','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2530','145','4064','7',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2531','385','4098','2',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2532','315','4052','9',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2533','550','4035','3',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2534','385','4065','1',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2535','415','4060','4',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2536','555','4056','2',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2537','520','4020','4',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2538','265','4059','4',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2539','60','4016','5',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2540','265','4060','2',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2541','540','4021','3',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2542','440','4074','8',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2543','105','4024','1',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2544','130','4071','9',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2545','325','4073','3',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2546','290','4096','10',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2547','405','4030','4',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2548','195','4081','1',TO_DATE('15/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2549','645','4073','7',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2550','610','4033','2',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2551','500','4005','9',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2552','210','4061','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2553','355','4030','1',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2554','190','4051','10',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2555','345','4060','6',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2556','290','4057','6',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2557','620','4066','1',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2558','160','4059','10',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2559','370','4031','4',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2560','250','4099','2',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2561','85','4081','8',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2562','655','4045','5',TO_DATE('17/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2563','500','4047','9',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2564','290','4052','7',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2565','570','4002','3',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2566','710','4095','6',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2567','340','4069','4',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2568','400','4056','6',TO_DATE('02/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2569','635','4028','5',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2570','245','4071','10',TO_DATE('05/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2571','650','4078','2',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2572','665','4079','7',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2573','665','4091','2',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2574','385','4002','5',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2575','655','4040','10',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2576','560','4036','10',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2577','460','4085','4',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2578','15','4061','2',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2579','440','4048','5',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2580','210','4081','5',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2581','155','4061','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2582','290','4055','5',TO_DATE('27/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2583','645','4043','6',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2584','690','4093','8',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2585','285','4063','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2586','275','4069','8',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2587','520','4057','6',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2588','620','4025','10',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2589','690','4051','7',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2590','115','4044','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2591','105','4020','1',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2592','210','4099','1',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2593','195','4027','1',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2594','690','4028','9',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2595','685','4089','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2596','475','4078','4',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2597','720','4083','10',TO_DATE('02/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2598','30','4086','6',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2599','60','4052','3',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2600','430','4046','9',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2601','500','4039','3',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2602','5','4086','9',TO_DATE('18/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2603','245','4099','9',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2604','295','4030','10',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2605','605','4036','4',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2606','325','4048','8',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2607','175','4047','8',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2608','255','4084','9',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2609','60','4019','6',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2610','270','4092','6',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2611','670','4030','3',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2612','210','4083','8',TO_DATE('01/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2613','480','4010','4',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2614','465','4034','7',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2615','115','4038','2',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2616','350','4073','3',TO_DATE('01/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2617','5','4040','1',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2618','250','4076','6',TO_DATE('20/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2619','250','4050','10',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2620','70','4083','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2621','425','4007','9',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2622','575','4078','10',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2623','645','4084','2',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2624','325','4044','1',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2625','690','4068','2',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2626','190','4048','10',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2627','510','4032','4',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2628','120','4019','9',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2629','350','4065','5',TO_DATE('24/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2630','165','4094','4',TO_DATE('10/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2631','585','4079','6',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2632','40','4033','4',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2633','635','4049','4',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2634','445','4000','4',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2635','435','4092','8',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2636','235','4091','2',TO_DATE('24/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2637','215','4029','8',TO_DATE('02/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2638','300','4037','7',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2639','595','4007','4',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2640','395','4027','5',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2641','5','4055','3',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2642','255','4011','5',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2643','630','4062','7',TO_DATE('24/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2644','265','4091','7',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2645','315','4082','5',TO_DATE('07/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2646','335','4047','1',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2647','435','4091','7',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2648','485','4064','9',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2649','705','4024','3',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2650','395','4044','3',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2651','670','4070','3',TO_DATE('16/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2652','715','4001','8',TO_DATE('04/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2653','40','4071','5',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2654','570','4029','4',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2655','285','4088','10',TO_DATE('19/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2656','80','4036','9',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2657','490','4040','8',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2658','90','4090','8',TO_DATE('25/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2659','590','4069','6',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2660','480','4003','6',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2661','600','4083','2',TO_DATE('25/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2662','220','4081','7',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2663','645','4069','2',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2664','235','4083','4',TO_DATE('26/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2665','605','4011','1',TO_DATE('09/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2666','465','4054','10',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2667','365','4020','7',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2668','400','4070','6',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2669','90','4080','4',TO_DATE('02/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2670','710','4001','5',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2671','175','4086','8',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2672','75','4047','7',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2673','720','4031','9',TO_DATE('04/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2674','475','4024','9',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2675','15','4096','2',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2676','535','4009','1',TO_DATE('22/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2677','590','4078','9',TO_DATE('27/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2678','160','4030','2',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2679','480','4070','9',TO_DATE('13/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2680','540','4046','7',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2681','565','4002','4',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2682','635','4060','9',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2683','480','4029','5',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2684','15','4053','2',TO_DATE('08/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2685','185','4090','6',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2686','595','4070','6',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2687','30','4087','1',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2688','220','4065','5',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2689','500','4096','5',TO_DATE('22/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2690','520','4072','4',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2691','485','4071','6',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2692','25','4084','2',TO_DATE('01/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2693','315','4064','7',TO_DATE('12/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2694','475','4059','2',TO_DATE('04/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2695','290','4022','1',TO_DATE('21/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2696','385','4062','4',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2697','665','4037','4',TO_DATE('14/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2698','430','4090','9',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2699','540','4009','2',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2700','220','4062','1',TO_DATE('25/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2701','375','4012','7',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2702','255','4024','2',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2703','620','4076','5',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2704','365','4023','6',TO_DATE('09/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2705','480','4034','3',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2706','135','4052','8',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2707','690','4013','5',TO_DATE('08/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2708','550','4072','6',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2709','570','4076','7',TO_DATE('21/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2710','500','4059','4',TO_DATE('01/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2711','115','4028','5',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2712','540','4030','2',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2713','655','4020','4',TO_DATE('07/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2714','255','4052','3',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2715','270','4002','4',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2716','710','4003','9',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2717','195','4068','10',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2718','440','4088','8',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2719','290','4062','8',TO_DATE('28/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2720','185','4011','2',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2721','215','4096','4',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2722','530','4026','5',TO_DATE('26/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2723','705','4057','9',TO_DATE('11/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2724','405','4081','2',TO_DATE('28/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2725','155','4093','9',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2726','350','4028','5',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2727','125','4033','8',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2728','240','4041','3',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2729','615','4086','4',TO_DATE('07/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2730','180','4018','6',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2731','95','4032','2',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2732','625','4044','7',TO_DATE('24/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2733','165','4044','8',TO_DATE('20/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2734','415','4090','3',TO_DATE('18/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2735','90','4065','1',TO_DATE('08/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2736','315','4017','1',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2737','405','4041','8',TO_DATE('09/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2738','710','4019','3',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2739','405','4064','8',TO_DATE('12/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2740','30','4043','3',TO_DATE('14/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2741','535','4030','3',TO_DATE('06/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2742','185','4075','4',TO_DATE('22/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2743','430','4000','1',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2744','345','4042','10',TO_DATE('26/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2745','710','4045','9',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2746','270','4070','5',TO_DATE('14/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2747','205','4091','4',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2748','670','4066','6',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2749','710','4078','3',TO_DATE('19/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2750','60','4011','2',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2751','605','4041','7',TO_DATE('11/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2752','460','4067','10',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2753','620','4003','3',TO_DATE('03/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2754','375','4093','8',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2755','360','4040','8',TO_DATE('05/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2756','10','4053','10',TO_DATE('13/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2757','395','4053','9',TO_DATE('05/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2758','330','4054','10',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2759','565','4052','6',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2760','285','4030','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2761','150','4061','6',TO_DATE('04/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2762','220','4042','3',TO_DATE('11/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2763','655','4021','5',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2764','600','4049','8',TO_DATE('03/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2765','95','4071','3',TO_DATE('21/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2766','440','4079','1',TO_DATE('10/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2767','145','4074','7',TO_DATE('28/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2768','630','4083','4',TO_DATE('11/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2769','65','4045','3',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2770','580','4035','1',TO_DATE('17/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2771','100','4043','9',TO_DATE('19/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2772','110','4022','4',TO_DATE('06/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2773','130','4062','10',TO_DATE('28/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2774','230','4009','3',TO_DATE('26/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2775','125','4058','3',TO_DATE('09/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2776','235','4051','7',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2777','590','4093','5',TO_DATE('07/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2778','85','4088','9',TO_DATE('10/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2779','390','4001','10',TO_DATE('10/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2780','520','4077','4',TO_DATE('03/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2781','150','4052','7',TO_DATE('23/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2782','485','4076','5',TO_DATE('08/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2783','495','4003','3',TO_DATE('20/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2784','515','4074','9',TO_DATE('23/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2785','660','4062','4',TO_DATE('25/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2786','360','4029','10',TO_DATE('18/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2787','315','4072','2',TO_DATE('14/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2788','245','4059','3',TO_DATE('18/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2789','615','4057','9',TO_DATE('17/02/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2790','305','4073','7',TO_DATE('05/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2791','485','4068','10',TO_DATE('12/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2792','670','4002','10',TO_DATE('23/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2793','215','4019','2',TO_DATE('12/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2794','30','4037','9',TO_DATE('27/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2795','380','4059','5',TO_DATE('20/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2796','150','4004','1',TO_DATE('16/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2797','460','4096','7',TO_DATE('16/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2798','290','4065','2',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2799','345','4089','5',TO_DATE('21/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2800','40','4060','3',TO_DATE('13/01/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2801','665','4025','3',TO_DATE('17/04/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2802','155','4088','10',TO_DATE('13/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2803','600','4065','10',TO_DATE('15/03/25','DD/MM/RR'));
INSERT INTO reserva(ID_RESERVA,ID_CLIENTE,ID_BOLETO,CANTIDAD,FECHA_RESERVA) VALUES ('2804','240','4059','8',TO_DATE('16/03/25','DD/MM/RR'));

REM INSERTING into VENTA
SET DEFINE OFF;
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1002',TO_DATE('29/04/25','DD/MM/RR'),'90000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1003',TO_DATE('01/05/25','DD/MM/RR'),'10000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1004',TO_DATE('27/04/25','DD/MM/RR'),'160000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1005',TO_DATE('28/04/25','DD/MM/RR'),'160000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1006',TO_DATE('30/04/25','DD/MM/RR'),'100000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1007',TO_DATE('28/04/25','DD/MM/RR'),'100000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1008',TO_DATE('01/05/25','DD/MM/RR'),'90000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1009',TO_DATE('29/04/25','DD/MM/RR'),'90000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1010',TO_DATE('30/04/25','DD/MM/RR'),'10000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1000',TO_DATE('28/04/25','DD/MM/RR'),'140000');
INSERT INTO venta(ID_VENTA,FECHA_VENTA,COBRO_EXTRA) VALUES ('1001',TO_DATE('28/04/25','DD/MM/RR'),'150000');


REM INSERTING into detalleventa
SET DEFINE OFF;
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','500000','1001','5073');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','400000','1002','5098');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','1200000','1002','5059');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('2','2000000','1003','5093');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','900000','1003','5013');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('2','250000','1003','5070');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','1200000','1003','5027');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','250000','1004','5095');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','2000000','1004','5065');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','1000000','1004','5035');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('2','250000','1005','5039');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','350000','1005','5042');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','3000000','1005','5084');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','550000','1005','5074');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','500000','1005','5088');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','1000000','1006','5023');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','1400000','1006','5037');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('2','250000','1006','5010');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','1200000','1006','5045');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','3000000','1007','5009');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('1','1400000','1007','5090');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','800000','1007','5078');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','800000','1008','5049');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','1300000','1008','5077');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','3000000','1009','5018');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','3000000','1009','5069');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','500000','1009','5019');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','300000','1009','5033');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','700000','1009','5076');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','1000000','1010','5048');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('3','550000','1010','5032');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('5','1000000','1000','5051');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('4','300000','1001','5061');
INSERT INTO detalleventa(CANTIDAD,PRECIO,ID_VENTA,ID_BOLETO) VALUES ('2','500000','1010','5063');


REM INSERTING into elenco
SET DEFINE OFF;
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','1');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','5');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','8');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','30');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','38');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','39');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','48');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','64');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','69');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('10','70');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','2');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','31');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','47');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','49');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','51');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','54');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','56');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','73');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('20','79');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('30','2');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('30','16');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('30','21');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('30','38');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('30','57');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','11');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','29');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','44');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','56');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','59');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('40','80');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','14');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','19');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','26');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','56');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','59');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('50','78');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','10');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','15');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','46');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','48');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','54');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('60','77');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('70','1');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('70','2');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('70','8');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('80','8');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('80','43');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('80','53');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('90','27');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('90','28');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('90','40');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','5');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','12');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','39');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','47');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','52');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','53');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('100','62');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','1');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','3');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','21');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','37');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','47');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','51');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('110','63');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','4');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','12');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','13');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','20');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','23');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','32');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('120','33');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','5');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','7');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','21');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','26');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','50');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('130','52');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','13');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','18');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','30');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','54');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','55');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','59');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','77');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('140','81');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('150','33');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','6');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','33');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','36');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','44');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','55');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','59');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','61');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','75');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('160','82');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('170','4');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('170','12');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('170','31');
INSERT INTO elenco (ID_OBRA,ID_ARTISTA) VALUES ('170','59');
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE INFORME_EVENTO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE INFORME_EVENTO 
( ID_EVENTO NUMBER PRIMARY KEY
,  NOMBRE_EVENTO VARCHAR2(100) NOT NULL 
, FECHA DATE NOT NULL 
, ANIO NUMBER(4) NOT NULL 
, NOMBRE_LUGAR VARCHAR2(100)
,CONSTRAINT informe_ev_FK FOREIGN KEY(id_evento) REFERENCES evento(id_evento)
);
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE DETALLE_ENTRADA_EVENTO CASCADE CONSTRAINTS';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
            RAISE;
        END IF;
END;
/
CREATE TABLE DETALLE_ENTRADA_EVENTO 
(
id_evento NUMBER  
,id_categoria NUMBER  
,  NOMBRE_EVENTO VARCHAR2(100) NOT NULL 
, NOMBRE_CATEGORIA VARCHAR2(50) 
, fecha date 
, PRECIO NUMBER 
,mensaje VARCHAR2(100)
,CANTIDAD_BOLETO_RESER NUMBER,
CONSTRAINT detalle_ev_PK PRIMARY KEY(id_evento,id_categoria),
CONSTRAINT detalle_ev_FK FOREIGN KEY(id_evento) REFERENCES evento(id_evento),
CONSTRAINT detalle_ev2_FK FOREIGN KEY(id_categoria) REFERENCES categoria_boleto(id_categoria)
);

UPDATE boleto 
SET precio=400000
WHERE id_evento=100 AND id_categoria=1;
COMMIT;
UPDATE boleto 
SET precio=350000
WHERE id_evento=100 AND id_categoria=3;
COMMIT;
UPDATE boleto 
SET precio=750000
WHERE id_evento=200 AND id_categoria=2;
COMMIT;
UPDATE boleto 
SET precio=800000
WHERE id_evento=200 AND id_categoria=1;
COMMIT;
-- ============================================================
-- DATOS DE PRUEBA ADICIONALES
-- Se agregan 50 registros por tabla base donde aplica.
-- IDs nuevos elegidos fuera de los rangos existentes para evitar duplicados.
-- ============================================================

-- 50 obras adicionales
INSERT INTO obra (id_obra, titulo, anio)
SELECT 1000 + LEVEL - 1,
       'Obra de prueba ' || TO_CHAR(LEVEL),
       2000 + MOD(LEVEL, 25)
FROM dual
CONNECT BY LEVEL <= 50;

-- 50 artistas adicionales
INSERT INTO artista (id_artista, nombre_real, nombre_artistico, fecha_nacimiento)
SELECT 1000 + LEVEL - 1,
       'Artista Prueba ' || TO_CHAR(LEVEL),
       'Alias Prueba ' || TO_CHAR(LEVEL),
       TO_DATE('01-01-1970','dd-mm-yyyy') + (LEVEL * 137)
FROM dual
CONNECT BY LEVEL <= 50;

-- 50 clientes adicionales
INSERT INTO cliente (id_cliente, nombre_cliente, apellido_cliente, email)
SELECT 1000 + LEVEL - 1,
       'Cliente' || TO_CHAR(LEVEL),
       'Prueba' || TO_CHAR(LEVEL),
       'cliente.prueba' || TO_CHAR(LEVEL) || '@correo.cl'
FROM dual
CONNECT BY LEVEL <= 50;

-- 50 lugares adicionales
INSERT INTO lugar (id_lugar, nombre_lugar, direccion, capacidad)
SELECT 2000 + LEVEL - 1,
       'Lugar de prueba ' || TO_CHAR(LEVEL),
       'Direccion de prueba ' || TO_CHAR(LEVEL),
       100 + (LEVEL * 10)
FROM dual
CONNECT BY LEVEL <= 50;

-- 50 categorias de boleto adicionales
INSERT INTO categoria_boleto (id_categoria, nombre_categoria, descripcion)
SELECT 10 + LEVEL - 1,
       'Categoria prueba ' || TO_CHAR(LEVEL),
       'Descripcion categoria de prueba ' || TO_CHAR(LEVEL)
FROM dual
CONNECT BY LEVEL <= 50;

-- 50 eventos adicionales
INSERT INTO evento (id_evento, nombre_evento, fecha, id_lugar)
SELECT 1000 + LEVEL - 1,
       'Evento de prueba ' || TO_CHAR(LEVEL),
       TO_DATE('01-01-2026','dd-mm-yyyy') + LEVEL,
       2000 + LEVEL - 1
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 boletos adicionales
INSERT INTO boleto (id_boleto, id_evento, id_categoria, precio)
SELECT 6000 + LEVEL - 1,
       1000 + LEVEL - 1,
       10 + LEVEL - 1,
       10000 + (LEVEL * 2500)
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 ventas adicionales
INSERT INTO venta (id_venta, fecha_venta, cobro_extra)
SELECT 2000 + LEVEL - 1,
       TO_DATE('01-02-2026','dd-mm-yyyy') + LEVEL,
       MOD(LEVEL, 5) * 1000
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 reservas adicionales
INSERT INTO reserva (id_reserva, id_cliente, id_boleto, cantidad, fecha_reserva)
SELECT 20000 + LEVEL - 1,
       1000 + LEVEL - 1,
       6000 + LEVEL - 1,
       1 + MOD(LEVEL, 10),
       TO_DATE('01-03-2026','dd-mm-yyyy') + LEVEL
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 funciones adicionales
INSERT INTO funcion (fecha, id_obra, hora, id_lugar)
SELECT TO_DATE('01-04-2026','dd-mm-yyyy') + LEVEL,
       1000 + LEVEL - 1,
       LPAD(TO_CHAR(10 + MOD(LEVEL, 10)), 2, '0') || ':00',
       2000 + LEVEL - 1
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 registros de elenco adicionales
INSERT INTO elenco (id_obra, id_artista)
SELECT 1000 + LEVEL - 1,
       1000 + LEVEL - 1
FROM dual
CONNECT BY LEVEL <= 50;
COMMIT;
-- 50 detalles de venta adicionales
INSERT INTO detalleventa (cantidad, precio, id_venta, id_boleto)
SELECT 1 + MOD(LEVEL, 5),
       10000 + (LEVEL * 2500),
       2000 + LEVEL - 1,
       6000 + LEVEL - 1
FROM dual
CONNECT BY LEVEL <= 50;

COMMIT;

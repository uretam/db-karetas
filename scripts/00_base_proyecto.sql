-- Base de trabajo Karetas: diez conciertos ficticios en ciudades chilenas.
-- Los nombres, artistas, recintos y clientes son sintéticos. Capacidades y ventas
-- están elegidas para demostrar cierres reales y tres situaciones de revisión.
-- Se instala una sola vez en KARETAS_APP; el SQL del profesor sigue intacto.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE TABLE lugar (
  id_lugar NUMBER PRIMARY KEY,
  nombre_lugar VARCHAR2(100) NOT NULL,
  ciudad VARCHAR2(60) NOT NULL,
  tipo_recinto VARCHAR2(40) NOT NULL,
  capacidad NUMBER NOT NULL CHECK (capacidad > 0)
);
CREATE TABLE categoria_boleto (
  id_categoria NUMBER PRIMARY KEY,
  nombre_categoria VARCHAR2(50) NOT NULL
);
CREATE TABLE cliente (
  id_cliente NUMBER PRIMARY KEY,
  nombre_cliente VARCHAR2(50) NOT NULL,
  apellido_cliente VARCHAR2(50) NOT NULL,
  email VARCHAR2(100) NOT NULL UNIQUE
);
CREATE TABLE evento (
  id_evento NUMBER PRIMARY KEY,
  nombre_evento VARCHAR2(100) NOT NULL,
  genero_musical VARCHAR2(50) NOT NULL,
  artista_principal VARCHAR2(100) NOT NULL,
  fecha DATE NOT NULL,
  id_lugar NUMBER NOT NULL REFERENCES lugar(id_lugar)
);
-- BOLETO define el tipo disponible; DETALLEVENTA guarda lo comprado.
CREATE TABLE boleto (
  id_boleto NUMBER PRIMARY KEY,
  id_evento NUMBER NOT NULL REFERENCES evento(id_evento),
  id_categoria NUMBER NOT NULL REFERENCES categoria_boleto(id_categoria),
  precio NUMBER NOT NULL CHECK (precio > 0),
  CONSTRAINT boleto_evento_categoria_un UNIQUE (id_evento,id_categoria)
);
CREATE TABLE venta (
  id_venta NUMBER PRIMARY KEY,
  fecha_venta DATE NOT NULL,
  id_cliente NUMBER NOT NULL REFERENCES cliente(id_cliente)
);
CREATE TABLE detalleventa (
  id_venta NUMBER NOT NULL REFERENCES venta(id_venta),
  id_boleto NUMBER NOT NULL REFERENCES boleto(id_boleto),
  cantidad NUMBER NOT NULL,
  precio NUMBER NOT NULL,
  CONSTRAINT detalleventa_pk PRIMARY KEY (id_venta,id_boleto)
);
-- Una reserva expresa intención de compra, pero no es una venta.
CREATE TABLE reserva (
  id_reserva NUMBER PRIMARY KEY,
  id_cliente NUMBER NOT NULL REFERENCES cliente(id_cliente),
  id_boleto NUMBER NOT NULL REFERENCES boleto(id_boleto),
  cantidad NUMBER NOT NULL CHECK (cantidad > 0),
  fecha_reserva DATE NOT NULL
);

-- Recintos ficticios con ciudad, tipo y aforo distinto.
INSERT INTO lugar VALUES (1,'Club Subsuelo','Santiago','Club',1200);
INSERT INTO lugar VALUES (2,'Anfiteatro Puerto','Valparaiso','Anfiteatro',2000);
INSERT INTO lugar VALUES (3,'Centro Escenico Biobio','Concepcion','Centro cultural',3000);
INSERT INTO lugar VALUES (4,'Parque Cordillera','Santiago','Parque de eventos',6000);
INSERT INTO lugar VALUES (5,'Teatro Mirador','Concepcion','Teatro',800);
INSERT INTO lugar VALUES (6,'Arena Litoral','Vina del Mar','Arena',2000);
INSERT INTO lugar VALUES (7,'Explanada Araucania','Temuco','Explanada',3000);
INSERT INTO lugar VALUES (8,'Parque Dunas','La Serena','Parque de eventos',3500);
INSERT INTO lugar VALUES (9,'Sala Puerto','Valparaiso','Sala',900);

INSERT INTO categoria_boleto VALUES (1,'VIP');
INSERT INTO categoria_boleto VALUES (2,'Platea');
INSERT INTO categoria_boleto VALUES (3,'General');

-- 3.000 clientes ficticios. CONNECT BY genera filas sin 3.000 INSERT manuales.
INSERT INTO cliente (id_cliente,nombre_cliente,apellido_cliente,email)
SELECT LEVEL,
       CASE MOD(LEVEL-1,20)
         WHEN 0 THEN 'Camila' WHEN 1 THEN 'Matias'
         WHEN 2 THEN 'Valentina' WHEN 3 THEN 'Diego'
         WHEN 4 THEN 'Sofia' WHEN 5 THEN 'Tomas'
         WHEN 6 THEN 'Catalina' WHEN 7 THEN 'Joaquin'
         WHEN 8 THEN 'Isidora' WHEN 9 THEN 'Benjamin'
         WHEN 10 THEN 'Fernanda' WHEN 11 THEN 'Martin'
         WHEN 12 THEN 'Antonia' WHEN 13 THEN 'Felipe'
         WHEN 14 THEN 'Daniela' WHEN 15 THEN 'Ignacio'
         WHEN 16 THEN 'Constanza' WHEN 17 THEN 'Vicente'
         WHEN 18 THEN 'Paula' ELSE 'Cristobal'
       END,
       CASE MOD(TRUNC((LEVEL-1)/20),20)
         WHEN 0 THEN 'Rojas' WHEN 1 THEN 'Gonzalez'
         WHEN 2 THEN 'Munoz' WHEN 3 THEN 'Diaz'
         WHEN 4 THEN 'Perez' WHEN 5 THEN 'Soto'
         WHEN 6 THEN 'Contreras' WHEN 7 THEN 'Silva'
         WHEN 8 THEN 'Martinez' WHEN 9 THEN 'Sepulveda'
         WHEN 10 THEN 'Morales' WHEN 11 THEN 'Rodriguez'
         WHEN 12 THEN 'Lopez' WHEN 13 THEN 'Fuentes'
         WHEN 14 THEN 'Hernandez' WHEN 15 THEN 'Torres'
         WHEN 16 THEN 'Araya' WHEN 17 THEN 'Flores'
         WHEN 18 THEN 'Espinoza' ELSE 'Valenzuela'
       END,
       'asistente' || LPAD(LEVEL,4,'0') || '@example.com'
  FROM dual CONNECT BY LEVEL <= 3000;

-- Fechas relativas: nueve ya terminaron y el evento 1000 es futuro.
INSERT INTO evento VALUES (100,'Neon Subterraneo','Techno','Colectivo Prisma',TRUNC(SYSDATE)-40+20/24,1);
INSERT INTO evento VALUES (200,'Costa Indie','Indie rock','Banda Marea',TRUNC(SYSDATE)-33+19/24,2);
INSERT INTO evento VALUES (300,'Voces del Biobio','Folk pop','Trio La Ribera',TRUNC(SYSDATE)-30+20/24,3);
INSERT INTO evento VALUES (400,'Pulso Electronico','Electronica','Lumen y Orbita',TRUNC(SYSDATE)-25+18/24,4);
INSERT INTO evento VALUES (500,'Jazz al Atardecer','Jazz','Cuarteto Umbral',TRUNC(SYSDATE)-20+19/24,5);
INSERT INTO evento VALUES (600,'Noche Urbana','Urbano','Sombra Norte',TRUNC(SYSDATE)-16+21/24,6);
INSERT INTO evento VALUES (700,'Cumbia del Sur','Cumbia','La Ruta Tropical',TRUNC(SYSDATE)-12+20/24,7);
INSERT INTO evento VALUES (800,'Circuito House','House','Duo Meridian',TRUNC(SYSDATE)-9+19/24,8);
INSERT INTO evento VALUES (900,'Vinilos y Sintetizadores','Synthpop','Nave Cero',TRUNC(SYSDATE)-4+21/24,9);
INSERT INTO evento VALUES (1000,'Aurora Electronica','Melodic techno','Aster Live',TRUNC(SYSDATE)+35+18/24,4);

-- Precios de lista diferentes por evento y categoría.
INSERT INTO boleto VALUES (101,100,3,22000);
INSERT INTO boleto VALUES (201,200,2,32000);
INSERT INTO boleto VALUES (202,200,3,18000);
INSERT INTO boleto VALUES (401,400,1,80000);
INSERT INTO boleto VALUES (402,400,2,45000);
INSERT INTO boleto VALUES (403,400,3,25000);
INSERT INTO boleto VALUES (501,500,1,38000);
INSERT INTO boleto VALUES (502,500,3,22000);
INSERT INTO boleto VALUES (601,600,1,55000);
INSERT INTO boleto VALUES (602,600,3,28000);
INSERT INTO boleto VALUES (701,700,3,27000);
INSERT INTO boleto VALUES (801,800,1,70000);
INSERT INTO boleto VALUES (802,800,3,35000);
INSERT INTO boleto VALUES (901,900,3,22000);
INSERT INTO boleto VALUES (1001,1000,1,90000);
INSERT INTO boleto VALUES (1002,1000,3,40000);

-- Cada grupo de cuatro ventas compra 1, 2, 3 y 4 entradas: diez entradas
-- por cuatro compras. Se mantienen fechas de venta anteriores al concierto.
-- Los rangos de ID de venta permiten revisar cada caso directamente.

-- Evento 200: 1.750 entradas; capacidad 2.000; indie rock.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 200000+LEVEL,TRUNC(SYSDATE)-75+MOD(LEVEL-1,30),
       1+MOD(LEVEL-1+200,3000)
  FROM dual CONNECT BY LEVEL <= 700;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-200000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=200280 THEN 201 ELSE 202 END
 WHERE v.id_venta BETWEEN 200001 AND 200700;

-- Evento 400: 5.200 entradas; capacidad 6.000; electrónica.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 400000+LEVEL,TRUNC(SYSDATE)-95+MOD(LEVEL-1,60),
       1+MOD(LEVEL-1+400,3000)
  FROM dual CONNECT BY LEVEL <= 2080;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-400000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=400200 THEN 401 WHEN v.id_venta<=400800 THEN 402 ELSE 403 END
 WHERE v.id_venta BETWEEN 400001 AND 402080;

-- Evento 500: 620 entradas; capacidad 800; jazz.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 500000+LEVEL,TRUNC(SYSDATE)-60+MOD(LEVEL-1,30),
       1+MOD(LEVEL-1+500,3000)
  FROM dual CONNECT BY LEVEL <= 248;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-500000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=500080 THEN 501 ELSE 502 END
 WHERE v.id_venta BETWEEN 500001 AND 500248;

-- Evento 600: 2.100 entradas; capacidad 2.000; debe observarse.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 600000+LEVEL,TRUNC(SYSDATE)-55+MOD(LEVEL-1,30),
       1+MOD(LEVEL-1+600,3000)
  FROM dual CONNECT BY LEVEL <= 840;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-600000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=600240 THEN 601 ELSE 602 END
 WHERE v.id_venta BETWEEN 600001 AND 600840;

-- Evento 700: 2.700 entradas; capacidad 3.000; cumbia.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 700000+LEVEL,TRUNC(SYSDATE)-52+MOD(LEVEL-1,30),
       1+MOD(LEVEL-1+700,3000)
  FROM dual CONNECT BY LEVEL <= 1080;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-700000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=701
 WHERE v.id_venta BETWEEN 700001 AND 701080;

-- Evento 800: 3.000 entradas; capacidad 3.500; house.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 800000+LEVEL,TRUNC(SYSDATE)-45+MOD(LEVEL-1,30),
       1+MOD(LEVEL-1+800,3000)
  FROM dual CONNECT BY LEVEL <= 1200;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-800000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=800240 THEN 801 ELSE 802 END
 WHERE v.id_venta BETWEEN 800001 AND 801200;

-- Evento 900: 750 entradas; capacidad 900; synthpop.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 900000+LEVEL,TRUNC(SYSDATE)-30+MOD(LEVEL-1,20),
       1+MOD(LEVEL-1+900,3000)
  FROM dual CONNECT BY LEVEL <= 300;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-900000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=901
 WHERE v.id_venta BETWEEN 900001 AND 900300;

-- Evento 1000: 500 preventas; fecha futura, no se cierra.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 1000000+LEVEL,TRUNC(SYSDATE)-10+MOD(LEVEL-1,20),
       1+MOD(LEVEL-1+1000,3000)
  FROM dual CONNECT BY LEVEL <= 200;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-1000000-1,4),b.precio
  FROM venta v JOIN boleto b ON b.id_boleto=CASE WHEN v.id_venta<=1000040 THEN 1001 ELSE 1002 END
 WHERE v.id_venta BETWEEN 1000001 AND 1000200;

-- Neon Subterraneo tiene boletos y reservas, pero su lote de ventas falta cargar.
-- Voces del Biobio no tiene boletos configurados: ambos deben observarse.
INSERT INTO reserva (id_reserva,id_cliente,id_boleto,cantidad,fecha_reserva)
SELECT LEVEL,LEVEL,
       CASE WHEN LEVEL<=30 THEN 101 ELSE 1002 END,
       1+MOD(LEVEL,2),
       CASE WHEN LEVEL<=30 THEN TRUNC(SYSDATE)-55
            ELSE TRUNC(SYSDATE)-5 END
  FROM dual CONNECT BY LEVEL <= 70;
COMMIT;

-- Base de trabajo Karetas. Ocho tablas vinculadas al cierre comercial.
-- Datos ficticios, pero con compras variadas y casos de control explicables.
-- Se instala una sola vez en el esquema KARETAS_APP; no reemplaza el SQL del profesor.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
SET SQLBLANKLINES ON
SET DEFINE OFF

CREATE TABLE lugar (
  id_lugar NUMBER PRIMARY KEY,
  nombre_lugar VARCHAR2(100) NOT NULL,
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
  fecha DATE NOT NULL,
  id_lugar NUMBER NOT NULL REFERENCES lugar(id_lugar)
);

-- BOLETO representa el tipo de entrada disponible para un evento.
-- La cantidad comprada se registra en DETALLEVENTA.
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

-- Una reserva registra una intencion. No forma parte de la suma de ventas.
CREATE TABLE reserva (
  id_reserva NUMBER PRIMARY KEY,
  id_cliente NUMBER NOT NULL REFERENCES cliente(id_cliente),
  id_boleto NUMBER NOT NULL REFERENCES boleto(id_boleto),
  cantidad NUMBER NOT NULL CHECK (cantidad > 0),
  fecha_reserva DATE NOT NULL
);

INSERT INTO lugar VALUES (1,'Teatro Alameda',1500);
INSERT INTO lugar VALUES (2,'Sala Aurora',300);
INSERT INTO lugar VALUES (3,'Patio Centro',80);

INSERT INTO categoria_boleto VALUES (1,'VIP');
INSERT INTO categoria_boleto VALUES (2,'Platea A');
INSERT INTO categoria_boleto VALUES (3,'Platea B');
INSERT INTO categoria_boleto VALUES (4,'General');

-- 400 clientes ficticios: combinaciones de nombres y apellidos de ejemplo.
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
       CASE TRUNC((LEVEL-1)/20)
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
       'cliente' || LPAD(LEVEL,3,'0') || '@example.com'
  FROM dual CONNECT BY LEVEL <= 400;

-- Fechas relativas para que el caso siga siendo comprobable en el semestre.
INSERT INTO evento VALUES (100,'Obra La estacion',TRUNC(SYSDATE)-20,2);
INSERT INTO evento VALUES (200,'Noche de jazz',TRUNC(SYSDATE)-15,2);
INSERT INTO evento VALUES (300,'Encuentro cultural',TRUNC(SYSDATE)-12,2);
INSERT INTO evento VALUES (400,'Festival Karetas',TRUNC(SYSDATE)-7,1);
INSERT INTO evento VALUES (600,'Concierto intimo',TRUNC(SYSDATE)-5,3);
INSERT INTO evento VALUES (700,'Temporada proxima',TRUNC(SYSDATE)+30,2);

INSERT INTO boleto VALUES (101,100,4,15000);
INSERT INTO boleto VALUES (201,200,4,12000);
INSERT INTO boleto VALUES (401,400,1,40000);
INSERT INTO boleto VALUES (402,400,2,25000);
INSERT INTO boleto VALUES (403,400,3,15000);
INSERT INTO boleto VALUES (601,600,4,12000);
INSERT INTO boleto VALUES (701,700,4,15000);

-- Festival: 400 personas compran de 1 a 4 entradas, 1000 en total.
-- Las ventas ocurren entre 8 y 37 dias antes del festival.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 400000+LEVEL,TRUNC(SYSDATE)-37+MOD(LEVEL-1,30),LEVEL
  FROM dual CONNECT BY LEVEL <= 400;

-- 80 ventas VIP, 160 Platea A y 160 Platea B.
-- Cada grupo tiene un numero de ventas multiplo de cuatro:
-- cantidades 1,2,3,4 => 200 VIP, 400 Platea A, 400 Platea B.
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT v.id_venta,b.id_boleto,1+MOD(v.id_venta-400001,4),b.precio
  FROM venta v
  JOIN boleto b ON b.id_boleto = CASE
                                  WHEN v.id_venta <= 400080 THEN 401
                                  WHEN v.id_venta <= 400240 THEN 402
                                  ELSE 403
                                END
 WHERE v.id_venta BETWEEN 400001 AND 400400;

-- La noche de jazz vende 100 entradas en 40 operaciones; caben en su sala.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 200000+LEVEL,TRUNC(SYSDATE)-35+MOD(LEVEL-1,15),LEVEL
  FROM dual CONNECT BY LEVEL <= 40;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT id_venta,201,1+MOD(id_venta-200001,4),12000
  FROM venta WHERE id_venta BETWEEN 200001 AND 200040;

-- El concierto intimo vende 100 entradas, pero el patio admite solo 80.
-- El procedimiento debe señalar ese cierre para revision.
INSERT INTO venta (id_venta,fecha_venta,id_cliente)
SELECT 600000+LEVEL,TRUNC(SYSDATE)-25+MOD(LEVEL-1,15),LEVEL+40
  FROM dual CONNECT BY LEVEL <= 40;
INSERT INTO detalleventa (id_venta,id_boleto,cantidad,precio)
SELECT id_venta,601,1+MOD(id_venta-600001,4),12000
  FROM venta WHERE id_venta BETWEEN 600001 AND 600040;

-- Existen reservas para la obra y la temporada futura, pero aun no ventas.
INSERT INTO reserva (id_reserva,id_cliente,id_boleto,cantidad,fecha_reserva)
SELECT LEVEL,LEVEL,
       CASE WHEN LEVEL <= 10 THEN 101 ELSE 701 END,
       1+MOD(LEVEL,2),
       CASE WHEN LEVEL <= 10 THEN TRUNC(SYSDATE)-30
            ELSE TRUNC(SYSDATE)-3 END
  FROM dual CONNECT BY LEVEL <= 20;

COMMIT;

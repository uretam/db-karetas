# EVA3 — Sincronizacion real Oracle a MongoDB

La evaluacion ahora incluye un requisito adicional comunicado por el docente: **sincronizacion entre Oracle y MongoDB**. Para Karetas se implementa una sincronizacion **unidireccional Oracle → MongoDB**. Oracle es la fuente de datos, MongoDB almacena documentos transformados y permite ejecutar CRUD.

## 1. Requisitos y origen

- Oracle con la base de trabajo Karetas utilizada en EVA2: tablas LUGAR, CATEGORIA_BOLETO, EVENTO, BOLETO, CLIENTE, VENTA, DETALLEVENTA y RESERVA.
- MongoDB Server accesible (local o Atlas) y mongosh.
- Python 3.9+, con paquetes de mongo/requirements.txt.
- Usuario Oracle con permiso SELECT sobre las ocho tablas. **Nunca conectar el sincronizador como SYSDBA.**

**Atencion al Docker de EVA2:** scripts/run_local.sh crea KARETAS_APP con NO AUTHENTICATION y **no publica por defecto el puerto 1521** en el host. Eso impide conectar directamente desde Python con KARETAS_APP y localhost:1521 a menos que ya se haya configurado acceso. Debe usarse una instancia accesible y una cuenta lectora con contrasena.

Si se administra Oracle en la PDB correcta y se dispone de permiso para crear cuentas, estas sentencias crean un usuario con **solo lectura**. Sustituye la clave de ejemplo y no la publiques:

~~~sql
CREATE USER KARETAS_SYNC IDENTIFIED BY "REEMPLAZAR_CON_CLAVE_SEGURA";
GRANT CREATE SESSION TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.LUGAR TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.CATEGORIA_BOLETO TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.EVENTO TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.BOLETO TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.CLIENTE TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.VENTA TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.DETALLEVENTA TO KARETAS_SYNC;
GRANT SELECT ON KARETAS_APP.RESERVA TO KARETAS_SYNC;
~~~

Si el usuario ya existe, no lo crees otra vez. Si el esquema Oracle se llama distinto a KARETAS_APP, adapta el nombre en los GRANT y en la configuracion.

## 2. Sincronizar (PowerShell, desde la raiz del repositorio)

~~~powershell
python -m pip install -r mongo/requirements.txt
$env:ORACLE_USER = "KARETAS_SYNC"
$env:ORACLE_SCHEMA = "KARETAS_APP"
$env:ORACLE_DSN = "localhost:1521/FREEPDB1"
$env:MONGODB_URI = "mongodb://127.0.0.1:27017"
python mongo/sincronizar_oracle.py --simular
python mongo/sincronizar_oracle.py
~~~

El programa pedira la contrasena Oracle sin mostrarla. Adapta el DSN al servicio realmente instalado (puede no ser FREEPDB1), y la URI de MongoDB a la instancia elegida. **Nunca guardes contrasenas, tokens ni URI con claves en el repositorio.**

La base de destino es karetas_eva3 y se crean o actualizan cuatro colecciones: eventos, clientes, ventas, reservas. La coleccion cierres se calcula despues, desde los documentos ya sincronizados.

**Carga de ejemplo vs. sincronizacion:** mongo/01_carga.js fabrica los datos en MongoDB, no los obtiene de Oracle. Usa ese archivo unicamente para pruebas independientes. Para demostrar la sincronizacion se debe ejecutar el script Python. Si ya poblaste karetas_eva3 con 01_carga.js, el sincronizador se detendra para proteger la informacion; usa una base limpia o la opcion --adoptar-demo solo cuando aceptes sustituir los documentos de practica que coinciden por ID.

## 3. Verificar el resultado

~~~powershell
mongosh "mongodb://127.0.0.1:27017" --file mongo/05_diagnostico.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/02_demo_crud.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/03_procesar_cierres.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/04_verificar.js
~~~

**Nota:** 04_verificar.js contiene cifras esperadas para el conjunto sintetico EVA2 (10 eventos, 6648 ventas, etc.). Si la fuente Oracle es diferente, no hay que forzar esos numeros; 05_diagnostico.js y comparaciones entre ambos sistemas son las evidencias apropiadas.

## 4. Demostracion de actualizacion real

1. Ejecutar la sincronizacion inicial y consultar en Oracle el nombre original del cliente con ID 1.
2. Consultar en MongoDB el mismo cliente mediante findOne.
3. En **Oracle de practica**, modificar temporalmente el nombre de ese cliente con un usuario autorizado y ejecutar COMMIT.
4. Volver a ejecutar el sincronizador: debe informar un documento de cliente actualizado.
5. Consultar de nuevo en MongoDB: el campo nombre debe reflejar el valor de Oracle.
6. **Restaurar el nombre original en Oracle**, hacer COMMIT, sincronizar nuevamente y confirmar que el documento MongoDB vuelve al valor inicial.

Este proceso es una prueba real de **Update de Oracle a MongoDB**, no solo una copia de datos generados con JavaScript. Guardar capturas de las consultas antes/despues y del mensaje del sincronizador. No modificar ventas ni cierres para esta demostracion.

## 5. Funcionamiento y seguridad

- Al ejecutar el sincronizador otra vez, identifica nuevos, modificados y sin cambios mediante el _id de Oracle y una huella de los datos. Utiliza ReplaceOne con upsert para crear o actualizar, evitando duplicados.
- No modifica Oracle. Solo consulta el origen en una transaccion de lectura consistente.
- No borra registros de MongoDB por defecto. La opcion --borrar-ausentes elimina **solo registros previamente marcados como procedentes de Oracle** que desaparecieron del origen. Usarla unicamente con una copia completa en entorno de prueba y despues de verificar la fuente.
- Con --watch --intervalo 30 repite cada treinta segundos (detener con Ctrl+C). Es consulta periodica, **no replicacion instantanea ni bidireccional**.
- El marcador origen: ORACLE_EVA2 permite distinguir registros importados de documentos creados directamente en MongoDB.
- Los cambios en eventos/ventas requieren recalcular los cierres con 03_procesar_cierres.js; los cierres no se actualizan automaticamente por el sincronizador.
- Las claves y los servicios deben permanecer fuera del codigo fuente; las conexiones de Atlas deben estar protegidas.

## 6. Pruebas del algoritmo sin acceder a los servicios

~~~powershell
python -m unittest discover -s mongo -p "test_*.py" -v
~~~

Se prueban conversiones de datos, referencias, una venta con varios detalles, idempotencia, actualizacion de documentos, entradas invalidas y proteccion de documentos ajenos.

**Estado:** la implementacion del sincronizador esta escrita, pero aun no se ha probado contra la instalacion Oracle ni el servidor MongoDB del equipo. Las salidas de prueba simuladas no son evidencias de una conexion real.

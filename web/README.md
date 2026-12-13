# Aplicación administrativa Karetas

Oracle contiene el catálogo, las ventas y los cierres comerciales. La web llama a los procedimientos almacenados SP_CERRAR_EVENTO y SP_CERRAR_PENDIENTES; nunca calcula el estado comercial en Python. MongoDB Atlas guarda solo el ID del evento y los datos de seguimiento: responsable, estado administrativo y observaciones. La pantalla consulta nuevamente Oracle para mostrar el estado y motivo comerciales vigentes.

## Preparación

1. Usa Python 3.11 a 3.13. En PowerShell, desde la raíz del repositorio: py -3.12 -m venv .venv; .\.venv\Scripts\Activate.ps1; pip install -r web\requirements.txt. Ajusta 3.12 a tu versión instalada. En este entorno Python 3.15 intentó compilar oracledb y faltaron las herramientas C++; se recomienda una versión con wheel disponible.
2. Prepara Oracle con scripts/00_base_proyecto.sql solo si el esquema está vacío. Este archivo crea y carga tablas; no lo ejecutes sobre datos existentes. En un esquema que ya tenga la base, ejecuta en SQL Developer con F5 scripts/01_schema.sql, 02_package.sql, 03_triggers.sql y 04_wrappers.sql, en ese orden. Los archivos 01–04 crean o reemplazan objetos del proyecto sin borrar los cierres. Comprueba los errores de compilación mostrados por SQL Developer.
3. En MongoDB Atlas, crea un usuario con acceso de lectura y escritura a la base que usarás, habilita el acceso de red desde tu computador y copia la URI de conexión. La aplicación crea la colección incidencias_cierre al registrar la primera ficha. Los scripts de carga EVA3 son trabajos anteriores independientes.
4. Configura las variables de web/.env.example en tu sesión de PowerShell. Ejemplo: ORACLE_USER, ORACLE_PASSWORD, ORACLE_DSN, MONGO_URI, MONGO_DB y FLASK_SECRET_KEY. El archivo .env.example es solo una referencia; Flask no lo lee automáticamente.
5. Ejecuta python web\app.py y abre http://127.0.0.1:5000.

Antes de abrir el panel puedes ejecutar python web\diagnostico.py. Es una comprobación de solo lectura: consulta la conectividad, cuenta los eventos y cierres, revisa los objetos PL/SQL y hace ping a Atlas. Si informa un objeto INVALID, recompila los scripts 02–04 y revisa la salida de SQL Developer. La prueba no sustituye el recorrido completo de la interfaz.

Las credenciales nunca deben ir en Git. Si una conexión falla, la pantalla muestra el error. Mantén Oracle y Atlas accesibles mientras uses el panel.

## Demostración reproducible

1. Abre Eventos y verifica nombre, fecha, recinto, capacidad, entradas e ingresos registrados.
2. Abre Cierres comerciales. Ejecuta el evento 600 de forma individual y luego Ejecutar pendientes. Consulta los estados, motivos y el desglose. El evento 600 debe quedar OBSERVADO por aforo en la carga de ejemplo; el 1000 futuro debe ser rechazado por ORA-20011 si se intenta cerrar individualmente.
3. Abre Seguimiento y crea la ficha desde el evento observado del selector. Comprueba que aparece el motivo actual obtenido de Oracle. Asígnale un responsable, cambia el estado administrativo, añade una observación y recarga la página.
4. Para demostrar la separación entre bases, consulta en Oracle: SELECT id_evento, estado, total_vendido, monto_ventas, motivo FROM cierre_evento WHERE id_evento=600; Hazlo antes y después de los cambios administrativos. Los valores comerciales deben ser idénticos. La aplicación no escribe en Oracle durante estas operaciones.
5. Elimina solo la ficha que acabas de crear para la prueba. El cierre Oracle debe seguir existiendo.
6. Ejecuta scripts/05_demo.sql con F5 en SQL Developer para verificar los triggers de fila y sentencia y las excepciones. Revisa su salida y los cambios: ese script ejecuta cierres y hace COMMIT; sus pruebas de modificación de ventas terminan con ROLLBACK. Úsalo en la base de práctica del proyecto.

## Indicadores del código

| Indicador | Ubicación |
|---|---|
| RECORD y VARRAY con conciliación del desglose | scripts/02_package.sql, sp_cerrar_evento |
| Cursores explícitos con y sin parámetro; loops anidados | scripts/02_package.sql, c_categorias, c_pendientes |
| Excepción Oracle y de usuario | NO_DATA_FOUND, ORA-20010/11/21 en package; ORA-20020 en trigger |
| Procedimientos y funciones con y sin parámetros | scripts/04_wrappers.sql y especificación del package |
| Package público y lógica privada | scripts/02_package.sql |
| Triggers por fila y sentencia | scripts/03_triggers.sql |

## Alcance de la verificación

La revisión de código y las pruebas locales sin credenciales no demuestran que los objetos compilen en tu instancia Oracle ni que Atlas sea accesible. La comprobación real requiere ejecutar los pasos anteriores en tu computador y registrar las salidas observadas.

# Karetas — evaluación final transversal BDY1103

Integrantes: Maximiliano Ureta y Francisco Ramirez (004D).

Karetas es una aplicación administrativa para una productora de conciertos. Permite consultar eventos, ejecutar cierres comerciales y seguir incidencias. Usa la base de datos creada para este proyecto en [scripts/00_base_proyecto.sql](scripts/00_base_proyecto.sql): ocho tablas operativas y diez conciertos de ejemplo.

## Arquitectura

- **Oracle y PL/SQL:** datos de eventos y ventas; cálculo y almacenamiento oficial de los cierres. El package, sus funciones y procedimientos, los wrappers y los triggers están en [scripts](scripts).
- **Flask:** interfaz de eventos, cierres y seguimiento. Consulta Oracle y llama a sus procedimientos; no recalcula los cierres en Python.
- **MongoDB Atlas:** fichas administrativas asociadas por ID a cierres observados existentes en Oracle. Guarda responsable, estado de revisión y observaciones; no guarda resultados comerciales.

El estado comercial de Oracle (CERRADO u OBSERVADO) es independiente del estado administrativo de MongoDB (PENDIENTE, EN_REVISION o RESUELTA).

## Instalación y uso

Sigue [web/README.md](web/README.md) para instalar dependencias, configurar las conexiones mediante variables de entorno, iniciar Flask y ejecutar la demostración. Las credenciales no se guardan en el repositorio.

En un esquema Oracle vacío, ejecuta los archivos SQL en orden: 00_base_proyecto.sql (una sola vez) y luego 01_schema.sql a 04_wrappers.sql. Si la base del proyecto ya está instalada, comienza en 01_schema.sql. El archivo 05_demo.sql comprueba cierres, triggers y excepciones; 06_demo_presentacion.sql realiza una demostración que termina con ROLLBACK.

## Comprobaciones

Las pruebas de sintaxis Python y de rutas web con dobles de bases de datos se ejecutaron localmente. La compilación de PL/SQL, la conexión a Oracle y Atlas y el recorrido completo de la interfaz deben comprobarse en el equipo donde estén configuradas ambas bases. python web/diagnostico.py realiza un chequeo de conexión y objetos sin modificar datos.

Los datos iniciales son ficticios. El caso de control del evento 600 tiene 2.100 entradas vendidas y un aforo de 2.000, por lo que el cierre debería quedar OBSERVADO. El evento 1000 tiene fecha futura y no debe cerrarse.

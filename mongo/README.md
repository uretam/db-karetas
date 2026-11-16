# Karetas — Evaluacion Parcial 3 (MongoDB)

Esta carpeta implementa el mismo **caso semestral Karetas** de EVA2 mediante un **modelo documental NoSQL**. Ahora dispone tanto de **sincronizacion real Oracle → MongoDB**, como de una carga sintetica independiente para las pruebas. El trabajo anterior en Oracle permanece en `scripts/`; el SQL original del profesor permanece en `material_profesor/`.

Los datos del nuevo modelo son **sinteticos y reproducibles**, construidos de acuerdo con las reglas y valores de `scripts/00_base_proyecto.sql`. **El script de carga de ejemplo no exporta datos desde Oracle; el sincronizador Python si consulta una instancia Oracle accesible**, ni se afirma que el nuevo sistema compruebe pagos bancarios.

## Requisitos

- Un servidor **MongoDB** en funcionamiento, accesible desde la computadora.
- **MongoDB Shell (mongosh)** instalado y disponible en la terminal.
- Una base de datos **nueva y vacia** llamada `karetas_eva3` (los scripts la seleccionan).

Se puede utilizar el terminal de VS Code o PowerShell. **La ruta sintetica no requiere Oracle, pero la sincronizacion real si.** Consulta [la guia de sincronizacion](../docs/EVA3_sincronizacion.md) para instalar dependencias, configurar acceso de solo lectura a Oracle y demostrar un cambio.

## Ruta de prueba sintetica (sin Oracle)

**No ejecutar la carga sintetica antes de la sincronizacion real sobre la misma base**, salvo que expresamente se vaya a adoptar/reemplazar con la opcion --adoptar-demo. Para la sincronizacion real, utilizar [docs/EVA3_sincronizacion.md](../docs/EVA3_sincronizacion.md).

## Ejecutar desde la raiz del repositorio

En una terminal, ubicada en la carpeta `db-karetas`:

```powershell
mongosh "mongodb://127.0.0.1:27017" --file mongo/01_carga.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/02_demo_crud.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/03_procesar_cierres.js
mongosh "mongodb://127.0.0.1:27017" --file mongo/04_verificar.js
```

**Orden obligatorio:** 01 (carga) → 02 (CRUD) → 03 (cierres) → 04 (verificacion). La carga 01 se ejecuta **una sola vez**; si detecta alguna de sus colecciones, se detiene para no borrar ni sobrescribir datos existentes. La demostracion 02 crea, actualiza y elimina una venta **temporal**; incorpora limpieza defensiva y no deja una venta nueva si termina correctamente. El cierre 03 puede volver a ejecutarse sin duplicar documentos porque usa `replaceOne` con `upsert`.

Los cuatro scripts trabajan solo sobre `karetas_eva3`. No utilizan `dropDatabase`, no tocan los archivos de EVA2 y no dependen del esquema del profesor.

## Modelo documental

| Coleccion | Identidad `_id` | Campos principales | Decision |
| --- | --- | --- | --- |
| `eventos` | Id numerico de evento | nombre, generoMusical, artistaPrincipal, fechaEvento, recinto, categorias[] | Recinto y categorias **embebidos** para consultar cada evento completo |
| `clientes` | Id numerico de cliente | nombre, apellido, email | Coleccion independiente, con indice unico en email |
| `ventas` | Id numerico de venta | eventoId, clienteId, fechaVenta, detalles[], total | **Referencias** a evento y cliente; detalles comprados **embebidos** |
| `reservas` | Id numerico de reserva | eventoId, clienteId, idBoleto, cantidad, fechaReserva | Separadas de las ventas: reservar no equivale a vender |
| `cierres` | Id numerico de evento | estado, totales, capacidad, motivo, desgloseCategorias[] | Resumen derivado del proceso comercial, uno por evento terminado |

```mermaid
flowchart LR
  E["eventos (recinto y categorias embebidas)"]
  C["clientes"]
  V["ventas (detalles embebidos)"]
  R["reservas"]
  L["cierres"]
  V -->|"eventoId"| E
  V -->|"clienteId"| C
  R -->|"eventoId"| E
  R -->|"clienteId"| C
  L -->|"mismo _id de evento"| E
```

**Motivo de la eleccion:** el modelo documental reduce la necesidad de reunir varias tablas para leer la ficha de un concierto o una venta; sin embargo, un cliente tiene muchas ventas y un evento puede acumular miles de compras. Por eso esas entidades no se embeben todas en un solo documento. MongoDB no impone automaticamente claves foraneas entre estas colecciones: la aplicacion debe validar las referencias y reglas del negocio al registrar movimientos.

El precio de cada detalle de compra es una **copia del precio efectivamente registrado** al realizarla. Un cambio posterior del precio de lista del evento no debe alterar retroactivamente las ventas anteriores.

## Resultados esperados

La carga crea 10 conciertos, 3.000 clientes, 6.648 compras y 70 reservas. Una vez ejecutado el proceso de cierre, 9 eventos finalizados tienen resultado: 6 `CERRADO`, 3 `OBSERVADO`. El evento 1000 es futuro y conserva 200 preventas (500 entradas) sin cerrarse.

Para el evento 400 — **Pulso Electronico**:

| Categoria | Entradas | Monto |
| --- | ---: | ---: |
| VIP | 500 | $40.000.000 |
| Platea | 1.500 | $67.500.000 |
| General | 3.200 | $80.000.000 |
| **Total** | **5.200** | **$187.500.000** |

Los casos observados son: evento 100 (reservas pero ninguna venta), evento 300 (sin categorias de boletos) y evento 600 (2.100 entradas para 2.000 lugares). Las reservas no se suman como ventas.

La comprobacion `04_verificar.js` imprime **21 controles** y falla con un mensaje de error si cualquier condicion no se cumple.

## Dudas frecuentes y limites

- **¿Por que MongoDB?** Para aplicar documentos embebidos, referencias y CRUD en el mismo contexto de negocio utilizado con Oracle.
- **¿Por que no migrar las tablas literalmente?** NoSQL se modela segun la manera de consultar y modificar la informacion; copiar una tabla por coleccion no aprovecha el modelo documental.
- **¿Que diferencia hay con EVA2?** En EVA2 el cierre se implementa con SQL y PL/SQL (package, cursores, triggers). Aqui los datos se consultan mediante consultas y agregaciones MongoDB; el procesamiento se realiza en mongosh.
- **¿Hay control automatico de integridad referencial?** No como claves foraneas Oracle. La carga revisa IDs y reglas de origen, y las pruebas usan registros controlados. Una aplicacion de produccion requeriria validacion adicional.
- **¿El modelo esta listo para produccion?** No. Es una implementacion academica con datos ficticios. Faltan autenticacion, autorizacion, validadores de documentos, manejo de concurrencia y tratamiento exhaustivo de errores.

## Evidencias e informe

En `docs/EVA3_guia_entrega.md` se indica como preparar capturas reales desde mongosh, relacionar cada evidencia con los indicadores IE3.1.1–IE3.3.2 y organizar la presentacion de los dos integrantes.

**Estado de validacion:** se comprobo la sintaxis JavaScript y su logica contra una simulacion local; los 21 controles resultaron correctos. El sincronizador Python y sus pruebas unitarias se agregaron como siguiente etapa. **Falta ejecutar la integracion con Oracle y MongoDB reales** y capturar evidencia.

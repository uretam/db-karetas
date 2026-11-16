# Evaluacion Parcial 3 — guia de informe, evidencias y presentacion

**Asignatura:** BDY1103 Taller de Base de Datos  
**Proyecto:** Karetas — cierre comercial de conciertos  
**Base para EVA3:** carpeta mongo/ en la rama eva3-mongodb  
**Fuente:** Evaluacion Parcial N° 3, documento del estudiante, paginas 2 a 8.

## 1. Que pide exactamente la evaluacion

Se realizan **dos situaciones evaluativas**: informe (40%) y presentacion (60%) de la EVA3; el conjunto de esta evaluacion representa 30% de la asignatura. Se trabaja en equipo (maximo 3 integrantes), pero se evalua individualmente.

### Criterios de la rubrica (100% dentro de EVA3)

| Indicador | Ponderacion | Evidencia preparada |
| --- | ---: | --- |
| IE3.1.1 — Reconoce diferencias SQL/NoSQL y su aplicabilidad | 10% | Seccion comparativa del informe, usando Oracle Karetas como referencia |
| IE3.2.1 — Elabora modelo NoSQL manipulado con CRUD | 15% | Diagrama, estructura de cinco colecciones y script 01 |
| IE3.3.1 — Manipula NoSQL mediante Create, Read, Update y Delete | 15% | Script 02 y resultados verificables |
| IE3.1.2 — Describe diferencias SQL/NoSQL en presentacion | 20% | Diapositiva de comparacion y explicacion oral |
| IE3.2.2 — Justifica modelo NoSQL en presentacion | 20% | Diagrama y defensa de embebidos/referencias |
| IE3.3.2 — Explica operaciones CRUD en el contexto del proyecto | 20% | Demostracion ejecutable y explicacion de su salida |

**Requisito oral adicional informado:** el profesor exige sincronizar datos entre Oracle y MongoDB. La rubrica PDF no especifica el mecanismo; implementaremos Oracle → MongoDB con consultas, transformacion y actualizacion por ID. Consultar [guia de sincronizacion](EVA3_sincronizacion.md).

**La pauta exige que ambos estudiantes comprendan la solucion.** No basta con mostrar un video o capturas: deben poder explicar las consultas y resultados.

## 2. Estructura del informe exigida en pagina 3

1. **Introduccion:** contexto de negocio; problema de cierre de conciertos; objetivo; alcance; tecnologias (Oracle como antecedente, MongoDB y mongosh en EVA3).
2. **Diferencias entre bases relacionales y no relacionales:** definiciones, ventajas, desventajas, situaciones de aplicacion y ejemplos de industria. Comparacion concreta entre Karetas Oracle y Karetas MongoDB.
3. **Elaboracion del modelo NoSQL:** tipos de NoSQL (documentos, clave-valor, columnas y grafos); por que se eligio un modelo documental; diagrama de cinco colecciones, campos, arreglos embebidos y referencias.
4. **Manipulacion CRUD y sincronizacion:** insertar, consultar, modificar y eliminar una venta temporal; explicar cada comando con sus resultados REALES. Agregar una subseccion que demuestre Oracle → MongoDB (consulta de origen, transformacion, upsert y actualizacion comprobada del mismo cliente). Documentar limitaciones y dificultades.
5. **Conclusion:** resultados obtenidos, aporte al negocio, ventajas y mejoras futuras (validadores, controles referenciales, concurrencia y seguridad).
6. **Anexos:** codigo completo de los scripts, diagrama, y capturas de resultados.

**No inventar resultados de ejecucion.** Hasta hacer la prueba en MongoDB real, los mensajes esperados no constituyen evidencias observadas.

## 3. Evidencias para capturar despues de ejecutar MongoDB

Guardar capturas legibles en una carpeta local, por ejemplo 'evidencias_eva3', manteniendo visible el comando ejecutado y su salida.

| Evidencia | Comando o momento | Que debe verse |
| --- | --- | --- |
| 01 | Ejecutar 01_carga.js | Totales: 10 eventos, 3000 clientes, 6648 ventas, 70 reservas |
| 02 | Ejecutar 02_demo_crud.js | READ con filtros, CREATE de venta temporal |
| 03 | Continuacion de 02_demo_crud.js | UPDATE de cantidad y total; DELETE y ausencia del documento |
| 04 | Ejecutar 03_procesar_cierres.js | Resultado comercial: 6 CERRADO, 3 OBSERVADO |
| 05 | Ejecutar 04_verificar.js | Los 21 controles terminan en 'VERIFICACION FINAL' |
| 06 | Consultar cierre del evento 400 | 5200 entradas y $187500000, mas desglose de categorias |
| 07 | Consultar eventos 100, 300 y 600 | Tres motivos distintos de OBSERVADO |
| 08 | Ejecutar sincronizador real | Salida Python con documentos nuevos, actualizados y sin cambios |
| 09 | Consulta de cliente 1 en Oracle y MongoDB antes/despues de un cambio | Mismo dato reflejado en ambos sistemas y restauracion final |

**Consultas de apoyo**, una vez cargada y procesada la base:

~~~javascript
use karetas_eva3
db.eventos.find({}, { nombre: 1, generoMusical: 1 }).sort({ _id: 1 })
db.cierres.find({}, { estado: 1, motivo: 1, totalVendido: 1 }).sort({ _id: 1 })
db.cierres.findOne({ _id: 400 })
db.ventas.find({ eventoId: 400 }, { eventoId: 1, detalles: 1, total: 1 }).limit(3)
~~~

Ninguna de estas consultas elimina o modifica documentos.

## 4. Presentacion recomendada — 7 diapositivas

1. **Portada:** proyecto Karetas, asignatura e integrantes.
2. **Contexto y problema:** conciertos, ventas, aforo, reservas y cierres comerciales.
3. **Oracle vs. MongoDB:** comparacion razonada; no afirmar que NoSQL siempre es mejor.
4. **Modelo documental:** cinco colecciones y diagrama con referencias y embebidos.
5. **Implementacion y sincronizacion:** lectura desde Oracle, transformacion y documentos en MongoDB; demostrar que actualizar Oracle cambia MongoDB.
6. **CRUD y cierre:** demostracion en mongosh con CREATE/READ/UPDATE/DELETE y resultado de Pulso Electronico.
7. **Conclusiones:** beneficios, limitaciones y mejoras futuras.

**Division sugerida para dos integrantes:** una persona presenta contexto, comparacion y modelo; la otra explica implementacion, CRUD y resultados. En el ensayo, intercambiar preguntas: ambos deben saber justificar embebidos/referencias, operadores ($gte, $set) y los tres estados observados.

## 5. Respuestas breves para preguntas del docente

**¿Por que elegimos MongoDB si Oracle ya funcionaba?**  
Porque la unidad solicita implementar NoSQL y porque un concierto o una venta pueden consultarse como documentos con datos relacionados embebidos. Oracle sigue siendo adecuado cuando las relaciones y restricciones declarativas son prioritarias.

**¿Por que ventas no esta embebida en eventos?**  
Porque un evento puede registrar miles de compras y aumentar sin limite practico. Es preferible referenciar al evento desde cada venta y guardar dentro de ella solo sus propios detalles.

**¿Que diferencias existen entre una reserva y una venta?**  
Una reserva es una intencion de compra. El cierre comercial suma las cantidades y los precios registrados en ventas, no las reservas.

**¿Como se evita borrar informacion de la evaluacion anterior?**  
Los scripts trabajan exclusivamente en la base karetas_eva3. El ejemplo CRUD utiliza una compra temporal creada y borrada durante la demostracion.

**¿Que limita este modelo?**  
No impone claves foraneas como Oracle y aun no incluye todas las validaciones, seguridad o manejo de transacciones necesarios para produccion. La coherencia entre referencias y reglas de negocio debe verificarse.

## 6. Criterio de termino

Antes de considerar EVA3 lista para entregar, comprobar:

- [ ] MongoDB Server y mongosh instalados y conectados.
- [ ] Acceso autorizado a Oracle con las ocho tablas y un usuario lector con SELECT.
- [ ] Sincronizador Python ejecutado exitosamente contra Oracle y MongoDB reales.
- [ ] Cambio temporal de cliente en Oracle reflejado en MongoDB y luego restaurado.
- [ ] Los scripts CRUD, cierres y verificacion ejecutados en MongoDB real.
- [ ] Se capturaron las salidas reales (sin resultados simulados ni inventados).
- [ ] El diagrama corresponde a las colecciones implementadas.
- [ ] El informe contiene todas las secciones pedidas en pagina 3.
- [ ] La presentacion cubre las seis capacidades evaluadas.
- [ ] Ambos integrantes pueden ejecutar y explicar CREATE, READ, UPDATE y DELETE.
- [ ] Se adjunto el codigo completo como anexo, con sus pruebas.

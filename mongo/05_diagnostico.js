// Diagnostico de los documentos importados desde Oracle (no modifica datos).
"use strict";
const K = db.getSiblingDB("karetas_eva3");
const origen = "ORACLE_EVA2";
for (const nombre of ["eventos", "clientes", "ventas", "reservas"]) {
  const total = K.getCollection(nombre).countDocuments({});
  const sincronizados = K.getCollection(nombre).countDocuments({ origen: origen });
  print(nombre + ": " + total + " documentos; " + sincronizados +
    " procedentes de Oracle; " + (total - sincronizados) + " externos/no sincronizados");
}
const ejemplo = K.clientes.findOne({ _id: 1 },
  { _id: 1, nombre: 1, apellido: 1, email: 1, origen: 1, sincronizadoEn: 1 });
print("Cliente 1 (comparable con SELECT en Oracle):");
printjson(ejemplo);
const evento = K.eventos.findOne({ _id: 400 },
  { _id: 1, nombre: 1, fechaEvento: 1, recinto: 1, categorias: 1, origen: 1 });
print("Evento 400:");
printjson(evento);
const compras = K.ventas.countDocuments({ eventoId: 400, origen: origen });
print("Compras sincronizadas del evento 400: " + compras);
print("Este diagnostico solo consulta MongoDB; comprueba el origen y los documentos.");

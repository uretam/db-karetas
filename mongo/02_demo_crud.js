// EVA3 Karetas — demostracion de Create, Read, Update y Delete (sin dejar cambios).
"use strict";
const K = db.getSiblingDB("karetas_eva3");
function exigir(condicion, mensaje) {
  if (!condicion) throw new Error("Prueba CRUD fallida: " + mensaje);
}
const evento = K.eventos.findOne({ _id: 400 });
exigir(Boolean(evento), "debe ejecutarse primero 01_carga.js");
const vip = evento.categorias.find((c) => c.idBoleto === 401);
exigir(Boolean(vip), "no existe la categoria VIP del evento 400");

// READ sobre datos reales: filtros, operadores y proyeccion de campos.
const eventosGrandes = K.eventos.find(
  { "recinto.capacidad": { $gte: 3000 } },
  { _id: 1, nombre: 1, "recinto.capacidad": 1 }
).sort({ _id: 1 }).toArray();
print("READ: eventos con aforo de al menos 3000 personas");
printjson(eventosGrandes);
const cliente = K.clientes.findOne(
  { _id: 1 },
  { _id: 1, nombre: 1, apellido: 1, email: 1 }
);
exigir(Boolean(cliente), "debe existir un cliente al cual referenciar");
print("READ: cliente relacionado con la venta de prueba");
printjson(cliente);

// Evitar modificar las 6648 ventas principales de EVA2.
const idTemporal = 9900000;
exigir(!K.ventas.findOne({ _id: idTemporal }), "el ID temporal ya esta en uso");
const comprasIniciales = K.ventas.countDocuments({ eventoId: 400 });
const compra = {
  _id: idTemporal,
  eventoId: 400,
  clienteId: cliente._id,
  fechaVenta: new Date(evento.fechaEvento.getTime() - 86400000),
  detalles: [{
    idBoleto: vip.idBoleto,
    idCategoria: vip.idCategoria,
    categoria: vip.nombre,
    cantidad: 1,
    precioUnitario: vip.precioLista
  }],
  total: vip.precioLista
};

try {
  // CREATE: documento de venta con detalle embebido y referencias numericas.
  const creado = K.ventas.insertOne(compra);
  exigir(creado.acknowledged && creado.insertedId === idTemporal, "insertOne");
  print("CREATE: se inserto la venta temporal " + idTemporal);

  // READ: comprobar el documento creado por su identificador.
  const leido = K.ventas.findOne({ _id: idTemporal });
  exigir(Boolean(leido) && leido.total === vip.precioLista, "findOne");
  print("READ: se encontro la venta temporal; total $" + leido.total);

  // UPDATE: modificacion PARCIAL; no se reemplazan las otras propiedades.
  const actualizado = K.ventas.updateOne(
    { _id: idTemporal },
    { $set: { "detalles.0.cantidad": 2, total: vip.precioLista * 2 } }
  );
  exigir(actualizado.matchedCount === 1 && actualizado.modifiedCount === 1, "updateOne");
  const modificado = K.ventas.findOne({ _id: idTemporal });
  exigir(modificado.detalles[0].cantidad === 2 &&
    modificado.total === vip.precioLista * 2 &&
    modificado.eventoId === 400, "validacion de UPDATE");
  print("UPDATE: cantidad = 2 y total = $" + modificado.total);

  // DELETE: borrar SOLO la compra ficticia usada en esta prueba.
  const eliminado = K.ventas.deleteOne({ _id: idTemporal });
  exigir(eliminado.deletedCount === 1, "deleteOne");
  exigir(K.ventas.findOne({ _id: idTemporal }) === null, "venta eliminada");
  print("DELETE: compra temporal eliminada y ausencia comprobada");
} finally {
  // Limpieza defensiva si alguna comprobacion falla tras la insercion.
  K.ventas.deleteOne({ _id: idTemporal });
}
exigir(K.ventas.countDocuments({ eventoId: 400 }) === comprasIniciales,
  "la demostracion altero el numero de ventas del evento 400");
print("OK CRUD: cuatro operaciones verificadas; los datos principales quedan intactos.");

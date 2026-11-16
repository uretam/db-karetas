// EVA3 Karetas — cierre comercial NoSQL, conservando la logica central de EVA2.
// No es una traduccion automatica del package PL/SQL; calcula resultados con MongoDB.
"use strict";
const K = db.getSiblingDB("karetas_eva3");
if (K.eventos.countDocuments({}) === 0) {
  throw new Error("Primero ejecute la carga de ejemplo o sincronice los datos desde Oracle.");
}
const inicioDia = new Date();
inicioDia.setHours(0, 0, 0, 0);
let cerrados = 0;
let observados = 0;

for (const evento of K.eventos.find({ fechaEvento: { $lt: inicioDia } }).sort({ _id: 1 }).toArray()) {
  const ventasRegistradas = K.ventas.countDocuments({ eventoId: evento._id });
  const desglose = K.ventas.aggregate([
    { $match: { eventoId: evento._id } },
    { $unwind: "$detalles" },
    { $group: {
      _id: "$detalles.idCategoria",
      cantidad: { $sum: "$detalles.cantidad" },
      monto: { $sum: { $multiply: ["$detalles.cantidad", "$detalles.precioUnitario"] } }
    }},
    { $sort: { _id: 1 } }
  ]).toArray().map((fila) => {
    const categoria = evento.categorias.find((c) => c.idCategoria === fila._id);
    return {
      idCategoria: fila._id,
      nombre: categoria ? categoria.nombre : "Categoria no configurada",
      cantidad: fila.cantidad,
      monto: fila.monto
    };
  });
  const totalVendido = desglose.reduce((suma, c) => suma + c.cantidad, 0);
  const montoVentas = desglose.reduce((suma, c) => suma + c.monto, 0);

  let estado = "CERRADO";
  let motivo = null;
  if (evento.categorias.length === 0) {
    estado = "OBSERVADO";
    motivo = "Evento sin boletos configurados";
  } else if (ventasRegistradas === 0) {
    estado = "OBSERVADO";
    motivo = "Evento sin ventas registradas";
  } else if (desglose.some((c) => c.cantidad <= 0 || c.monto <= 0)) {
    estado = "OBSERVADO";
    motivo = "Cantidad o monto de venta no positivo";
  } else if (totalVendido > evento.recinto.capacidad) {
    estado = "OBSERVADO";
    motivo = "Entradas vendidas superan la capacidad del lugar";
  }

  const cierre = {
    _id: evento._id,
    eventoNombre: evento.nombre,
    estado: estado,
    totalVendido: totalVendido,
    montoVentas: montoVentas,
    cantidadVentas: ventasRegistradas,
    totalCategorias: desglose.length,
    desgloseCategorias: desglose,
    capacidad: evento.recinto.capacidad,
    motivo: motivo,
    fechaProceso: new Date()
  };
  // replaceOne + upsert evita duplicar cierres al repetir el procesamiento.
  K.cierres.replaceOne({ _id: evento._id }, cierre, { upsert: true });
  if (estado === "CERRADO") cerrados++;
  else observados++;

  print("Evento " + evento._id + " | " + estado + " | entradas: " +
    totalVendido + " | monto: $" + montoVentas +
    (motivo ? " | " + motivo : ""));
}
print("Cierres calculados: " + cerrados + " CERRADOS y " +
  observados + " OBSERVADOS; eventos futuros excluidos.");
print("Siguiente: ejecutar mongo/04_verificar.js");

// EVA3 Karetas — comprobaciones automaticas del modelo y del cierre comercial.
"use strict";
const K = db.getSiblingDB("karetas_eva3");
let pruebas = 0;
function comprobar(condicion, descripcion) {
  if (!condicion) throw new Error("ERROR: " + descripcion);
  pruebas++;
  print("OK " + pruebas + ": " + descripcion);
}

comprobar(K.eventos.countDocuments({}) === 10, "10 conciertos cargados");
comprobar(K.clientes.countDocuments({}) === 3000, "3000 clientes ficticios");
comprobar(K.ventas.countDocuments({}) === 6648, "6648 ventas registradas");
comprobar(K.reservas.countDocuments({}) === 70, "70 reservas separadas de ventas");
comprobar(K.cierres.countDocuments({}) === 9, "9 eventos terminados con cierre");
comprobar(K.cierres.countDocuments({ estado: "CERRADO" }) === 6, "6 eventos CERRADOS");
comprobar(K.cierres.countDocuments({ estado: "OBSERVADO" }) === 3, "3 eventos OBSERVADOS");
comprobar(K.cierres.findOne({ _id: 1000 }) === null, "evento futuro 1000 excluido");

const pulso = K.cierres.findOne({ _id: 400 });
comprobar(Boolean(pulso) && pulso.estado === "CERRADO", "Pulso Electronico cerrado");
comprobar(pulso.cantidadVentas === 2080, "Pulso: 2080 compras");
comprobar(pulso.totalVendido === 5200, "Pulso: 5200 entradas");
comprobar(pulso.montoVentas === 187500000, "Pulso: $187500000 en ventas");
const porCategoria = new Map(pulso.desgloseCategorias.map((d) => [d.idCategoria, d]));
comprobar(porCategoria.size === 3, "Pulso: 3 categorias");
comprobar(porCategoria.get(1).cantidad === 500 &&
  porCategoria.get(1).monto === 40000000, "VIP: 500 entradas / $40000000");
comprobar(porCategoria.get(2).cantidad === 1500 &&
  porCategoria.get(2).monto === 67500000, "Platea: 1500 entradas / $67500000");
comprobar(porCategoria.get(3).cantidad === 3200 &&
  porCategoria.get(3).monto === 80000000, "General: 3200 entradas / $80000000");

const sinVentas = K.cierres.findOne({ _id: 100 });
comprobar(sinVentas.estado === "OBSERVADO" &&
  sinVentas.cantidadVentas === 0 &&
  K.reservas.countDocuments({ eventoId: 100 }) === 30,
  "Neon: reservas no contadas como ventas");
const sinBoletos = K.cierres.findOne({ _id: 300 });
comprobar(sinBoletos.estado === "OBSERVADO" &&
  K.eventos.findOne({ _id: 300 }).categorias.length === 0,
  "Voces del Biobio: sin categorias de boleto");
const sobreventa = K.cierres.findOne({ _id: 600 });
comprobar(sobreventa.estado === "OBSERVADO" &&
  sobreventa.totalVendido === 2100 && sobreventa.capacidad === 2000,
  "Noche Urbana: 2100 entradas para 2000 lugares");
comprobar(K.ventas.countDocuments({ eventoId: 1000 }) === 200 &&
  K.cierres.findOne({ _id: 1000 }) === null,
  "Evento futuro conserva 200 preventas sin cierre");
comprobar(K.ventas.findOne({ _id: 9900000 }) === null,
  "La demostracion CRUD no dejo registros temporales");

print("VERIFICACION FINAL: " + pruebas + " controles aprobados.");

// EVA3 Karetas — carga sintetica reproducible inspirada en 00_base_proyecto.sql.
// Ejecutar solo sobre una base VACIA. No toca Oracle ni la base original del profesor.
"use strict";

const K = db.getSiblingDB("karetas_eva3");
const nombresColecciones = ["eventos", "clientes", "ventas", "reservas", "cierres"];
const existentes = K.getCollectionNames().filter((nombre) => nombresColecciones.includes(nombre));
if (existentes.length > 0) {
  throw new Error("La carga se detuvo: ya existen colecciones EVA3 (" +
    existentes.join(", ") + "). No se sobrescribieron datos.");
}

function fechaRelativa(dias, hora) {
  const fecha = new Date();
  fecha.setHours(0, 0, 0, 0);
  fecha.setDate(fecha.getDate() + dias);
  fecha.setHours(hora === undefined ? 12 : hora, 0, 0, 0);
  return fecha;
}
function verificar(condicion, mensaje) {
  if (!condicion) throw new Error("Error en los datos de origen: " + mensaje);
}
function insertarEnLotes(coleccion, documentos, tamano) {
  const lote = tamano || 500;
  for (let i = 0; i < documentos.length; i += lote) {
    K.getCollection(coleccion).insertMany(documentos.slice(i, i + lote));
  }
}

const recintos = new Map([
  [1, { nombre: "Club Subsuelo", ciudad: "Santiago", tipo: "Club", capacidad: 1200 }],
  [2, { nombre: "Anfiteatro Puerto", ciudad: "Valparaiso", tipo: "Anfiteatro", capacidad: 2000 }],
  [3, { nombre: "Centro Escenico Biobio", ciudad: "Concepcion", tipo: "Centro cultural", capacidad: 3000 }],
  [4, { nombre: "Parque Cordillera", ciudad: "Santiago", tipo: "Parque de eventos", capacidad: 6000 }],
  [5, { nombre: "Teatro Mirador", ciudad: "Concepcion", tipo: "Teatro", capacidad: 800 }],
  [6, { nombre: "Arena Litoral", ciudad: "Vina del Mar", tipo: "Arena", capacidad: 2000 }],
  [7, { nombre: "Explanada Araucania", ciudad: "Temuco", tipo: "Explanada", capacidad: 3000 }],
  [8, { nombre: "Parque Dunas", ciudad: "La Serena", tipo: "Parque de eventos", capacidad: 3500 }],
  [9, { nombre: "Sala Puerto", ciudad: "Valparaiso", tipo: "Sala", capacidad: 900 }]
]);
const nombreCategoria = { 1: "VIP", 2: "Platea", 3: "General" };

// id, nombre, genero, artista, dias respecto de hoy, hora, recinto, [idBoleto, idCategoria, precio]
const datosEventos = [
  [100, "Neon Subterraneo", "Techno", "Colectivo Prisma", -40, 20, 1, [[101, 3, 22000]]],
  [200, "Costa Indie", "Indie rock", "Banda Marea", -33, 19, 2, [[201, 2, 32000], [202, 3, 18000]]],
  [300, "Voces del Biobio", "Folk pop", "Trio La Ribera", -30, 20, 3, []],
  [400, "Pulso Electronico", "Electronica", "Lumen y Orbita", -25, 18, 4, [[401, 1, 80000], [402, 2, 45000], [403, 3, 25000]]],
  [500, "Jazz al Atardecer", "Jazz", "Cuarteto Umbral", -20, 19, 5, [[501, 1, 38000], [502, 3, 22000]]],
  [600, "Noche Urbana", "Urbano", "Sombra Norte", -16, 21, 6, [[601, 1, 55000], [602, 3, 28000]]],
  [700, "Cumbia del Sur", "Cumbia", "La Ruta Tropical", -12, 20, 7, [[701, 3, 27000]]],
  [800, "Circuito House", "House", "Duo Meridian", -9, 19, 8, [[801, 1, 70000], [802, 3, 35000]]],
  [900, "Vinilos y Sintetizadores", "Synthpop", "Nave Cero", -4, 21, 9, [[901, 3, 22000]]],
  [1000, "Aurora Electronica", "Melodic techno", "Aster Live", 35, 18, 4, [[1001, 1, 90000], [1002, 3, 40000]]]
];
const eventos = datosEventos.map((fila) => ({
  _id: fila[0],
  nombre: fila[1],
  generoMusical: fila[2],
  artistaPrincipal: fila[3],
  fechaEvento: fechaRelativa(fila[4], fila[5]),
  recinto: { idLugar: fila[6], ...recintos.get(fila[6]) },
  categorias: fila[7].map((b) => ({
    idBoleto: b[0],
    idCategoria: b[1],
    nombre: nombreCategoria[b[1]],
    precioLista: b[2]
  }))
}));
const boletos = new Map();
for (const evento of eventos) {
  for (const categoria of evento.categorias) {
    boletos.set(categoria.idBoleto, { eventoId: evento._id, ...categoria });
  }
}

const nombres = ["Camila", "Matias", "Valentina", "Diego", "Sofia", "Tomas", "Catalina", "Joaquin", "Isidora", "Benjamin", "Fernanda", "Martin", "Antonia", "Felipe", "Daniela", "Ignacio", "Constanza", "Vicente", "Paula", "Cristobal"];
const apellidos = ["Rojas", "Gonzalez", "Munoz", "Diaz", "Perez", "Soto", "Contreras", "Silva", "Martinez", "Sepulveda", "Morales", "Rodriguez", "Lopez", "Fuentes", "Hernandez", "Torres", "Araya", "Flores", "Espinoza", "Valenzuela"];
const clientes = [];
for (let id = 1; id <= 3000; id++) {
  clientes.push({
    _id: id,
    nombre: nombres[(id - 1) % 20],
    apellido: apellidos[Math.floor((id - 1) / 20) % 20],
    email: "asistente" + String(id).padStart(4, "0") + "@example.com"
  });
}

// Cada compra lleva el precio efectivamente registrado, no el precio de lista actual.
// Cada conjunto de cuatro compras representa cantidades 1, 2, 3 y 4.
const planes = [
  { eventoId: 200, cantidad: 700, idBase: 200000, inicio: -75, ciclo: 30, boleto: (n) => n <= 280 ? 201 : 202 },
  { eventoId: 400, cantidad: 2080, idBase: 400000, inicio: -95, ciclo: 60, boleto: (n) => n <= 200 ? 401 : n <= 800 ? 402 : 403 },
  { eventoId: 500, cantidad: 248, idBase: 500000, inicio: -60, ciclo: 30, boleto: (n) => n <= 80 ? 501 : 502 },
  { eventoId: 600, cantidad: 840, idBase: 600000, inicio: -55, ciclo: 30, boleto: (n) => n <= 240 ? 601 : 602 },
  { eventoId: 700, cantidad: 1080, idBase: 700000, inicio: -52, ciclo: 30, boleto: () => 701 },
  { eventoId: 800, cantidad: 1200, idBase: 800000, inicio: -45, ciclo: 30, boleto: (n) => n <= 240 ? 801 : 802 },
  { eventoId: 900, cantidad: 300, idBase: 900000, inicio: -30, ciclo: 20, boleto: () => 901 },
  { eventoId: 1000, cantidad: 200, idBase: 1000000, inicio: -10, ciclo: 20, boleto: (n) => n <= 40 ? 1001 : 1002 }
];
const ventas = [];
for (const plan of planes) {
  for (let numero = 1; numero <= plan.cantidad; numero++) {
    const boleto = boletos.get(plan.boleto(numero));
    verificar(Boolean(boleto) && boleto.eventoId === plan.eventoId, "boleto de evento " + plan.eventoId);
    const cantidad = 1 + ((numero - 1) % 4);
    ventas.push({
      _id: plan.idBase + numero,
      eventoId: plan.eventoId,
      clienteId: 1 + ((numero - 1 + plan.eventoId) % 3000),
      fechaVenta: fechaRelativa(plan.inicio + ((numero - 1) % plan.ciclo), 12),
      detalles: [{
        idBoleto: boleto.idBoleto,
        idCategoria: boleto.idCategoria,
        categoria: boleto.nombre,
        cantidad: cantidad,
        precioUnitario: boleto.precioLista
      }],
      total: cantidad * boleto.precioLista
    });
  }
}

const reservas = [];
for (let id = 1; id <= 70; id++) {
  const esNeon = id <= 30;
  reservas.push({
    _id: id,
    clienteId: id,
    eventoId: esNeon ? 100 : 1000,
    idBoleto: esNeon ? 101 : 1002,
    cantidad: 1 + (id % 2),
    fechaReserva: fechaRelativa(esNeon ? -55 : -5, 12)
  });
}

function ventasDelEvento(id) {
  return ventas.filter((venta) => venta.eventoId === id);
}
verificar(eventos.length === 10, "deben existir diez conciertos");
verificar(clientes.length === 3000, "deben existir tres mil clientes");
verificar(ventas.length === 6648, "deben existir 6648 compras");
verificar(reservas.length === 70, "deben existir setenta reservas");
verificar(ventasDelEvento(400).length === 2080, "evento 400: 2080 compras");
verificar(ventasDelEvento(400).reduce((s, v) => s + v.detalles[0].cantidad, 0) === 5200, "evento 400: 5200 entradas");
verificar(ventasDelEvento(400).reduce((s, v) => s + v.total, 0) === 187500000, "evento 400: $187500000");
verificar(ventasDelEvento(600).reduce((s, v) => s + v.detalles[0].cantidad, 0) === 2100, "evento 600: sobreventa");

// Crear solo colecciones de la base karetas_eva3. No se usa dropDatabase.
for (const nombre of nombresColecciones) K.createCollection(nombre);
K.clientes.createIndex({ email: 1 }, { unique: true });
K.eventos.createIndex({ fechaEvento: 1 });
K.ventas.createIndex({ eventoId: 1, fechaVenta: 1 });
K.ventas.createIndex({ clienteId: 1 });
K.reservas.createIndex({ eventoId: 1 });
K.cierres.createIndex({ estado: 1 });

insertarEnLotes("eventos", eventos);
insertarEnLotes("clientes", clientes);
insertarEnLotes("ventas", ventas);
insertarEnLotes("reservas", reservas);
print("OK carga: " + K.eventos.countDocuments({}) + " eventos; " +
  K.clientes.countDocuments({}) + " clientes; " +
  K.ventas.countDocuments({}) + " ventas; " +
  K.reservas.countDocuments({}) + " reservas.");
print("Siguiente: ejecutar mongo/02_demo_crud.js");

#!/usr/bin/env python3
"""EVA3 Karetas: sincronizacion unidireccional Oracle -> MongoDB.

Oracle es origen de EVENTO/LUGAR/BOLETO/CLIENTE/VENTA/DETALLEVENTA/RESERVA.
No modifica Oracle. Requiere Python 3.9+, python-oracledb, pymongo y tzdata en Windows.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
from decimal import Decimal, InvalidOperation
import getpass
import hashlib
import json
import os
import re
import sys
import time
from zoneinfo import ZoneInfo

ORIGEN = "ORACLE_EVA2"
COLECCIONES = ("eventos", "clientes", "ventas", "reservas")
TABLAS_ORACLE = (
    "LUGAR", "CATEGORIA_BOLETO", "EVENTO", "BOLETO",
    "CLIENTE", "VENTA", "DETALLEVENTA", "RESERVA"
)


def entero(valor, nombre):
    try:
        numero = Decimal(str(valor))
    except (InvalidOperation, TypeError):
        raise ValueError(f"{nombre}: numero invalido ({valor!r})") from None
    if not numero.is_finite() or numero != numero.to_integral_value():
        raise ValueError(f"{nombre}: se esperaba entero ({valor!r})")
    return int(numero)


def fecha_utc(valor, zona):
    if not isinstance(valor, datetime):
        raise ValueError(f"Fecha Oracle inesperada: {valor!r}")
    if valor.tzinfo is None:
        valor = valor.replace(tzinfo=zona)
    return valor.astimezone(timezone.utc)


def digest(documento):
    cadena = json.dumps(documento, sort_keys=True, ensure_ascii=False,
                        default=lambda x: x.isoformat() if isinstance(x, datetime) else str(x),
                        separators=(",", ":"))
    return hashlib.sha256(cadena.encode("utf-8")).hexdigest()


def SQL(schema):
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]{0,29}", schema):
        raise ValueError("Nombre del esquema Oracle invalido")
    s = schema.upper()
    return {
        "lugares": f"SELECT ID_LUGAR, NOMBRE_LUGAR, CIUDAD, TIPO_RECINTO, CAPACIDAD FROM {s}.LUGAR",
        "categorias": f"SELECT ID_CATEGORIA, NOMBRE_CATEGORIA FROM {s}.CATEGORIA_BOLETO",
        "eventos": f"SELECT ID_EVENTO, NOMBRE_EVENTO, GENERO_MUSICAL, ARTISTA_PRINCIPAL, FECHA, ID_LUGAR FROM {s}.EVENTO",
        "boletos": f"SELECT ID_BOLETO, ID_EVENTO, ID_CATEGORIA, PRECIO FROM {s}.BOLETO",
        "clientes": f"SELECT ID_CLIENTE, NOMBRE_CLIENTE, APELLIDO_CLIENTE, EMAIL FROM {s}.CLIENTE",
        "ventas": (
            f"SELECT v.ID_VENTA, v.FECHA_VENTA, v.ID_CLIENTE, "
            f"d.ID_BOLETO, d.CANTIDAD, d.PRECIO "
            f"FROM {s}.VENTA v LEFT JOIN {s}.DETALLEVENTA d "
            "ON d.ID_VENTA = v.ID_VENTA ORDER BY v.ID_VENTA, d.ID_BOLETO"
        ),
        "reservas": (
            f"SELECT r.ID_RESERVA, r.ID_CLIENTE, r.ID_BOLETO, "
            f"r.CANTIDAD, r.FECHA_RESERVA FROM {s}.RESERVA r"
        ),
    }


def leer_oracle(conexion, esquema):
    consultas = SQL(esquema)
    tablas = {}
    cursor = conexion.cursor()
    try:
        # Snapshot Oracle de lectura consistente durante todas las consultas.
        cursor.execute("SET TRANSACTION READ ONLY")
        for nombre, sentencia in consultas.items():
            cursor.execute(sentencia)
            tablas[nombre] = cursor.fetchall()
    finally:
        cursor.close()
        conexion.rollback()  # Finaliza transaccion de solo lectura.
    return tablas


def construir_documentos(tablas, zona):
    lugares = {}
    for id_lugar, nombre, ciudad, tipo, capacidad in tablas["lugares"]:
        clave = entero(id_lugar, "id_lugar")
        if clave in lugares:
            raise ValueError(f"Recinto duplicado: {clave}")
        lugares[clave] = dict(idLugar=clave, nombre=str(nombre), ciudad=str(ciudad),
                             tipo=str(tipo), capacidad=entero(capacidad, "capacidad"))

    categorias = {}
    for id_categoria, nombre in tablas["categorias"]:
        categorias[entero(id_categoria, "id_categoria")] = str(nombre)

    eventos = {}
    for id_evento, nombre, genero, artista, fecha, id_lugar in tablas["eventos"]:
        clave = entero(id_evento, "id_evento")
        recinto = lugares.get(entero(id_lugar, "id_lugar"))
        if recinto is None or clave in eventos:
            raise ValueError(f"Evento {clave}: recinto inexistente o ID repetido")
        eventos[clave] = {
            "_id": clave, "nombre": str(nombre), "generoMusical": str(genero),
            "artistaPrincipal": str(artista), "fechaEvento": fecha_utc(fecha, zona),
            "recinto": recinto.copy(), "categorias": []
        }

    boletos = {}
    for id_boleto, id_evento, id_categoria, precio in tablas["boletos"]:
        clave = entero(id_boleto, "id_boleto")
        evento_id = entero(id_evento, "id_evento")
        categoria_id = entero(id_categoria, "id_categoria")
        if clave in boletos or evento_id not in eventos or categoria_id not in categorias:
            raise ValueError(f"Boleto {clave}: referencia inexistente o ID duplicado")
        precio_lista = entero(precio, "precio boleto")
        if precio_lista <= 0:
            raise ValueError(f"Boleto {clave}: precio no positivo")
        boleto = {"idBoleto": clave, "idCategoria": categoria_id,
                  "nombre": categorias[categoria_id], "precioLista": precio_lista}
        eventos[evento_id]["categorias"].append(boleto.copy())
        boletos[clave] = (evento_id, boleto)

    for evento in eventos.values():
        evento["categorias"].sort(key=lambda x: x["idBoleto"])

    clientes = {}
    for id_cliente, nombre, apellido, email in tablas["clientes"]:
        clave = entero(id_cliente, "id_cliente")
        if clave in clientes:
            raise ValueError(f"Cliente duplicado: {clave}")
        clientes[clave] = {
            "_id": clave, "nombre": str(nombre), "apellido": str(apellido),
            "email": str(email)
        }

    ventas = {}
    for id_venta, fecha, id_cliente, id_boleto, cantidad, precio in tablas["ventas"]:
        clave = entero(id_venta, "id_venta")
        cliente_id = entero(id_cliente, "id_cliente")
        if cliente_id not in clientes:
            raise ValueError(f"Venta {clave}: cliente inexistente")
        if clave not in ventas:
            ventas[clave] = {
                "_id": clave, "eventoId": None, "clienteId": cliente_id,
                "fechaVenta": fecha_utc(fecha, zona),
                "detalles": [], "total": 0
            }
        venta = ventas[clave]
        if venta["clienteId"] != cliente_id or venta["fechaVenta"] != fecha_utc(fecha, zona):
            raise ValueError(f"Venta {clave}: cabecera inconsistente")
        if id_boleto is None:  # LEFT JOIN: venta sin detalle
            continue
        boleto_id = entero(id_boleto, "id_boleto")
        if boleto_id not in boletos:
            raise ValueError(f"Venta {clave}: boleto inexistente {boleto_id}")
        evento_id, datos_boleto = boletos[boleto_id]
        if venta["eventoId"] not in (None, evento_id):
            raise ValueError(f"Venta {clave}: mezcla boletos de distintos eventos")
        if any(d["idBoleto"] == boleto_id for d in venta["detalles"]):
            raise ValueError(f"Venta {clave}: boleto repetido en detalle")
        n = entero(cantidad, "cantidad detalleventa")
        p = entero(precio, "precio detalleventa")
        if n <= 0 or p <= 0:
            raise ValueError(f"Venta {clave}: cantidad o precio no positivo")
        venta["eventoId"] = evento_id
        venta["detalles"].append({
            "idBoleto": boleto_id, "idCategoria": datos_boleto["idCategoria"],
            "categoria": datos_boleto["nombre"], "cantidad": n, "precioUnitario": p
        })
        venta["total"] += n * p

    for venta in ventas.values():
        if not venta["detalles"]:
            raise ValueError(f"Venta {venta['_id']}: sin detalle; revisar origen antes de sincronizar")
        venta["detalles"].sort(key=lambda x: x["idBoleto"])

    reservas = {}
    for id_reserva, id_cliente, id_boleto, cantidad, fecha in tablas["reservas"]:
        clave = entero(id_reserva, "id_reserva")
        cliente_id = entero(id_cliente, "id_cliente")
        boleto_id = entero(id_boleto, "id_boleto")
        if clave in reservas or cliente_id not in clientes or boleto_id not in boletos:
            raise ValueError(f"Reserva {clave}: referencia inexistente o ID repetido")
        n = entero(cantidad, "cantidad reserva")
        if n <= 0:
            raise ValueError(f"Reserva {clave}: cantidad no positiva")
        reservas[clave] = {
            "_id": clave, "clienteId": cliente_id, "eventoId": boletos[boleto_id][0],
            "idBoleto": boleto_id, "cantidad": n, "fechaReserva": fecha_utc(fecha, zona)
        }

    if not eventos or not clientes:
        raise ValueError("Oracle no entrego eventos o clientes; no se actualizo MongoDB")
    return {
        "eventos": [eventos[k] for k in sorted(eventos)],
        "clientes": [clientes[k] for k in sorted(clientes)],
        "ventas": [ventas[k] for k in sorted(ventas)],
        "reservas": [reservas[k] for k in sorted(reservas)],
    }


def lotes(lista, tamano=500):
    for i in range(0, len(lista), tamano):
        yield lista[i:i + tamano]


def sincronizar(mongo_db, documentos, reemplazo, adoptar=False,
                borrar_ausentes=False, simular=False):
    # Nunca intervenir colecciones ajenas, ni la venta temporal de la demo.
    for nombre in COLECCIONES:
        ajenos = mongo_db[nombre].count_documents({"origen": {"$ne": ORIGEN}})
        if ajenos and not adoptar:
            raise RuntimeError(
                f"'{nombre}' contiene {ajenos} documentos no gestionados por el sincronizador. "
                "Usa una base vacia o --adoptar-demo si corresponde a la carga de practica."
            )
    resultado = {}
    pendientes = {}
    for nombre in COLECCIONES:
        coleccion = mongo_db[nombre]
        filas = documentos[nombre]
        existentes = {}
        for grupo in lotes([f["_id"] for f in filas]):
            for actual in coleccion.find({"_id": {"$in": grupo}},
                                         {"_id": 1, "origen": 1, "origenHash": 1}):
                existentes[actual["_id"]] = actual
        crear = actualizar = igual = 0
        operaciones = []
        for doc in filas:
            ident = doc["_id"]
            huella = digest(doc)
            anterior = existentes.get(ident)
            if anterior and anterior.get("origen") == ORIGEN and anterior.get("origenHash") == huella:
                igual += 1
                continue
            nuevo = {**doc, "origen": ORIGEN, "origenHash": huella,
                     "sincronizadoEn": datetime.now(timezone.utc)}
            operaciones.append(reemplazo({"_id": ident}, nuevo, upsert=True))
            if anterior:
                actualizar += 1
            else:
                crear += 1
        pendientes[nombre] = (operaciones, [f["_id"] for f in filas])
        resultado[nombre] = (crear, actualizar, igual)

    if not simular:
        # Orden: padres (eventos, clientes) y despues hijos (ventas, reservas).
        for nombre in COLECCIONES:
            coleccion = mongo_db[nombre]
            operaciones, ids = pendientes[nombre]
            for grupo in lotes(operaciones):
                coleccion.bulk_write(grupo, ordered=True)
            if borrar_ausentes:
                # Solo se borran documentos sincronizados, nunca registros ajenos.
                coleccion.delete_many({"origen": ORIGEN, "_id": {"$nin": ids}})
            n, a, i = resultado[nombre]
            print(f"{nombre}: {n} nuevos, {a} actualizados, {i} sin cambios")
        # Los cierres se recalculan aparte, nunca se copian ciegamente de Oracle.
    else:
        for nombre, (n, a, i) in resultado.items():
            print(f"[SIMULACION] {nombre}: {n} nuevos, {a} actualizados, {i} sin cambios")
    print("Sincronizacion terminada" + (" (sin escribir)" if simular else "") +
          ". Reprocesa los cierres con 03_procesar_cierres.js si cambiaron eventos o ventas.")
    return resultado


def main():
    parser = argparse.ArgumentParser(description="Sincroniza Oracle Karetas hacia MongoDB")
    parser.add_argument("--oracle-user", default=os.getenv("ORACLE_USER", "KARETAS_SYNC"))
    parser.add_argument("--oracle-dsn", default=os.getenv("ORACLE_DSN", "localhost:1521/FREEPDB1"))
    parser.add_argument("--oracle-schema", default=os.getenv("ORACLE_SCHEMA", "KARETAS_APP"))
    parser.add_argument("--mongo-uri", default=os.getenv("MONGODB_URI", "mongodb://127.0.0.1:27017"))
    parser.add_argument("--mongo-db", default=os.getenv("MONGODB_DATABASE", "karetas_eva3"))
    parser.add_argument("--oracle-timezone", default=os.getenv("ORACLE_TIMEZONE", "America/Santiago"))
    parser.add_argument("--watch", action="store_true", help="Repetir sincronizacion hasta Ctrl+C")
    parser.add_argument("--intervalo", type=int, default=30, help="Segundos entre ciclos con --watch")
    parser.add_argument("--adoptar-demo", action="store_true", help="Sobrescribir IDs de la carga sintetica existente")
    parser.add_argument("--borrar-ausentes", action="store_true", help="Borrar solo documentos gestionados que ya no aparecen en Oracle")
    parser.add_argument("--simular", action="store_true", help="Contar cambios sin escribir en MongoDB")
    args = parser.parse_args()
    if args.intervalo < 10:
        parser.error("--intervalo debe ser 10 o mas segundos")
    if not re.fullmatch(r"[a-zA-Z][a-zA-Z0-9_]{0,29}", args.oracle_schema):
        parser.error("--oracle-schema debe ser identificador Oracle simple")
    if not re.fullmatch(r"[a-zA-Z][a-zA-Z0-9_]{0,62}", args.mongo_db):
        parser.error("--mongo-db debe ser un nombre simple de base de datos")
    zona = ZoneInfo(args.oracle_timezone)
    try:
        import oracledb
        from pymongo import MongoClient, ReplaceOne, ASCENDING
    except ImportError as exc:
        parser.error(f"Falta dependencia: {exc}. Instala: pip install -r mongo/requirements.txt")
    password = os.getenv("ORACLE_PASSWORD") or getpass.getpass("Contrasena del usuario lector Oracle: ")
    oracle = oracledb.connect(user=args.oracle_user, password=password, dsn=args.oracle_dsn)
    cliente = MongoClient(args.mongo_uri, serverSelectionTimeoutMS=10000)
    try:
        cliente.admin.command("ping")
        base = cliente[args.mongo_db]
        if not args.simular:
            base["clientes"].create_index([("email", ASCENDING)], unique=True)
            base["ventas"].create_index([("eventoId", ASCENDING)])
            base["reservas"].create_index([("eventoId", ASCENDING)])
            base["eventos"].create_index([("fechaEvento", ASCENDING)])
        while True:
            try:
                tablas = leer_oracle(oracle, args.oracle_schema)
                docs = construir_documentos(tablas, zona)
                sincronizar(base, docs, ReplaceOne,
                            adoptar=args.adoptar_demo,
                            borrar_ausentes=args.borrar_ausentes,
                            simular=args.simular)
            except Exception as exc:
                print(f"Error de sincronizacion: {exc}", file=sys.stderr)
                if not args.watch:
                    raise
            if not args.watch:
                break
            time.sleep(args.intervalo)
    except KeyboardInterrupt:
        print("Sincronizador detenido con Ctrl+C.")
    finally:
        cliente.close()
        oracle.close()


if __name__ == "__main__":
    main()

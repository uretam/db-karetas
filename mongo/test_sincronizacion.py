"""Pruebas sin conexiones externas para la transformacion y el upsert Oracle -> MongoDB.

Ejecutar: python -m unittest discover -s mongo -p "test_*.py" -v
Las pruebas NO confirman conectividad con un Oracle/MongoDB real.
"""
import copy
from datetime import datetime
from decimal import Decimal
import unittest
from zoneinfo import ZoneInfo

from sincronizar_oracle import construir_documentos, digest, sincronizar, entero, SQL

ZONA = ZoneInfo("America/Santiago")


def datos_ejemplo():
    return {
        "lugares": [(4, "Parque", "Santiago", "Parque", 6000)],
        "categorias": [(1, "VIP"), (3, "General")],
        "eventos": [(400, "Pulso", "Electronica", "Grupo", datetime(2026, 10, 22, 18, 0), 4)],
        "boletos": [(401, 400, 1, 80000), (403, 400, 3, 25000)],
        "clientes": [(1, "Camila", "Rojas", "cliente@example.com")],
        "ventas": [
            (401001, datetime(2026, 10, 10), 1, 401, 2, Decimal("80000")),
            (401001, datetime(2026, 10, 10), 1, 403, 1, Decimal("25000"))
        ],
        "reservas": [(1, 1, 403, 1, datetime(2026, 10, 9))]
    }


class Reemplazo:
    def __init__(self, filtro, documento, upsert=False):
        self.filtro = filtro
        self.documento = documento
        self.upsert = upsert


class ColeccionFalsa:
    def __init__(self):
        self.docs = {}

    def count_documents(self, filtro):
        if filtro.get("origen") == {"$ne": "ORACLE_EVA2"}:
            return sum(x.get("origen") != "ORACLE_EVA2" for x in self.docs.values())
        return len(self.docs)

    def find(self, filtro, proyeccion=None):
        ids = set(filtro["_id"]["$in"])
        return [
            {k: v for k, v in documento.items()
             if k in ("_id", "origen", "origenHash")}
            for identificador, documento in self.docs.items()
            if identificador in ids
        ]

    def bulk_write(self, operaciones, ordered=True):
        for op in operaciones:
            self.docs[op.filtro["_id"]] = copy.deepcopy(op.documento)

    def delete_many(self, filtro):
        ids = set(filtro["_id"]["$nin"])
        self.docs = {
            k: v for k, v in self.docs.items()
            if k in ids or v.get("origen") != "ORACLE_EVA2"
        }


class BaseFalsa(dict):
    def __getitem__(self, nombre):
        if nombre not in self:
            self[nombre] = ColeccionFalsa()
        return super().__getitem__(nombre)


class PruebasSincronizacion(unittest.TestCase):
    def test_modelo_con_documentos_embebidos_y_referencias(self):
        docs = construir_documentos(datos_ejemplo(), ZONA)
        self.assertEqual(len(docs["eventos"]), 1)
        evento = docs["eventos"][0]
        self.assertEqual(evento["recinto"]["capacidad"], 6000)
        self.assertEqual([x["idBoleto"] for x in evento["categorias"]], [401, 403])
        venta = docs["ventas"][0]
        self.assertEqual(venta["eventoId"], 400)
        self.assertEqual(venta["clienteId"], 1)
        self.assertEqual(venta["total"], 185000)
        self.assertEqual(len(venta["detalles"]), 2)
        self.assertEqual(docs["reservas"][0]["eventoId"], 400)

    def test_upsert_sin_duplicados_y_solo_cambios(self):
        base = BaseFalsa()
        documentos = construir_documentos(datos_ejemplo(), ZONA)
        primero = sincronizar(base, documentos, Reemplazo)
        self.assertEqual(primero["ventas"], (1, 0, 0))
        segundo = sincronizar(base, documentos, Reemplazo)
        self.assertEqual(segundo["ventas"], (0, 0, 1))
        actualizados = copy.deepcopy(documentos)
        actualizados["clientes"][0]["nombre"] = "Camila Demo"
        tercero = sincronizar(base, actualizados, Reemplazo)
        self.assertEqual(tercero["clientes"], (0, 1, 0))
        self.assertEqual(base["clientes"].docs[1]["nombre"], "Camila Demo")
        self.assertEqual(base["ventas"].docs[401001]["total"], 185000)

    def test_origen_ajeno_protegido(self):
        base = BaseFalsa()
        base["clientes"].docs[1] = {"_id": 1, "nombre": "Local"}
        documentos = construir_documentos(datos_ejemplo(), ZONA)
        with self.assertRaisesRegex(RuntimeError, "adoptar-demo"):
            sincronizar(base, documentos, Reemplazo)
        self.assertEqual(base["clientes"].docs[1]["nombre"], "Local")

    def test_venta_sin_detalle_rechazada(self):
        tablas = datos_ejemplo()
        tablas["ventas"] = [(401001, datetime(2026, 10, 10), 1, None, None, None)]
        with self.assertRaisesRegex(ValueError, "sin detalle"):
            construir_documentos(tablas, ZONA)

    def test_boleto_inexistente_rechazado(self):
        tablas = datos_ejemplo()
        tablas["ventas"][0] = (401001, datetime(2026, 10, 10), 1, 999, 2, 80000)
        with self.assertRaisesRegex(ValueError, "boleto inexistente"):
            construir_documentos(tablas, ZONA)

    def test_precio_no_entero_rechazado(self):
        with self.assertRaisesRegex(ValueError, "se esperaba entero"):
            entero(Decimal("12.50"), "precio")

    def test_hash_determinista(self):
        a = {"_id": 1, "nombre": "Pulso"}
        b = {"nombre": "Pulso", "_id": 1}
        self.assertEqual(digest(a), digest(b))

    def test_esquema_oracle_validado(self):
        with self.assertRaises(ValueError):
            SQL("KARETAS; DROP TABLE VENTA")
        self.assertIn("KARETAS_APP.EVENTO", SQL("karetas_app")["eventos"])


if __name__ == "__main__":
    unittest.main()

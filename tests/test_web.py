"""Pruebas de rutas sin conexiones externas; la prueba real requiere Oracle y Atlas."""
import unittest
from datetime import datetime
from unittest.mock import patch

from web import app as module


CIERRE = {
    "id_evento": 600,
    "nombre_evento": "Noche Urbana",
    "estado": "OBSERVADO",
    "motivo": "Entradas vendidas superan la capacidad del lugar",
    "total_vendido": 2100,
    "monto_ventas": 75000000,
    "total_categorias": 2,
    "fecha_proceso": datetime(2026, 12, 1),
}
EVENTO = {
    **CIERRE,
    "artista_principal": "Sombra Norte",
    "genero_musical": "Urbano",
    "fecha": datetime(2026, 11, 15),
    "nombre_lugar": "Arena Litoral",
    "ciudad": "Viña del Mar",
    "capacidad": 2000,
    "entradas_vendidas": 2100,
    "ingresos_registrados": 75000000,
    "estado_comercial": CIERRE["estado"],
    "grupo_catalogo": "review",
}
CATEGORIA = {"nombre_categoria": "General", "precio": 28000, "cantidad": 1500, "monto": 42000000}


class Result:
    def __init__(self, matched=0, deleted=0):
        self.matched_count = matched
        self.deleted_count = deleted


class MemoryCollection:
    def __init__(self):
        self.docs = {}

    def find(self):
        return self

    def find_one(self, selector):
        return self.docs.get(selector["_id"])

    def sort(self, *args):
        return list(self.docs.values())

    def insert_one(self, doc):
        if doc["_id"] in self.docs:
            raise AssertionError("La prueba no debe crear fichas duplicadas")
        self.docs[doc["_id"]] = doc

    def update_one(self, selector, update):
        doc = self.docs.get(selector["_id"])
        if doc is None:
            return Result()
        if "$set" in update:
            doc.update(update["$set"])
        if "$push" in update:
            doc["observaciones"].append(update["$push"]["observaciones"])
        return Result(matched=1)

    def delete_one(self, selector):
        return Result(deleted=int(self.docs.pop(selector["_id"], None) is not None))


class OracleCursor:
    def __init__(self, calls):
        self.calls = calls

    def __enter__(self):
        return self

    def __exit__(self, *args):
        pass

    def callproc(self, name, args=None):
        self.calls.append((name, args))


class OracleConnection:
    def __init__(self, calls):
        self.calls = calls

    def __enter__(self):
        return self

    def __exit__(self, *args):
        pass

    def cursor(self):
        return OracleCursor(self.calls)

    def commit(self):
        pass

    def rollback(self):
        pass


def query(sql, binds=None):
    if "FROM evento e JOIN lugar l" in sql:
        return [EVENTO] if not binds or binds["id"] == EVENTO["id_evento"] else []
    if "FROM boleto b JOIN categoria_boleto" in sql or "FROM cierre_categoria cc JOIN" in sql:
        return [CATEGORIA]
    if "WHERE c.id_evento=:id" in sql:
        return [CIERRE] if binds["id"] == 600 else []
    if "WHERE c.estado='OBSERVADO'" in sql:
        return [CIERRE]
    if "FROM cierre_evento c JOIN evento e" in sql:
        return [CIERRE]
    return []


class WebRoutesTest(unittest.TestCase):
    def setUp(self):
        self.collection = MemoryCollection()
        self.calls = []
        self.patches = [
            patch.object(module, "query", side_effect=query),
            patch.object(module, "collection", return_value=self.collection),
            patch.object(module, "oracle", side_effect=lambda: OracleConnection(self.calls)),
        ]
        for item in self.patches:
            item.start()
            self.addCleanup(item.stop)
        module.app.config["TESTING"] = True
        self.client = module.app.test_client()

    def test_sections_and_closing_procedures(self):
        for path in ("/", "/cierres", "/incidencias"):
            self.assertEqual(self.client.get(path).status_code, 200)
        self.client.post("/cierres/ejecutar", data={"mode": "individual", "id_evento": "600"})
        self.client.post("/cierres/ejecutar", data={"mode": "masivo"})
        self.assertEqual(self.calls, [
            ("SP_CERRAR_EVENTO", [600]),
            ("SP_CERRAR_PENDIENTES", None),
        ])

    def test_crud_does_not_call_oracle_procedures(self):
        self.client.post("/incidencias", data={"id_evento": "600"})
        self.assertEqual(self.collection.docs[600]["estado_administrativo"], "PENDIENTE")
        self.client.post("/incidencias/600/actualizar", data={
            "responsable": "Ana", "estado_administrativo": "EN_REVISION"
        })
        self.client.post("/incidencias/600/observaciones", data={"observacion": "Revisar aforo"})
        self.assertEqual(self.collection.docs[600]["responsable"], "Ana")
        self.assertEqual(len(self.collection.docs[600]["observaciones"]), 1)
        self.assertEqual(self.client.get("/incidencias").status_code, 200)
        self.client.post("/incidencias/600/eliminar")
        self.assertNotIn(600, self.collection.docs)
        self.assertEqual(self.calls, [])

    def test_cannot_create_without_observed_oracle_closing(self):
        self.client.post("/incidencias", data={"id_evento": "1000"})
        self.assertEqual(self.collection.docs, {})

    def test_catalog_opens_event_and_follows_incident_actions(self):
        catalog = self.client.get("/").get_data(as_text=True)
        self.assertIn('href="/eventos/600"', catalog)
        self.assertIn('data-group="review"', catalog)
        self.assertIn("75.000.000", catalog)
        detail = self.client.get("/eventos/600").get_data(as_text=True)
        self.assertIn("Entradas vendidas superan la capacidad", detail)
        sales = self.client.get("/eventos/600?vista=ventas").get_data(as_text=True)
        self.assertIn("General", sales)
        self.assertIn("42.000.000", sales)

        response = self.client.post("/incidencias", data={
            "id_evento": "600", "desde_evento": "1",
        }, follow_redirects=True)
        self.assertEqual(response.request.path, "/eventos/600")
        self.assertIn(b"Abrir ficha", response.data)
        self.assertIn(b"OBSERVADO", response.data)
        self.assertEqual(self.calls, [])


if __name__ == "__main__":
    unittest.main()

"""Panel administrativo académico de Karetas. Oracle conserva el cierre comercial."""
import os
from datetime import datetime, timezone
from functools import lru_cache
from pathlib import Path

import oracledb
from flask import Flask, flash, redirect, render_template, request, url_for
from pymongo import MongoClient
from pymongo.errors import DuplicateKeyError, PyMongoError


def load_local_env():
    """Carga web/.env si existe; las variables ya definidas tienen prioridad."""
    path = Path(__file__).with_name(".env")
    if not path.exists():
        return
    allowed = {
        "ORACLE_USER", "ORACLE_PASSWORD", "ORACLE_DSN",
        "MONGO_URI", "MONGO_DB", "FLASK_SECRET_KEY",
    }
    for line in path.read_text(encoding="utf-8").splitlines():
        key, separator, value = line.strip().partition("=")
        if separator and key in allowed:
            os.environ.setdefault(key, value.strip())


load_local_env()

app = Flask(__name__)
app.secret_key = os.getenv("FLASK_SECRET_KEY", "solo-desarrollo-local")


def oracle():
    required = ("ORACLE_USER", "ORACLE_PASSWORD", "ORACLE_DSN")
    missing = [name for name in required if not os.getenv(name)]
    if missing:
        raise RuntimeError("Falta configuración Oracle: " + ", ".join(missing))
    return oracledb.connect(
        user=os.environ["ORACLE_USER"],
        password=os.environ["ORACLE_PASSWORD"],
        dsn=os.environ["ORACLE_DSN"],
    )


@lru_cache(maxsize=1)
def mongo_client(uri):
    client = MongoClient(uri, serverSelectionTimeoutMS=5000)
    client.admin.command("ping")
    return client


def collection():
    if not os.getenv("MONGO_URI") or not os.getenv("MONGO_DB"):
        raise RuntimeError("Falta configuración MongoDB: MONGO_URI o MONGO_DB")
    client = mongo_client(os.environ["MONGO_URI"])
    return client[os.environ["MONGO_DB"]]["incidencias_cierre"]


def rows(cursor):
    names = [column[0].lower() for column in cursor.description]
    return [dict(zip(names, row)) for row in cursor]


def query(sql, binds=None):
    with oracle() as connection:
        with connection.cursor() as cursor:
            cursor.execute(sql, binds or {})
            return rows(cursor)


def closure(event_id):
    result = query(
        """SELECT c.id_evento, e.nombre_evento, c.estado, c.total_vendido,
                  c.monto_ventas, c.total_categorias, c.motivo, c.fecha_proceso
             FROM cierre_evento c JOIN evento e ON e.id_evento=c.id_evento
            WHERE c.id_evento=:id""",
        {"id": event_id},
    )
    return result[0] if result else None


def event_id_from_form():
    try:
        event_id = int(request.form["id_evento"])
    except (KeyError, ValueError):
        raise ValueError("Selecciona un evento válido") from None
    if event_id <= 0:
        raise ValueError("Selecciona un evento válido")
    return event_id


def friendly_error(exc):
    if isinstance(exc, oracledb.Error):
        detail = str(exc)
        if "ORA-20010" in detail:
            return "Oracle: el evento no existe."
        if "ORA-20011" in detail:
            return "Oracle: el evento todavía no ha finalizado."
        return "Oracle: " + detail
    if isinstance(exc, PyMongoError):
        return "MongoDB Atlas: " + str(exc)
    return str(exc)


@app.get("/")
def events():
    try:
        events = query(
            """SELECT e.id_evento, e.nombre_evento, e.artista_principal,
                      e.fecha, l.nombre_lugar, l.ciudad, l.capacidad,
                      NVL(v.entradas,0) entradas_vendidas,
                      NVL(v.ingresos,0) ingresos_registrados,
                      c.estado estado_comercial
                 FROM evento e JOIN lugar l ON l.id_lugar=e.id_lugar
                 LEFT JOIN (
                     SELECT b.id_evento, SUM(d.cantidad) entradas,
                            SUM(d.cantidad*d.precio) ingresos
                       FROM detalleventa d JOIN boleto b ON b.id_boleto=d.id_boleto
                      GROUP BY b.id_evento
                 ) v ON v.id_evento=e.id_evento
                 LEFT JOIN cierre_evento c ON c.id_evento=e.id_evento
                ORDER BY e.fecha DESC"""
        )
    except (oracledb.Error, RuntimeError) as exc:
        events = []
        flash(friendly_error(exc), "error")
    return render_template("events.html", events=events, section="events")


@app.get("/cierres")
def closings():
    try:
        closings = query(
            """SELECT c.id_evento, e.nombre_evento, c.estado, c.total_vendido,
                      c.monto_ventas, c.total_categorias, c.motivo, c.fecha_proceso
                 FROM cierre_evento c JOIN evento e ON e.id_evento=c.id_evento
                ORDER BY c.id_evento"""
        )
        categories = query(
            """SELECT cc.id_evento, cb.nombre_categoria, cc.cantidad, cc.monto
                 FROM cierre_categoria cc JOIN categoria_boleto cb
                   ON cb.id_categoria=cc.id_categoria
                ORDER BY cc.id_evento, cc.id_categoria"""
        )
        by_event = {}
        for row in categories:
            by_event.setdefault(row["id_evento"], []).append(row)
    except (oracledb.Error, RuntimeError) as exc:
        closings, by_event = [], {}
        flash(friendly_error(exc), "error")
    return render_template("closings.html", closings=closings, by_event=by_event,
                           section="closings")


@app.post("/cierres/ejecutar")
def run_closing():
    try:
        mode = request.form.get("mode")
        if mode not in ("individual", "masivo"):
            raise ValueError("Selecciona un modo de cierre válido")
        event_id = event_id_from_form() if mode == "individual" else None
        with oracle() as connection:
            try:
                with connection.cursor() as cursor:
                    if mode == "individual":
                        cursor.callproc("SP_CERRAR_EVENTO", [event_id])
                    else:
                        cursor.callproc("SP_CERRAR_PENDIENTES")
                connection.commit()
            except Exception:
                connection.rollback()
                raise
        flash("Cierre ejecutado por PL/SQL en Oracle.", "ok")
    except (ValueError, RuntimeError, oracledb.Error) as exc:
        flash(friendly_error(exc), "error")
    return redirect(url_for("closings"))


@app.get("/incidencias")
def incidents():
    try:
        observed = query(
            """SELECT c.id_evento, e.nombre_evento, c.estado, c.motivo
                 FROM cierre_evento c JOIN evento e ON e.id_evento=c.id_evento
                WHERE c.estado='OBSERVADO' ORDER BY c.id_evento"""
        )
        docs = list(collection().find().sort("_id", 1))
        official = {row["id_evento"]: row for row in query(
            """SELECT c.id_evento, e.nombre_evento, c.estado, c.motivo
                 FROM cierre_evento c JOIN evento e ON e.id_evento=c.id_evento"""
        )}
        for doc in docs:
            doc["oracle"] = official.get(doc["_id"])
    except (oracledb.Error, PyMongoError, RuntimeError) as exc:
        observed, docs = [], []
        flash(friendly_error(exc), "error")
    return render_template("incidents.html", observed=observed, docs=docs,
                           section="incidents")


@app.post("/incidencias")
def create_incident():
    try:
        event_id = event_id_from_form()
        current = closure(event_id)
        if not current or current["estado"] != "OBSERVADO":
            raise ValueError("La ficha requiere un cierre OBSERVADO real en Oracle.")
        collection().insert_one({
            "_id": event_id,
            "estado_administrativo": "PENDIENTE",
            "responsable": "",
            "observaciones": [],
            "creado_en": datetime.now(timezone.utc),
        })
        flash("Ficha creada en MongoDB Atlas.", "ok")
    except DuplicateKeyError:
        flash("Ya existe una ficha para ese cierre.", "error")
    except (ValueError, RuntimeError, oracledb.Error, PyMongoError) as exc:
        flash(friendly_error(exc), "error")
    return redirect(url_for("incidents"))


@app.post("/incidencias/<int:event_id>/actualizar")
def update_incident(event_id):
    try:
        status = request.form.get("estado_administrativo", "")
        if status not in ("PENDIENTE", "EN_REVISION", "RESUELTA"):
            raise ValueError("Estado administrativo inválido.")
        responsible = request.form.get("responsable", "").strip()
        if len(responsible) > 100:
            raise ValueError("El responsable no puede superar 100 caracteres.")
        result = collection().update_one(
            {"_id": event_id},
            {"$set": {"estado_administrativo": status, "responsable": responsible}},
        )
        if not result.matched_count:
            raise ValueError("La ficha no existe.")
        flash("Seguimiento actualizado en MongoDB Atlas.", "ok")
    except (ValueError, RuntimeError, PyMongoError) as exc:
        flash(friendly_error(exc), "error")
    return redirect(url_for("incidents"))


@app.post("/incidencias/<int:event_id>/observaciones")
def add_note(event_id):
    try:
        note = request.form.get("observacion", "").strip()
        if not note or len(note) > 500:
            raise ValueError("La observación debe tener entre 1 y 500 caracteres.")
        result = collection().update_one(
            {"_id": event_id},
            {"$push": {"observaciones": {
                "texto": note, "fecha": datetime.now(timezone.utc)
            }}},
        )
        if not result.matched_count:
            raise ValueError("La ficha no existe.")
        flash("Observación agregada.", "ok")
    except (ValueError, RuntimeError, PyMongoError) as exc:
        flash(friendly_error(exc), "error")
    return redirect(url_for("incidents"))


@app.post("/incidencias/<int:event_id>/eliminar")
def delete_incident(event_id):
    try:
        result = collection().delete_one({"_id": event_id})
        if not result.deleted_count:
            raise ValueError("La ficha no existe.")
        flash("Ficha eliminada de MongoDB Atlas.", "ok")
    except (ValueError, RuntimeError, PyMongoError) as exc:
        flash(friendly_error(exc), "error")
    return redirect(url_for("incidents"))


if __name__ == "__main__":
    app.run(debug=False)

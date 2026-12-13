"""Comprueba las conexiones reales sin modificar datos."""
import sys

import oracledb
from pymongo.errors import PyMongoError

from app import collection, oracle

OBJECTS = (
    "PKG_CIERRE_EVENTOS", "SP_CERRAR_EVENTO", "SP_CERRAR_PENDIENTES",
    "FN_MONTO_EVENTO", "FN_PENDIENTES", "TRG_DETALLEVENTA_FILA",
    "TRG_DETALLEVENTA_AUDITORIA",
)


def main():
    errors = []
    try:
        with oracle() as connection:
            with connection.cursor() as cursor:
                cursor.execute("SELECT COUNT(*) FROM evento")
                print("Oracle conectado. Eventos:", cursor.fetchone()[0])
                cursor.execute("SELECT COUNT(*) FROM cierre_evento")
                print("Cierres comerciales:", cursor.fetchone()[0])
                cursor.execute(
                    "SELECT object_name, object_type, status FROM user_objects "
                    "WHERE object_name IN (" + ",".join(":b" + str(i) for i in range(len(OBJECTS))) + ") "
                    "ORDER BY object_name, object_type",
                    {"b" + str(i): name for i, name in enumerate(OBJECTS)},
                )
                found = set()
                for name, kind, status in cursor:
                    found.add(name)
                    print("Oracle:", kind, name, status)
                    if status != "VALID":
                        errors.append(name + " está " + status)
                for name in OBJECTS:
                    if name not in found:
                        errors.append(name + " no existe")
    except (oracledb.Error, RuntimeError) as exc:
        errors.append("Oracle: " + str(exc))
    try:
        print("MongoDB Atlas conectado. Fichas:", collection().count_documents({}))
    except (PyMongoError, RuntimeError) as exc:
        errors.append("MongoDB Atlas: " + str(exc))
    if errors:
        print("\nPendiente:")
        for error in errors:
            print("-", error)
        return 1
    print("\nConexiones y objetos disponibles. Ejecuta ahora la demostración funcional.")
    return 0


if __name__ == "__main__":
    sys.exit(main())

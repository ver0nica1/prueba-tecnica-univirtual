"""Crea la base de datos SQLite y carga en ella los CSV de la carpeta data."""

import csv
import sqlite3
from pathlib import Path

RAIZ = Path(__file__).parent.parent
BASE_DE_DATOS = RAIZ / "univirtual.db"

# matriculas va de última porque hace referencia a las otras dos tablas.
TABLAS = ["cursos", "estudiantes", "matriculas"]


def leer_csv(tabla):
    """Devuelve los nombres de las columnas y las filas de un CSV."""
    with open(RAIZ / "data" / f"{tabla}.csv", encoding="utf-8", newline="") as archivo:
        lector = csv.reader(archivo)
        columnas = next(lector)
        filas = []
        for fila in lector:
            # Las celdas vacías se guardan como NULL (None en Python).
            for i in range(len(fila)):
                if fila[i] == "":
                    fila[i] = None
            filas.append(fila)
    return columnas, filas


def cargar_tabla(conexion, tabla):
    """Inserta en la tabla todas las filas de su CSV."""
    columnas, filas = leer_csv(tabla)
    nombres = ", ".join(columnas)
    marcadores = ", ".join(["?"] * len(columnas))  # un ? por columna
    for fila in filas:
        conexion.execute(f"INSERT INTO {tabla} ({nombres}) VALUES ({marcadores})", fila)
    print(f"{tabla}: {len(filas)} filas")


def main():
    conexion = sqlite3.connect(BASE_DE_DATOS)
    conexion.execute("PRAGMA foreign_keys = ON")  # SQLite no valida las referencias por defecto
    conexion.executescript((RAIZ / "sql" / "schema.sql").read_text(encoding="utf-8"))

    for tabla in TABLAS:
        cargar_tabla(conexion, tabla)

    conexion.commit()
    conexion.close()


if __name__ == "__main__":
    main()

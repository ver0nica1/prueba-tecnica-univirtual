"""Ejecuta las consultas de la carpeta sql y guarda sus resultados."""

import csv
import json
import sqlite3
from pathlib import Path

RAIZ = Path(__file__).parent.parent
BASE_DE_DATOS = RAIZ / "univirtual.db"

# La consulta d tiene varias partes; sus resultados se explican en <resultados/d_calidad_datos.md>.
CONSULTAS = ["a_inactivos", "b_resumen_cursos", "c_cursos_en_riesgo"]


def ejecutar_consulta(conexion, nombre):
    """Ejecuta sql/<nombre>.sql y devuelve los nombres de las columnas y las filas."""
    sql = (RAIZ / "sql" / f"{nombre}.sql").read_text(encoding="utf-8")
    cursor = conexion.execute(sql)
    columnas = []
    for descripcion in cursor.description:
        columnas.append(descripcion[0])  # descripcion[0] es el nombre de la columna
    filas = cursor.fetchall()
    return columnas, filas


def guardar_csv(nombre, columnas, filas):
    """Guarda el resultado en resultados/<nombre>.csv."""
    ruta = RAIZ / "resultados" / f"{nombre}.csv"
    # utf-8-sig hace que Excel muestre bien las tildes.
    with open(ruta, "w", encoding="utf-8-sig", newline="") as archivo:
        escritor = csv.writer(archivo)
        escritor.writerow(columnas)
        escritor.writerows(filas)
    print(f"resultados/{nombre}.csv: {len(filas)} filas")


def guardar_json(columnas, filas):
    """Guarda el resultado de la consulta a en docs/datos.json para la página web."""
    registros = []
    for fila in filas:
        # Convierte cada fila en un diccionario
        registro = {}
        for i in range(len(columnas)):
            registro[columnas[i]] = fila[i]
        registros.append(registro)

    with open(RAIZ / "docs" / "datos.json", "w", encoding="utf-8") as archivo:
        json.dump(registros, archivo, ensure_ascii=False, indent=2)
    print(f"docs/datos.json: {len(registros)} registros")


def main():
    (RAIZ / "resultados").mkdir(exist_ok=True)
    (RAIZ / "docs").mkdir(exist_ok=True)

    conexion = sqlite3.connect(BASE_DE_DATOS)
    for nombre in CONSULTAS:
        columnas, filas = ejecutar_consulta(conexion, nombre)
        guardar_csv(nombre, columnas, filas)
        if nombre == "a_inactivos":
            guardar_json(columnas, filas)
    conexion.close()


if __name__ == "__main__":
    main()

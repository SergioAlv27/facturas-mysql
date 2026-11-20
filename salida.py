"""Escritura de los archivos de salida y resumen por pantalla."""


def escribir_sql(archivo_sql, inserts):
    """Escribe todos los INSERT en el archivo .sql dentro de una transacción."""
    with open(archivo_sql, "w", encoding="utf-8") as f:
        f.write("USE supermercado_db;\n\n")
        f.write("START TRANSACTION;\n\n")
        f.write("\n".join(inserts))
        f.write("\n\nCOMMIT;\n")


def escribir_log(archivo_log, errores):
    """Escribe en el log las facturas que no se han podido procesar."""
    with open(archivo_log, "w", encoding="utf-8") as f:
        for error in errores:
            f.write(error + "\n")


def mostrar_resumen(correctas, errores, vistos, archivo_sql):
    """Muestra por pantalla el resultado del proceso."""
    print("Facturas procesadas:", correctas)
    print("Facturas con error:", len(errores))
    for error in errores:
        print("   ERROR ->", error)
    print("Empleados distintos:", len(vistos["empleados"]))
    print("Productos distintos:", len(vistos["productos"]))
    print("Archivo generado:", archivo_sql)

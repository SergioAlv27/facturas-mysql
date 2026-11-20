"""
build_insert_from_tickets.py
Lee las facturas .txt de una carpeta y genera InsertUnderlineTicket.sql

Uso: python build_insert_from_tickets.py facturas/
"""
import os
import sys

from parser_ticket import parse_ticket
from generador_sql import inserts_de_ticket
from salida import escribir_sql, escribir_log, mostrar_resumen


def generar_sql_para_carpeta(carpeta, archivo_sql, archivo_log):
    """Lee todas las facturas de la carpeta y genera el .sql y el log."""
    vistos = {"sucursales": {}, "empleados": set(), "productos": {}, "tickets": set()}
    inserts = []
    errores = []
    correctas = 0

    for nombre in sorted(os.listdir(carpeta)):
        if not nombre.endswith(".txt"):
            continue

        # Si la factura falla, va al log y seguimos con la siguiente
        try:
            ticket = parse_ticket(os.path.join(carpeta, nombre))
        except Exception as e:
            errores.append(nombre + ": " + str(e))
            continue

        # Mismo número de ticket dos veces = duplicado
        if ticket["num_ticket"] in vistos["tickets"]:
            errores.append(nombre + ": ticket " + ticket["num_ticket"] + " repetido")
            continue
        vistos["tickets"].add(ticket["num_ticket"])

        inserts.append("-- " + nombre)
        inserts.extend(inserts_de_ticket(ticket, vistos))
        inserts.append("")
        correctas += 1

    escribir_sql(archivo_sql, inserts)
    escribir_log(archivo_log, errores)
    mostrar_resumen(correctas, errores, vistos, archivo_sql)


def main():
    """Comprueba la carpeta que llega por la terminal y lanza el proceso."""
    if len(sys.argv) != 2:
        print("Uso: python build_insert_from_tickets.py facturas/")
        sys.exit(1)

    carpeta = sys.argv[1]
    if not os.path.isdir(carpeta):
        print("ERROR: la carpeta", carpeta, "no existe")
        sys.exit(1)

    generar_sql_para_carpeta(carpeta, "InsertUnderlineTicket.sql", "errores.log")


if __name__ == "__main__":
    main()

"""Lectura de facturas: convierte un .txt en un diccionario."""
import re


def leer_lineas(ruta_archivo):
    """Abre el archivo y devuelve una lista con sus líneas sin espacios."""
    with open(ruta_archivo, encoding="utf-8") as archivo:
        lineas = [linea.strip() for linea in archivo.readlines()]

    if "".join(lineas) == "":
        raise ValueError("el archivo está vacío")
    if len(lineas) < 10:
        raise ValueError("formato incorrecto, el archivo es demasiado corto para ser una factura")
    return lineas

def buscar(patron, linea):
    """Busca un patrón en la línea. Si no lo encuentra, da error."""
    resultado = re.search(patron, linea)
    if resultado is None:
        raise ValueError("formato incorrecto en la línea: " + linea)
    return resultado


def leer_producto(linea):
    """Convierte una línea de producto en un diccionario."""
    r = buscar(r"^([\d.]+)\s+(.+?)\s{2,}([\d.]+) €", linea)
    return {
        "cantidad": float(r.group(1)),
        "descripcion": r.group(2),
        "importe": float(r.group(3)),
    }


def leer_dato(ticket, linea):
    """Mira qué dato hay en la línea y lo guarda en el ticket."""
    if linea.startswith("CIF:"):
        r = buscar(r"CIF: (\S+)\s+Tel: (\S+)", linea)
        ticket["cif"] = r.group(1)
        ticket["telefono"] = r.group(2)

    elif linea.startswith("Fecha:"):
        r = buscar(r"(\d{2})/(\d{2})/(\d{4})\s+Hora: (\d{2}:\d{2})", linea)
        ticket["fecha"] = r.group(3) + "-" + r.group(2) + "-" + r.group(1)
        ticket["hora"] = r.group(4)

    elif linea.startswith("Cajero:"):
        r = buscar(r"Cajero: (\d+) - (.+)", linea)
        ticket["cajero_codigo"] = r.group(1)
        ticket["cajero_nombre"] = r.group(2)

    elif linea.startswith("Ticket:"):
        ticket["num_ticket"] = buscar(r"Ticket: (\d+)", linea).group(1)

    elif linea.startswith("SUBTOTAL"):
        ticket["subtotal"] = float(buscar(r"([\d.]+) €", linea).group(1))

    elif linea.startswith("IVA"):
        r = buscar(r"\((\d+)%\)\s+([\d.]+) €", linea)
        ticket["iva_porcentaje"] = float(r.group(1))
        ticket["iva_importe"] = float(r.group(2))

    elif linea.startswith("TOTAL A PAGAR"):
        ticket["total"] = float(buscar(r"([\d.]+) €", linea).group(1))

    elif linea.startswith("FORMA DE PAGO:"):
        ticket["forma_pago"] = linea.replace("FORMA DE PAGO:", "").strip()

    elif linea.startswith("Autorización:"):
        ticket["autorizacion"] = linea.replace("Autorización:", "").strip()


def validar_ticket(ticket):
    """Comprueba que el ticket tiene todos los datos obligatorios."""
    obligatorios = ["cif", "fecha", "cajero_codigo", "num_ticket",
                    "subtotal", "iva_importe", "total", "forma_pago"]
    for campo in obligatorios:
        if campo not in ticket:
            raise ValueError("falta el dato: " + campo)

    if len(ticket["productos"]) == 0:
        raise ValueError("la factura no tiene productos")


def parse_ticket(ruta_archivo):
    """Lee una factura y devuelve un diccionario con todos sus datos."""
    lineas = leer_lineas(ruta_archivo)

    ticket = {
        "sucursal_nombre": lineas[0],
        "sucursal_direccion": lineas[1],
        "productos": [],
        "autorizacion": None,
    }

    leyendo_productos = False
    for linea in lineas:
        if linea.startswith("CANT"):
            leyendo_productos = True
        elif linea.startswith("---"):
            if ticket["productos"]:
                leyendo_productos = False
        elif leyendo_productos:
            ticket["productos"].append(leer_producto(linea))
        else:
            leer_dato(ticket, linea)

    validar_ticket(ticket)
    return ticket

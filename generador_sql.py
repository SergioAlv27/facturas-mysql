"""Generación de las sentencias INSERT sin repetir datos."""


class SQL(str):
    """Texto que se escribe tal cual en el INSERT (por ejemplo, una subconsulta)."""


def texto_sql(valor):
    """Convierte un valor de Python a SQL (None -> NULL, texto entre comillas)."""
    if isinstance(valor, SQL):
        return valor
    if valor is None:
        return "NULL"
    if isinstance(valor, str):
        return "'" + valor.replace("'", "''") + "'"
    return str(valor)


def crear_insert(tabla, datos):
    """Crea un INSERT a partir del nombre de la tabla y un diccionario columna -> valor.
    Usa INSERT IGNORE: si el registro ya existe en la base de datos, MySQL lo salta sin error."""
    columnas = ", ".join(datos.keys())
    valores = ", ".join(texto_sql(v) for v in datos.values())
    return "INSERT IGNORE INTO " + tabla + " (" + columnas + ") VALUES (" + valores + ");"


def insert_sucursal(t, vistos):
    """INSERT de la sucursal, solo la primera vez que aparece."""
    if t["cif"] in vistos["sucursales"]:
        return []
    vistos["sucursales"][t["cif"]] = True
    return [crear_insert("sucursal", {
        "nombre": t["sucursal_nombre"],
        "direccion": t["sucursal_direccion"],
        "cif": t["cif"],
        "telefono": t["telefono"],
    })]


def insert_empleado(t, vistos):
    """INSERT del empleado, solo la primera vez que aparece."""
    if t["cajero_codigo"] in vistos["empleados"]:
        return []
    vistos["empleados"].add(t["cajero_codigo"])
    return [crear_insert("empleado", {
        "codigo_empleado": t["cajero_codigo"],
        "nombre": t["cajero_nombre"],
    })]


def insert_productos(t, vistos):
    """INSERT de los productos que todavía no se han insertado."""
    inserts = []
    for p in t["productos"]:
        if p["descripcion"] not in vistos["productos"]:
            vistos["productos"][p["descripcion"]] = True
            inserts.append(crear_insert("producto", {
                "descripcion": p["descripcion"],
            }))
    return inserts


def insert_ticket(t, vistos):
    """INSERT de la cabecera del ticket."""
    return [crear_insert("ticket", {
        "num_ticket": t["num_ticket"],
        "fecha": t["fecha"],
        "hora": t["hora"],
        "id_sucursal": SQL("(SELECT id_sucursal FROM sucursal WHERE cif = " + texto_sql(t["cif"]) + ")"),
        "codigo_empleado": t["cajero_codigo"],
        "subtotal": t["subtotal"],
        "iva_porcentaje": t["iva_porcentaje"],
        "iva_importe": t["iva_importe"],
        "total": t["total"],
    })]


def insert_lineas(t, vistos):
    """INSERT de cada producto vendido en el ticket."""
    inserts = []
    for p in t["productos"]:
        inserts.append(crear_insert("ticket_linea", {
            "num_ticket": t["num_ticket"],
            "id_producto": SQL("(SELECT id_producto FROM producto WHERE descripcion = "
                               + texto_sql(p["descripcion"]) + ")"),
            "cantidad": p["cantidad"],
            "importe": p["importe"],
        }))
    return inserts


def insert_pago(t):
    """INSERT del pago del ticket."""
    return [crear_insert("pago", {
        "num_ticket": t["num_ticket"],
        "forma_pago": t["forma_pago"],
        "autorizacion": t["autorizacion"],
        "importe": t["total"],
    })]


def inserts_de_ticket(t, vistos):
    """Devuelve todos los INSERT de un ticket en el orden correcto."""
    return (insert_sucursal(t, vistos)
            + insert_empleado(t, vistos)
            + insert_productos(t, vistos)
            + insert_ticket(t, vistos)
            + insert_lineas(t, vistos)
            + insert_pago(t))
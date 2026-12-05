"""Microservicio de una operación de la calculadora.

Recibe GET /calcular?a=<número>&b=<número> y responde en JSON.
La operación concreta llega por la variable de entorno OPERACION.
"""
import json
import os
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import parse_qs, urlparse

OPERACION = os.environ.get("OPERACION", "suma")
NOMBRE = os.environ.get("NOMBRE", "servicio")

OPERACIONES = {
    "suma": lambda a, b: a + b,
    "resta": lambda a, b: a - b,
    "multiplicacion": lambda a, b: a * b,
    "division": lambda a, b: a / b,
    "potencia": lambda a, b: a ** b,
}


def limpio(numero):
    """Devuelve 5 en vez de 5.0 cuando el número es entero."""
    return int(numero) if isinstance(numero, float) and numero.is_integer() else numero


class Manejador(BaseHTTPRequestHandler):
    def responder(self, codigo, datos):
        cuerpo = json.dumps(datos, ensure_ascii=False).encode("utf-8")
        self.send_response(codigo)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(cuerpo)))
        self.end_headers()
        self.wfile.write(cuerpo)

    def do_GET(self):
        if OPERACION not in OPERACIONES:
            return self.responder(500, {"error": f"Operación desconocida: {OPERACION}"})

        parametros = parse_qs(urlparse(self.path).query)
        try:
            a = float(parametros["a"][0])
            b = float(parametros["b"][0])
        except (KeyError, ValueError):
            return self.responder(400, {"error": "Los parámetros a y b son obligatorios y deben ser números"})

        try:
            resultado = OPERACIONES[OPERACION](a, b)
        except ZeroDivisionError:
            return self.responder(400, {"error": "No se puede dividir entre cero"})
        except (OverflowError, ValueError) as e:
            return self.responder(400, {"error": f"No se puede calcular: {e}"})

        self.responder(200, {
            "operacion": OPERACION,
            "a": limpio(a),
            "b": limpio(b),
            "resultado": limpio(resultado),
            "servicio": NOMBRE,
        })

    def log_message(self, formato, *args):
        print(f"[{NOMBRE}] " + formato % args, flush=True)


def handler(event, context):
    """Punto de entrada en AWS Lambda: lo invoca el API Gateway.

    Hace lo mismo que do_GET, pero sin servidor HTTP: recibe la petición
    como un diccionario (event) y devuelve la respuesta como otro.
    """
    def responder(codigo, datos):
        return {
            "statusCode": codigo,
            "headers": {"Content-Type": "application/json; charset=utf-8"},
            "body": json.dumps(datos, ensure_ascii=False),
        }

    parametros = event.get("queryStringParameters") or {}
    try:
        a = float(parametros["a"])
        b = float(parametros["b"])
    except (KeyError, ValueError):
        return responder(400, {"error": "Los parámetros a y b son obligatorios y deben ser números"})

    try:
        resultado = OPERACIONES[OPERACION](a, b)
    except ZeroDivisionError:
        return responder(400, {"error": "No se puede dividir entre cero"})
    except (OverflowError, ValueError) as e:
        return responder(400, {"error": f"No se puede calcular: {e}"})

    return responder(200, {
        "operacion": OPERACION,
        "a": limpio(a),
        "b": limpio(b),
        "resultado": limpio(resultado),
        "servicio": NOMBRE,
    })


# Punto de entrada en Docker: levanta un servidor HTTP propio.
if __name__ == "__main__":
    print(f"[{NOMBRE}] Servicio '{OPERACION}' escuchando en el puerto 8000", flush=True)
    HTTPServer(("0.0.0.0", 8000), Manejador).serve_forever()

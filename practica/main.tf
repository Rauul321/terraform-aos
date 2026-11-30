# Red privada: los servicios solo se ven entre sí y con el gateway.
resource "docker_network" "calc" {
  name = "calc-net"
}

resource "docker_image" "python" {
  name         = "python:3.13-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# Un microservicio por cada operación del mapa.
module "operacion" {
  source   = "./modules/operacion"
  for_each = var.operaciones

  operacion = each.key
  red       = docker_network.calc.name
  imagen_id = docker_image.python.image_id
}

# API Gateway: único punto de entrada.
# Sirve la página de la calculadora y enruta /api/<operación> a cada servicio.
resource "docker_container" "gateway" {
  name  = "calc-gateway"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.puerto
  }

  networks_advanced {
    name = docker_network.calc.name
  }

  # Rutas del gateway, generadas a partir de los servicios desplegados.
  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/gateway.conf.tftpl", {
      servicios = { for op, s in module.operacion : op => s.nombre }
    })
  }

  # Página de la calculadora: un botón por operación.
  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = templatefile("${path.module}/index.html.tftpl", { operaciones = var.operaciones })
  }
}

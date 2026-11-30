# Red privada: los servicios solo son accesibles a través del gateway.
resource "docker_network" "aos" {
  name = "aos-net"
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# Un módulo, tantas instancias como entradas tenga el mapa.
module "servicio" {
  source   = "./modules/servicio"
  for_each = var.servicios

  nombre    = "servicio-${each.key}"
  mensaje   = each.value
  red       = docker_network.aos.name
  imagen_id = docker_image.nginx.image_id
}

# Punto de entrada único: enruta /a/, /b/... a cada servicio.
resource "docker_container" "gateway" {
  name  = "gateway"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.puerto
  }

  networks_advanced {
    name = docker_network.aos.name
  }

  # La configuración de nginx se genera a partir de las salidas del módulo.
  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/gateway.conf.tftpl", {
      servicios = { for clave, s in module.servicio : clave => s.nombre }
    })
  }
}

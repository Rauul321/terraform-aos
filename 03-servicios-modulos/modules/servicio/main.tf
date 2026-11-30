# Un servicio mínimo: nginx que responde con su mensaje.
# No publica puertos: solo es accesible dentro de la red, a través del gateway.
resource "docker_container" "this" {
  name  = var.nombre
  image = var.imagen_id

  networks_advanced {
    name = var.red
  }

  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = "<h1>${var.mensaje}</h1>\n<p>Contenedor: ${var.nombre}</p>\n"
  }
}

# Imagen de nginx. keep_locally evita borrarla de tu máquina al hacer destroy.
resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

# Un contenedor que sirve una página generada a partir de una plantilla.
resource "docker_container" "web" {
  name  = "hola-terraform"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.puerto
  }

  # Copia el HTML dentro del contenedor al crearlo.
  upload {
    file    = "/usr/share/nginx/html/index.html"
    content = templatefile("${path.module}/index.html.tftpl", { mensaje = var.mensaje })
  }
}

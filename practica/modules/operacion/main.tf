# Un servicio = un contenedor Python con el script servicio.py.
# No publica puertos: solo se puede llegar a él a través del gateway.
resource "docker_container" "this" {
  name    = "op-${var.operacion}"
  image   = var.imagen_id
  command = ["python", "-u", "/tmp/servicio.py"]

  env = [
    "OPERACION=${var.operacion}",
    "NOMBRE=op-${var.operacion}",
  ]

  networks_advanced {
    name = var.red
  }

  # El código del servicio vive dentro del módulo y se copia al contenedor.
  upload {
    file    = "/tmp/servicio.py"
    content = file("${path.module}/servicio.py")
  }
}

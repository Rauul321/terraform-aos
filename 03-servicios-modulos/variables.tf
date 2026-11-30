variable "docker_host" {
  description = "Conexión con Docker. Windows (Docker Desktop): npipe:////./pipe/docker_engine. Linux/macOS: unix:///var/run/docker.sock"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}

variable "puerto" {
  description = "Puerto del gateway en tu máquina"
  type        = number
  default     = 8090
}

# Cada entrada es un servicio: clave = ruta en el gateway, valor = mensaje que responde.
# Añadir un servicio es añadir una línea.
variable "servicios" {
  type = map(string)
  default = {
    a = "Hola desde el servicio A"
    b = "Hola desde el servicio B"
  }
}

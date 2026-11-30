variable "docker_host" {
  description = "Conexión con Docker. Windows (Docker Desktop): npipe:////./pipe/docker_engine. Linux/macOS: unix:///var/run/docker.sock"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}

variable "puerto" {
  description = "Puerto de tu máquina donde se publica la calculadora"
  type        = number
  default     = 8090
}

# Cada entrada es un microservicio: clave = operación, valor = símbolo del botón.
variable "operaciones" {
  type = map(string)
  default = {
    suma  = "+"
    resta = "−"
    # TODO 2: añade aquí la multiplicación ("×") y la división ("÷").
    # Las claves válidas son: suma, resta, multiplicacion, division, potencia
  }
}

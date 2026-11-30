variable "docker_host" {
  description = "Conexión con Docker. Windows (Docker Desktop): npipe:////./pipe/docker_engine. Linux/macOS: unix:///var/run/docker.sock"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}

variable "puerto" {
  description = "Puerto de tu máquina donde se publica la web"
  type        = number
  default     = 8080
}

variable "mensaje" {
  description = "Texto que muestra la página"
  type        = string
  default     = "¡Hola desde Terraform!"
}

variable "docker_host" {
  description = "Conexión con Docker. Windows (Docker Desktop): npipe:////./pipe/docker_engine. Linux/macOS: unix:///var/run/docker.sock"
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}

variable "puertos" {
  description = "Puerto de WordPress según el workspace (entorno)"
  type        = map(number)
  default = {
    default = 8081
    dev     = 8081
    prod    = 8082
  }
}

# Variables de entrada: los valores configurables del proyecto.
# Se usan en el resto de ficheros como var.<nombre>.
#
# Si una variable tiene "default", ese valor se usa salvo que se indique otro.
# Para cambiarlo sin tocar el código hay varias opciones, de mayor a menor prioridad:
#   - En la línea de comandos:    terraform apply -var="puerto=8085"
#   - En un fichero .tfvars:      terraform apply -var-file="dev.tfvars"
#   - Con variables de entorno:   $env:TF_VAR_puerto = 8085
# Si una variable no tiene "default" y no se le da valor, Terraform lo pide al ejecutar.

variable "docker_host" {
  # Texto de ayuda: aparece en la documentación y cuando Terraform pide el valor.
  description = "Conexión con Docker. Windows (Docker Desktop): npipe:////./pipe/docker_engine. Linux/macOS: unix:///var/run/docker.sock"

  # Tipo de dato. Si el valor recibido no es compatible, Terraform da error antes de crear nada.
  type = string

  # Valor por defecto, pensado para Docker Desktop en Windows.
  default = "npipe:////./pipe/docker_engine"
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

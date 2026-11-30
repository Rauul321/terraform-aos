# Entradas del módulo: su "contrato".
variable "nombre" {
  description = "Nombre del contenedor, que también es su nombre DNS en la red"
  type        = string
}

variable "mensaje" {
  description = "Texto con el que responde el servicio"
  type        = string
}

variable "red" {
  description = "Red Docker a la que se conecta"
  type        = string
}

variable "imagen_id" {
  description = "ID de la imagen nginx que usa"
  type        = string
}

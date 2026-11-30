# Entradas del módulo: su "contrato".

variable "operacion" {
  description = "Operación que implementa este servicio"
  type        = string

  # Si alguien pide una operación que el servicio no sabe hacer,
  # Terraform lo para en el plan, antes de crear nada.
  validation {
    condition     = contains(["suma", "resta", "multiplicacion", "division", "potencia"], var.operacion)
    error_message = "Operación no soportada. Valores válidos: suma, resta, multiplicacion, division, potencia."
  }
}

variable "red" {
  description = "Red Docker a la que se conecta el servicio"
  type        = string
}

variable "imagen_id" {
  description = "ID de la imagen de Python que usa el servicio"
  type        = string
}

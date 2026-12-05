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

variable "api_id" {
  description = "API Gateway a la que el servicio añade su ruta"
  type        = string
}

variable "api_execution_arn" {
  description = "ARN de ejecución de la API, para darle permiso a invocar la función"
  type        = string
}

variable "rol_arn" {
  description = "Rol IAM con el que se ejecuta la función (en AWS Academy, LabRole)"
  type        = string
}

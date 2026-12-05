variable "region" {
  description = "Región de AWS. AWS Academy Learner Lab suele permitir solo us-east-1 y us-west-2"
  type        = string
  default     = "us-east-1"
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

variable "region" {
  description = "Región de AWS. AWS Academy Learner Lab suele permitir solo us-east-1 y us-west-2"
  type        = string
  default     = "us-east-1"
}

variable "tipo_instancia" {
  type    = string
  default = "t3.micro"
}

variable "mensaje" {
  description = "Texto que muestra la página"
  type        = string
  default     = "¡Hola desde Terraform en AWS!"
}

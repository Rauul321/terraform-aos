# El módulo declara QUÉ proveedores necesita, pero no los configura:
# la conexión con AWS la hereda del proyecto que lo usa.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

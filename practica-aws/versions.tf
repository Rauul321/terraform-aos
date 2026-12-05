terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    # Empaqueta el código Python en un .zip para subirlo a Lambda.
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

# Solo la raíz configura el proveedor; los módulos lo heredan.
# Las credenciales NO van aquí: se leen de ~/.aws/credentials (perfil de AWS_PROFILE).
provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Proyecto = "terraform-aos-practica"
    }
  }
}

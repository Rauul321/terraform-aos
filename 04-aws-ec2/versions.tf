terraform {
  required_version = ">= 1.6"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Las credenciales NO van aquí: se leen de ~/.aws/credentials
# o de las variables de entorno AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY y AWS_SESSION_TOKEN.
provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Proyecto = "terraform-aos"
    }
  }
}

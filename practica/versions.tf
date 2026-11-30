terraform {
  required_version = ">= 1.6"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Solo la raíz configura el proveedor; los módulos lo heredan.
provider "docker" {
  host = var.docker_host
}

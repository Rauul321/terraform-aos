# El módulo declara QUÉ proveedor necesita, pero no lo configura:
# la conexión con Docker la hereda del proyecto que lo usa.
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

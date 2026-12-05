# Bloque de configuración del propio Terraform: no crea nada,
# indica qué necesita el proyecto para poder ejecutarse.
terraform {
  # Versión mínima de Terraform (el programa que ejecutas) con la que funciona el proyecto.
  # Si tienes una anterior, init se detiene con un error en lugar de fallar más adelante.
  required_version = ">= 1.6"

  # Plugins (proveedores) que usa el proyecto. Terraform por sí solo no sabe
  # gestionar Docker, AWS ni ninguna otra plataforma: lo hace a través de ellos.
  required_providers {
    # "docker" es el nombre local con el que nos referimos al proveedor en este proyecto.
    docker = {
      # Dirección en el Terraform Registry (registry.terraform.io), con el formato
      # <organización>/<proveedor>. Este no es oficial de HashiCorp, sino de la comunidad.
      source = "kreuzwerker/docker"

      # Versiones admitidas. "~> 3.0" permite cualquier 3.x (3.0, 3.1, 3.9...) pero no la 4.0,
      # que podría traer cambios incompatibles. terraform init descarga la más reciente
      # que cumpla la condición y la fija en .terraform.lock.hcl.
      version = "~> 3.0"
    }
  }
}

# Configuración del proveedor: cómo se conecta con la plataforma que va a gestionar.
# En este caso, con qué motor de Docker debe hablar.
provider "docker" {
  # Dirección del motor de Docker. Se toma de una variable porque cambia según el sistema:
  # en Windows es una tubería con nombre (npipe) y en Linux o macOS, un socket de Unix.
  host = var.docker_host
}

# Cada workspace (dev, prod...) tiene su propio estado.
# Usamos su nombre para que los recursos de cada entorno no choquen.
locals {
  entorno = terraform.workspace
  puerto  = lookup(var.puertos, terraform.workspace, 8081)
}

# Contraseña aleatoria: nunca escrita en el código.
resource "random_password" "db" {
  length  = 20
  special = false
}

resource "docker_network" "red" {
  name = "wp-red-${local.entorno}"
}

# Los datos de MySQL viven en un volumen, separados del contenedor.
resource "docker_volume" "db" {
  name = "wp-db-${local.entorno}"

  # Descomenta para que Terraform se niegue a borrar los datos:
  # lifecycle {
  #   prevent_destroy = true
  # }
}

resource "docker_image" "mysql" {
  name         = "mysql:8.4"
  keep_locally = true
}

resource "docker_image" "wordpress" {
  name         = "wordpress:latest"
  keep_locally = true
}

resource "docker_container" "db" {
  name    = "wp-db-${local.entorno}"
  image   = docker_image.mysql.image_id
  restart = "unless-stopped"

  env = [
    "MYSQL_DATABASE=wordpress",
    "MYSQL_USER=wordpress",
    "MYSQL_PASSWORD=${random_password.db.result}",
    "MYSQL_RANDOM_ROOT_PASSWORD=yes",
  ]

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/mysql"
  }

  networks_advanced {
    name    = docker_network.red.name
    aliases = ["db"]
  }
}

resource "docker_container" "wordpress" {
  name    = "wp-web-${local.entorno}"
  image   = docker_image.wordpress.image_id
  restart = "unless-stopped"

  env = [
    "WORDPRESS_DB_HOST=db:3306",
    "WORDPRESS_DB_NAME=wordpress",
    "WORDPRESS_DB_USER=wordpress",
    "WORDPRESS_DB_PASSWORD=${random_password.db.result}",
  ]

  ports {
    internal = 80
    external = local.puerto
  }

  networks_advanced {
    name = docker_network.red.name
  }

  # Terraform deduce casi todas las dependencias por las referencias.
  # Esta la hacemos explícita: WordPress necesita que la base de datos exista.
  depends_on = [docker_container.db]
}

# Recursos: los objetos de infraestructura que Terraform crea y gestiona.
# Cada uno se declara como resource "<tipo>" "<nombre local>":
#   - El tipo lo define el proveedor (docker_image, docker_container...).
#   - El nombre local solo existe dentro de Terraform y sirve para referenciar el recurso.
# Así, este primer recurso se identifica en el proyecto como docker_image.nginx.

# Imagen de nginx que usará el contenedor. Terraform la descarga si no está en tu equipo.
resource "docker_image" "nginx" {
  # Nombre y etiqueta de la imagen en Docker Hub. Fijar la versión (1.27) en lugar de
  # usar "latest" garantiza que el despliegue sea igual hoy y dentro de un mes.
  name = "nginx:1.27-alpine"

  # Por defecto, terraform destroy borraría también la imagen de tu equipo.
  # Con keep_locally se conserva, para no tener que descargarla de nuevo.
  keep_locally = true
}

# Contenedor que sirve una página generada a partir de una plantilla.
resource "docker_container" "web" {
  # Nombre del contenedor en Docker (el que verás en Docker Desktop).
  name = "hola-terraform"

  # Referencia a un atributo de otro recurso: <tipo>.<nombre>.<atributo>.
  # Gracias a ella, Terraform sabe que la imagen debe existir antes que el contenedor
  # y las crea en ese orden, sin necesidad de indicarlo (dependencia implícita).
  image = docker_image.nginx.image_id

  # Publica el puerto 80 del contenedor (donde escucha nginx) en el puerto
  # var.puerto de tu equipo, de modo que la web es accesible en localhost.
  ports {
    internal = 80
    external = var.puerto
  }

  # Copia un fichero dentro del contenedor al crearlo. En este caso, la página
  # que sirve nginx por defecto.
  upload {
    file = "/usr/share/nginx/html/index.html"

    # templatefile lee la plantilla y sustituye ${mensaje} por el valor de var.mensaje.
    # path.module es la carpeta de este proyecto, para que la ruta funcione
    # independientemente de desde dónde se ejecute Terraform.
    content = templatefile("${path.module}/index.html.tftpl", { mensaje = var.mensaje })
  }

  # Ni el puerto ni los ficheros de upload se pueden cambiar en un contenedor que ya existe.
  # Si se modifican, el plan marca el contenedor con -/+: Terraform lo destruye y lo crea de nuevo.
}

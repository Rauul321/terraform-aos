# Salidas: valores que el proyecto muestra al terminar terraform apply.
# También se pueden consultar después con terraform output (o terraform output url
# para una sola). Sirven para conocer datos que solo se saben tras el despliegue
# y, en los módulos, para pasar información a quien los utiliza.

output "url" {
  description = "Dirección de la web"

  # Interpolación: ${...} inserta el valor de una expresión dentro de un texto.
  value = "http://localhost:${var.puerto}"
}

output "contenedor" {
  # Atributo leído del recurso ya creado: <tipo>.<nombre>.<atributo>.
  value = docker_container.web.name
}

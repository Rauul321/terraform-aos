# Salidas del módulo: lo que expone a quien lo usa.

output "nombre" {
  description = "Nombre del contenedor, que también es su nombre en la red"
  value       = docker_container.this.name
}

# TODO 3a: añade una salida "url_interna" con la dirección del servicio
# dentro de la red Docker, con el formato http://<nombre del contenedor>:8000
# Pista: el nombre del contenedor está en docker_container.this.name

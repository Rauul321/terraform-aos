# Salidas del módulo: lo que expone a quien lo usa.
output "nombre" {
  value = docker_container.this.name
}

# TODO 3a: añade una salida "url_interna" con la dirección del servicio
# dentro de la red Docker, con el formato http://<nombre del contenedor>:80
# Pista: el nombre está en docker_container.this.name

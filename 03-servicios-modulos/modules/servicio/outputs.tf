# Salidas del módulo: lo que expone a quien lo usa.
output "nombre" {
  value = docker_container.this.name
}

output "url_interna" {
  description = "Dirección del servicio dentro de la red Docker"
  value       = "http://${docker_container.this.name}:80"
}

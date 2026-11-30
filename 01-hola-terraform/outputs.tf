output "url" {
  description = "Dirección de la web"
  value       = "http://localhost:${var.puerto}"
}

output "contenedor" {
  value = docker_container.web.name
}

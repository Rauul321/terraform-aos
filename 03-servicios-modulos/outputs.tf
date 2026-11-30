output "gateway" {
  value = "http://localhost:${var.puerto}"
}

output "rutas" {
  value = [for clave in keys(var.servicios) : "http://localhost:${var.puerto}/${clave}/"]
}

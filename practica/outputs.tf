output "calculadora" {
  description = "Abre esta dirección en el navegador"
  value       = "http://localhost:${var.puerto}"
}

output "api" {
  description = "Ejemplos para llamar a cada servicio directamente"
  value       = [for op in keys(var.operaciones) : "http://localhost:${var.puerto}/api/${op}?a=6&b=3"]
}

# TODO 3b: cuando el módulo tenga la salida "url_interna", descomenta esto.
# output "direcciones_internas" {
#   value = { for op, s in module.operacion : op => s.url_interna }
# }

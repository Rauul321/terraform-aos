output "entorno" {
  value = local.entorno
}

output "url" {
  value = "http://localhost:${local.puerto}"
}

# Marcada como sensible: no se muestra en plan ni en apply.
# Para verla: terraform output -raw db_password
output "db_password" {
  value     = random_password.db.result
  sensitive = true
}

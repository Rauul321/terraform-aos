# Salidas del módulo: lo que expone a quien lo usa.

output "nombre" {
  description = "Nombre de la función Lambda"
  value       = aws_lambda_function.this.function_name
}

# TODO 3a: añade una salida "arn" con el identificador de la función en AWS.
# Pista: está en aws_lambda_function.this.arn

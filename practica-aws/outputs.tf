output "calculadora" {
  description = "Abre esta dirección en el navegador"
  value       = aws_apigatewayv2_stage.default.invoke_url
}

output "api" {
  description = "Ejemplos para llamar a cada servicio directamente"
  value       = [for op in keys(var.operaciones) : "${aws_apigatewayv2_stage.default.invoke_url}api/${op}?a=6&b=3"]
}

# TODO 3b: cuando el módulo tenga la salida "arn", descomenta esto.
# output "funciones" {
#   value = { for op, s in module.operacion : op => s.arn }
# }

# Un servicio = una función Lambda con el script servicio.py.
# No tiene URL propia: solo se puede llegar a ella a través del API Gateway.

# El código del servicio vive dentro del módulo y se empaqueta en un .zip.
data "archive_file" "codigo" {
  type        = "zip"
  source_file = "${path.module}/servicio.py"
  output_path = "${path.root}/.build/op-${var.operacion}.zip"
}

resource "aws_lambda_function" "this" {
  function_name    = "calc-op-${var.operacion}"
  role             = var.rol_arn
  runtime          = "python3.13"
  handler          = "servicio.handler"
  filename         = data.archive_file.codigo.output_path
  source_code_hash = data.archive_file.codigo.output_base64sha256

  environment {
    variables = {
      OPERACION = var.operacion
      NOMBRE    = "calc-op-${var.operacion}"
    }
  }
}

# Ruta del gateway hacia esta función (en Docker era un "location" de nginx).
resource "aws_apigatewayv2_integration" "this" {
  api_id                 = var.api_id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.this.invoke_arn
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_route" "this" {
  api_id    = var.api_id
  route_key = "GET /api/${var.operacion}"
  target    = "integrations/${aws_apigatewayv2_integration.this.id}"
}

# Sin este permiso, el gateway no puede invocar la función.
resource "aws_lambda_permission" "this" {
  statement_id  = "PermitirApiGateway"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${var.api_execution_arn}/*/*"
}

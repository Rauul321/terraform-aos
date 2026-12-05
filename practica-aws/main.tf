# En AWS Academy no se pueden crear roles IAM: las Lambdas usan el que ya existe.
data "aws_iam_role" "lab" {
  name = "LabRole"
}

# API Gateway: único punto de entrada (sustituye al contenedor nginx).
# Cada servicio añade su propia ruta /api/<operación>.
resource "aws_apigatewayv2_api" "calc" {
  name          = "calc-api"
  protocol_type = "HTTP"
}

# Publica la API en la raíz de su URL y despliega solo cada cambio de rutas.
resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.calc.id
  name        = "$default"
  auto_deploy = true
}

# Un microservicio (función Lambda) por cada operación del mapa.
module "operacion" {
  source   = "./modules/operacion"
  for_each = var.operaciones

  operacion         = each.key
  api_id            = aws_apigatewayv2_api.calc.id
  api_execution_arn = aws_apigatewayv2_api.calc.execution_arn
  rol_arn           = data.aws_iam_role.lab.arn
}

# ---------------------------------------------------------------------------
# Página de la calculadora: una Lambda más que devuelve el HTML en GET /.
# Al servirla desde la misma API, su fetch("/api/...") sigue funcionando igual.
# ---------------------------------------------------------------------------
data "archive_file" "pagina" {
  type        = "zip"
  output_path = "${path.root}/.build/pagina.zip"

  source {
    filename = "pagina.py"
    content  = <<-EOT
      def handler(event, context):
          with open("index.html", encoding="utf-8") as f:
              return {
                  "statusCode": 200,
                  "headers": {"Content-Type": "text/html; charset=utf-8"},
                  "body": f.read(),
              }
    EOT
  }

  source {
    filename = "index.html"
    content  = templatefile("${path.module}/index.html.tftpl", { operaciones = var.operaciones })
  }
}

resource "aws_lambda_function" "pagina" {
  function_name    = "calc-pagina"
  role             = data.aws_iam_role.lab.arn
  runtime          = "python3.13"
  handler          = "pagina.handler"
  filename         = data.archive_file.pagina.output_path
  source_code_hash = data.archive_file.pagina.output_base64sha256
}

resource "aws_apigatewayv2_integration" "pagina" {
  api_id                 = aws_apigatewayv2_api.calc.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.pagina.invoke_arn
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_route" "pagina" {
  api_id    = aws_apigatewayv2_api.calc.id
  route_key = "GET /"
  target    = "integrations/${aws_apigatewayv2_integration.pagina.id}"
}

resource "aws_lambda_permission" "pagina" {
  statement_id  = "PermitirApiGateway"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.pagina.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.calc.execution_arn}/*/*"
}

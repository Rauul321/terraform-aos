output "url" {
  description = "Tarda 1-2 minutos en responder: la instancia tiene que arrancar e instalar Docker"
  value       = "http://${aws_instance.web.public_ip}"
}

output "instancia_id" {
  value = aws_instance.web.id
}

output "ami" {
  value = data.aws_ami.amazon_linux.name
}

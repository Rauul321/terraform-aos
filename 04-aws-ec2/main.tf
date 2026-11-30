# El mismo nginx del proyecto 01, ahora en una máquina de AWS.

# Fuentes de datos (data): leen algo que ya existe, no lo crean.
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

data "aws_vpc" "default" {
  default = true
}

# Cortafuegos: abre el puerto 80 a Internet.
resource "aws_security_group" "web" {
  name_prefix = "aos-web-"
  description = "HTTP para la demo de Terraform"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.tipo_instancia
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  # Script que se ejecuta al arrancar: instala Docker y lanza nginx.
  user_data                   = templatefile("${path.module}/user_data.sh.tftpl", { mensaje = var.mensaje })
  user_data_replace_on_change = true

  tags = {
    Name = "aos-terraform-web"
  }
}

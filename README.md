# Terraform en Arquitecturas Orientadas a Servicios

Proyectos prácticos del trabajo sobre Terraform de la asignatura Arquitecturas Orientadas a Servicios (UEx, curso 2026/27), realizado por Miguel Alejandro García Sevilla y Raúl Rosado Refolio.

| Carpeta | Qué despliega | Conceptos | Dónde |
|---|---|---|---|
| `01-hola-terraform` | nginx con una página | flujo básico, variables, outputs, recrear frente a modificar | Docker Desktop |
| `02-wordpress-mysql` | WordPress, MySQL y un volumen | dependencias, varios proveedores, secretos, workspaces | Docker Desktop |
| `03-servicios-modulos` | un gateway y N servicios | módulos, `for_each`, configuración generada, deriva | Docker Desktop |
| `04-aws-ec2` | el nginx del 01 en una EC2 | otro proveedor, `data`, `user_data`, estado remoto | AWS Academy |
| `practica` | calculadora de microservicios, con TODOs | guion de la práctica para la clase | Docker Desktop |
| `practica-aws` | la misma calculadora con Lambda y API Gateway | migración de la práctica a la nube | AWS Academy |

Cada carpeta es un proyecto independiente con su propio README. Para usarlo, entra en ella y ejecuta `terraform init`.

## Requisitos

Necesitas Terraform 1.6 o superior. En Windows se instala con `winget install Hashicorp.Terraform`, y puedes comprobar la versión con `terraform -version`.

Los proyectos 01, 02, 03 y `practica` se ejecutan sobre Docker Desktop, que debe estar abierto. Conviene descargar las imágenes antes de clase para no depender de la red:

```powershell
docker pull nginx:1.27-alpine
docker pull mysql:8.4
docker pull wordpress:latest
docker pull python:3.13-alpine
```

Para el 04 y `practica-aws` hace falta acceso al AWS Academy Learner Lab. La configuración de las credenciales se explica en el README del 04.

## Linux y macOS

Los proyectos de Docker están configurados para Docker Desktop en Windows. En Linux o macOS, añade a cada comando:

```bash
-var="docker_host=unix:///var/run/docker.sock"
```

## Puertos

El 01 publica la página en el puerto 8080 y el 02 usa el 8081 para dev y el 8082 para prod. El 03 y la práctica utilizan ambos el 8090, por lo que no pueden estar desplegados a la vez: ejecuta `terraform destroy` en uno antes de levantar el otro.

# Terraform · Arquitecturas Orientadas a Servicios

Proyectos prácticos del trabajo sobre Terraform (UEx, curso 2026/27).
Miguel Alejandro García Sevilla y Raúl Rosado Refolio.

| Carpeta | Qué despliega | Conceptos | Dónde |
|---|---|---|---|
| `01-hola-terraform` | nginx con una página | flujo básico, variables, outputs, recrear frente a modificar | Docker Desktop |
| `02-wordpress-mysql` | WordPress + MySQL + volumen | dependencias, varios proveedores, secretos, workspaces | Docker Desktop |
| `03-servicios-modulos` | gateway + N servicios | módulos, `for_each`, configuración generada, deriva | Docker Desktop |
| `04-aws-ec2` | el nginx del 01 en una EC2 | otro proveedor, `data`, `user_data`, estado remoto | AWS Academy |
| `practica` | base del 03 con TODOs | guion de la práctica para la clase | Docker Desktop |

Cada carpeta es un proyecto independiente con su propio README: entra en ella y ejecuta `terraform init`.

## Requisitos

- **Terraform** 1.6 o superior: `winget install Hashicorp.Terraform`, y comprueba con `terraform -version`.
- **Docker Desktop** abierto.
- Para el 04: acceso a AWS Academy Learner Lab.

Descarga las imágenes antes de clase para no depender de la wifi:

```powershell
docker pull nginx:1.27-alpine
docker pull mysql:8.4
docker pull wordpress:latest
```

## Linux / macOS

Los proyectos de Docker vienen configurados para Docker Desktop en Windows. En Linux o macOS, añade a cada comando:

```bash
-var="docker_host=unix:///var/run/docker.sock"
```

## Puertos

| Proyecto | Puerto |
|---|---|
| 01 | 8080 |
| 02 | 8081 (dev), 8082 (prod) |
| 03 y práctica | 8090 |

El 03 y la práctica usan los mismos nombres de contenedor: haz `terraform destroy` en uno antes de levantar el otro.

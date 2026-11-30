# 01 · Hola Terraform

Un contenedor nginx que sirve una página con un mensaje configurable.

**Qué enseña:** el flujo `init → plan → apply → destroy`, los bloques `provider`, `resource`, `variable` y `output`, y las referencias entre recursos (`docker_image.nginx.image_id`).

## Pasos

```powershell
terraform init
terraform plan
terraform apply          # escribe "yes"
```

Abre http://localhost:8080.

## Momento clave: recrear frente a modificar

Cambia el mensaje sin tocar el código:

```powershell
terraform plan -var="mensaje=Hola, AOS"
```

El plan marca el contenedor con `-/+` (*must be replaced*): un contenedor no se puede modificar en caliente, así que Terraform lo destruye y lo vuelve a crear. Pasa lo mismo si cambias `puerto`.

## Limpiar

```powershell
terraform destroy
```

> Linux/macOS: añade `-var="docker_host=unix:///var/run/docker.sock"` a cada comando.

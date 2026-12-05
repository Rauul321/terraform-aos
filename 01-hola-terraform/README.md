# 01. Hola Terraform

Este primer ejemplo despliega un contenedor de nginx que sirve una página con un mensaje configurable.

Sirve para presentar el flujo básico de trabajo con Terraform (`init`, `plan`, `apply` y `destroy`), los bloques `provider`, `resource`, `variable` y `output`, y la forma en que unos recursos hacen referencia a otros, como en `docker_image.nginx.image_id`.

## Pasos

```powershell
terraform init
terraform plan
terraform apply          # escribe "yes" para confirmar
```

Una vez terminado, abre http://localhost:8080.

## Recrear frente a modificar

Prueba a cambiar el mensaje sin modificar el código:

```powershell
terraform plan -var="mensaje=Hola, AOS"
```

El plan marca el contenedor con `-/+` (*must be replaced*). Un contenedor no admite cambios en caliente, de modo que Terraform lo destruye y lo vuelve a crear. Lo mismo ocurre si cambias el `puerto`.

## Limpiar

```powershell
terraform destroy
```

En Linux o macOS, añade `-var="docker_host=unix:///var/run/docker.sock"` a cada comando.

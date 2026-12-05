# 03. Arquitectura de servicios con módulos

Un gateway de nginx reparte las peticiones entre varios servicios dentro de una red privada. Todos los servicios se crean a partir de un único módulo (`modules/servicio`), instanciado con `for_each`.

```
navegador ──► localhost:8090 ──► gateway ──┬──► servicio-a   (/a/)
                                 aos-net   └──► servicio-b   (/b/)
```

Este ejemplo presenta los módulos como un contrato: unas entradas (`variables.tf`), unas salidas (`outputs.tf`) y una implementación que queda oculta para quien los utiliza. Con `for_each` se crea una instancia del módulo por cada entrada del mapa `servicios`, y la configuración de nginx (`default.conf`) se genera a partir de las salidas de esas instancias. Por último, permite observar cómo Terraform detecta la deriva, es decir, los cambios realizados a mano fuera del código.

## Pasos

```powershell
terraform init
terraform apply
```

Comprueba que responden http://localhost:8090/a/ y http://localhost:8090/b/.

## Añadir un servicio

Añade esta entrada al mapa de `variables.tf`:

```hcl
c = "Hola desde el servicio C"
```

Al ejecutar `terraform plan` verás que se crea `module.servicio["c"]` y que el gateway aparece marcado con `-/+`, porque su configuración se regenera. Los servicios A y B no se modifican.

## Deriva

1. Elimina el contenedor `servicio-b` desde Docker Desktop.
2. Ejecuta `terraform plan`. Terraform detecta que falta y propone volver a crearlo.
3. Ejecuta `terraform apply` para que el sistema vuelva al estado que describe el código.

## Limpiar

```powershell
terraform destroy
```

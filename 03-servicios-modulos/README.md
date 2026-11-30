# 03 · Arquitectura de servicios con módulos

Un gateway nginx que enruta a N servicios dentro de una red privada. Todos los servicios salen de un único módulo (`modules/servicio`), instanciado con `for_each`.

```
navegador ──► localhost:8090 ──► gateway ──┬──► servicio-a   (/a/)
                                 aos-net   └──► servicio-b   (/b/)
```

**Qué enseña:**
- Módulos como contrato: entradas (`variables.tf`), salidas (`outputs.tf`) y la implementación oculta.
- `for_each`: una instancia del módulo por cada entrada del mapa `servicios`.
- Configuración generada: el `default.conf` de nginx se construye con las salidas del módulo.
- Deriva: Terraform detecta los cambios hechos a mano.

## Pasos

```powershell
terraform init
terraform apply
```

Prueba http://localhost:8090/a/ y http://localhost:8090/b/.

## Añadir un servicio

En `variables.tf`, añade al mapa:

```hcl
c = "Hola desde el servicio C"
```

`terraform plan` muestra `+ module.servicio["c"]` (nuevo) y el gateway con `-/+` (se regenera su configuración). A y B no se tocan.

## Deriva

1. Borra el contenedor `servicio-b` desde Docker Desktop.
2. `terraform plan` → detecta que falta y propone crearlo.
3. `terraform apply` → vuelve a estar como dice el código.

## Limpiar

```powershell
terraform destroy
```

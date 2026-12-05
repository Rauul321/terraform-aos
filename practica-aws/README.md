# Práctica en AWS: la misma calculadora, sin servidores

Se trata de la calculadora de `../practica`, desplegada en AWS Academy. Cada operación pasa a ser una función Lambda y, en lugar del contenedor de nginx, el punto de entrada es un API Gateway.

```
                                     ┌──► calc-op-suma   (GET /api/suma)
navegador ──► API Gateway (calc-api) ┼──► calc-op-resta  (GET /api/resta)
                                     └──► calc-pagina    (GET /)
```

## Qué cambia respecto a la versión con Docker

El primer cambio es el proveedor: en lugar de `docker` se utiliza `aws`, junto con `archive`, que empaqueta el código Python en un `.zip` para subirlo a Lambda. Tampoco es necesario gestionar redes ni imágenes, ya que de ello se encarga AWS.

Dentro del módulo `operacion`, el `docker_container` se sustituye por una `aws_lambda_function`, junto con la ruta que la conecta al API Gateway y el permiso para que el gateway pueda llamarla. El fichero `gateway.conf.tftpl` desaparece: cada servicio crea su propia ruta, por lo que ya no es necesario generar la configuración del gateway. La página tampoco la sirve nginx, sino una Lambda adicional (`calc-pagina`) que devuelve el HTML.

Igual de relevante es lo que no cambia: `var.operaciones`, el `for_each`, la validación del módulo e `index.html.tftpl` se mantienen intactos. En `servicio.py` únicamente se ha añadido la función `handler()`, que es el punto de entrada de Lambda; el resto del fichero sigue siendo válido para Docker.

Para consultar todas las diferencias:

```powershell
git diff --no-index practica practica-aws
```

## Antes de empezar

Es necesario tener configuradas las credenciales del Learner Lab, tal y como se explica en el [README del proyecto 04](../04-aws-ec2/README.md#antes-de-empezar-credenciales-de-aws).

AWS Academy no permite crear roles IAM, por lo que las funciones utilizan `LabRole`, un rol ya existente en el lab.

## Pasos

```powershell
terraform init
terraform plan
terraform apply
```

Abre la URL que muestra el output `calculadora`. A partir de este punto, la práctica es la misma que con Docker (TODO 2, TODO 3 y el reto).

Al terminar, elimina todos los recursos:

```powershell
terraform destroy
```

# Práctica: calculadora de microservicios con Terraform

En esta práctica vas a desplegar en Docker Desktop una calculadora en la que cada operación es un microservicio independiente y un API Gateway actúa como único punto de entrada. Después la ampliarás y comprobarás cómo Terraform mantiene la infraestructura tal y como la describe el código. La duración aproximada es de 20 minutos.

```
                                       ┌──► op-suma   (/api/suma)
navegador ──► localhost:8090 ──► calc-gateway
                                       └──► op-resta  (/api/resta)
                   red privada: calc-net
```

El contenedor `calc-gateway` (nginx) sirve la página de la calculadora y reenvía cada petición `/api/<operación>` al servicio correspondiente. Cada servicio `op-<operación>` es un pequeño programa en Python que recibe dos números, `a` y `b`, y devuelve el resultado en JSON. Todos se crean a partir del mismo módulo, `modules/operacion`. Los servicios no publican ningún puerto, de modo que solo se puede acceder a ellos a través del gateway.

## Requisitos

Docker Desktop debe estar abierto y Terraform instalado. Puedes comprobarlo con `terraform -version`; si no lo tienes, instálalo con `winget install Hashicorp.Terraform` y abre una terminal nueva.

Descarga las imágenes antes de clase:

```powershell
docker pull nginx:1.27-alpine
docker pull python:3.13-alpine
```

## 1. Desplegar

```powershell
terraform init
terraform plan
terraform apply
```

Abre http://localhost:8090 y prueba los botones de suma y resta. Prueba también a llamar directamente a la API: http://localhost:8090/api/suma?a=2&b=40

¿Cuántos recursos crea el plan? ¿Qué recursos se crean primero y por qué?

## 2. Añadir operaciones

Resuelve el TODO 2 de `variables.tf`, que consiste en añadir la multiplicación (`×`) y la división (`÷`). Antes de aplicar los cambios, ejecuta:

```powershell
terraform plan
```

Observa qué recursos se crean (`+`), cuáles se recrean (`-/+`) y cuáles no aparecen en el plan. ¿Por qué tiene que cambiar el gateway si solo has modificado la lista de operaciones?

Aplica los cambios, recarga la página y comprueba que aparecen los botones nuevos. Después, prueba a dividir entre 0. ¿Quién devuelve el error: Terraform, el gateway o el servicio?

## 3. Ampliar el contrato del módulo

1. Resuelve el TODO 3a de `modules/operacion/outputs.tf`, añadiendo la salida `url_interna`.
2. Resuelve el TODO 3b de `outputs.tf`, descomentando `direcciones_internas`.
3. Ejecuta `terraform apply`.

En este caso, el plan no crea ni destruye ningún recurso. ¿Por qué?

## 4. Deriva

1. Elimina el contenedor `op-resta` desde Docker Desktop.
2. Pulsa el botón de resta en la calculadora. ¿Qué responde el gateway?
3. Ejecuta `terraform plan`. ¿Qué ha detectado Terraform?
4. Ejecuta `terraform apply` y vuelve a probar la resta.

## 5. Reto

Si dispones de tiempo, añade la operación `potencia` con el símbolo `^` y comprueba que funciona. A continuación, intenta añadir una operación `raiz` y ejecuta `terraform plan`. ¿Qué ocurre? Busca en `modules/operacion/variables.tf` qué lo impide.

## 6. Limpiar

```powershell
terraform destroy
```

Comprueba en Docker Desktop que no queda ningún contenedor `op-…` ni `calc-gateway`.

## Resolución de problemas

- Si la terminal no reconoce el comando `terraform`, ciérrala y abre una nueva. Si el problema persiste, consulta a los profesores.
- Un error del tipo `error during connect` o que mencione `pipe/docker_engine` indica que Docker no está en marcha. Abre Docker Desktop y espera a que muestre *Engine running*.
- `port is already allocated` significa que otro programa está usando el puerto 8090. Puedes usar otro con `terraform apply -var="puerto=8095"`. Es habitual si el proyecto 03 sigue desplegado.
- Si aparece `container name ... is already in use`, elimina ese contenedor desde Docker Desktop y repite el comando.
- Si la calculadora responde `HTTP 502`, el servicio de esa operación no existe o todavía está arrancando. Espera unos segundos o revisa el paso 4.

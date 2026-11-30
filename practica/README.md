# Práctica · Calculadora de microservicios con Terraform

Vas a desplegar en Docker Desktop una calculadora en la que **cada operación es un microservicio** y un **API Gateway** hace de único punto de entrada. Después la ampliarás y comprobarás cómo Terraform mantiene la infraestructura tal y como dice el código. Duración: unos 20 minutos.

```
                                       ┌──► op-suma   (/api/suma)
navegador ──► localhost:8090 ──► calc-gateway
                                       └──► op-resta  (/api/resta)
                   red privada: calc-net
```

- **`calc-gateway`** (nginx): sirve la página de la calculadora y reenvía cada `/api/<operación>` a su servicio.
- **`op-<operación>`** (Python): recibe `a` y `b` y devuelve el resultado en JSON. Todos salen del mismo módulo, `modules/operacion`.
- Los servicios **no publican puertos**: solo se puede llegar a ellos a través del gateway.

## Requisitos

- Docker Desktop **abierto**.
- Terraform instalado: `terraform -version`. Si no lo tienes: `winget install Hashicorp.Terraform` y abre una terminal nueva.
- Imágenes descargadas antes de clase:
  ```powershell
  docker pull nginx:1.27-alpine
  docker pull python:3.13-alpine
  ```

## 1 · Desplegar

```powershell
terraform init
terraform plan
terraform apply
```

Abre http://localhost:8090 y prueba los botones **+** y **−**. Prueba también una llamada directa a la API: http://localhost:8090/api/suma?a=2&b=40

**Fíjate:** ¿cuántos recursos crea el plan? ¿Qué recursos se crean primero y por qué?

## 2 · Añadir operaciones

Resuelve el **TODO 2** en `variables.tf`: añade la multiplicación (`×`) y la división (`÷`). Antes de aplicar:

```powershell
terraform plan
```

**Fíjate:**
- ¿Qué se crea (`+`)? ¿Qué se recrea (`-/+`)? ¿Qué no aparece?
- ¿Por qué el gateway tiene que cambiar si tú solo has tocado la lista de operaciones?

Aplica, recarga la página y comprueba que han aparecido los botones nuevos.

Prueba a dividir entre 0. ¿Quién da el error, Terraform, el gateway o el servicio?

## 3 · Ampliar el contrato del módulo

1. **TODO 3a** en `modules/operacion/outputs.tf`: añade la salida `url_interna`.
2. **TODO 3b** en `outputs.tf`: descomenta `direcciones_internas`.
3. `terraform apply`.

**Fíjate:** el plan no crea ni destruye nada. ¿Por qué?

## 4 · Deriva

1. En Docker Desktop, borra el contenedor `op-resta`.
2. En la calculadora pulsa **−**. ¿Qué responde el gateway?
3. `terraform plan`: ¿qué ha detectado Terraform?
4. `terraform apply` y vuelve a probar **−**.

## 5 · Reto (si te sobra tiempo)

1. Añade la operación `potencia` con el símbolo `^` y pruébala.
2. Añade una operación `raiz` y ejecuta `terraform plan`. ¿Qué pasa? Busca en `modules/operacion/variables.tf` quién lo impide.

## 6 · Limpiar

```powershell
terraform destroy
```

Comprueba en Docker Desktop que no queda ningún contenedor `op-…` ni `calc-gateway`.

## Si algo falla

| Error | Solución |
|---|---|
| `terraform` no se reconoce como comando | Cierra y abre la terminal. Si sigue, consulta a los profesores |
| `error during connect` o `pipe/docker_engine` | Abre Docker Desktop y espera a *Engine running* |
| `port is already allocated` | Otro programa usa el 8090: `terraform apply -var="puerto=8095"` |
| `container name ... is already in use` | Borra ese contenedor en Docker Desktop y repite |
| La calculadora responde `HTTP 502` | El servicio de esa operación no existe o está arrancando: espera unos segundos o revisa el paso 4 |

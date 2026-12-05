# 02. WordPress y MySQL

Este ejemplo despliega una aplicación con estado: WordPress, una base de datos MySQL, una red privada que los conecta y un volumen donde se guardan los datos.

Con él se trabajan cuatro ideas. La primera es la gestión de dependencias: Terraform deduce el orden de creación a partir del grafo, de modo que crea primero la red y el volumen, después la base de datos y por último WordPress. La segunda es el uso de dos proveedores en un mismo proyecto, `docker` y `random`. La tercera es el tratamiento de secretos, ya que la contraseña se genera automáticamente y se marca como `sensitive`. La última son los *workspaces*, que permiten mantener entornos separados, como dev y prod, con el mismo código y un estado distinto para cada uno.

## Pasos

```powershell
terraform init
terraform workspace new dev
terraform apply
```

Abre http://localhost:8081. Si aparece *Error establishing a database connection*, espera unos segundos: la primera vez, MySQL necesita algo de tiempo para arrancar.

## Segundo entorno

```powershell
terraform workspace new prod
terraform apply              # mismo código, otro estado: http://localhost:8082
terraform workspace list
```

En Docker Desktop podrás ver `wp-web-dev` y `wp-web-prod` funcionando a la vez.

## Los datos se conservan

1. Instala WordPress en dev y crea una entrada.
2. Elimina únicamente los contenedores:
   ```powershell
   terraform workspace select dev
   terraform destroy -target="docker_container.wordpress" -target="docker_container.db"
   ```
3. Ejecuta `terraform apply`. La entrada sigue existiendo, porque el volumen no se ha modificado.

## Limpiar

Es necesario destruir los dos entornos:

```powershell
terraform workspace select prod; terraform destroy
terraform workspace select dev;  terraform destroy
```

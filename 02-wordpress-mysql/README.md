# 02 · WordPress + MySQL

Una aplicación con estado: WordPress, una base de datos MySQL, una red privada y un volumen para los datos.

**Qué enseña:**
- Dependencias: el orden de creación sale del grafo (red y volumen → base de datos → WordPress).
- Dos proveedores en el mismo proyecto (`docker` y `random`).
- Secretos: la contraseña se genera sola y se marca como `sensitive`.
- Entornos con *workspaces*: el mismo código con un estado separado para dev y prod.

## Pasos

```powershell
terraform init
terraform workspace new dev
terraform apply
```

Abre http://localhost:8081. Si sale *Error establishing a database connection*, espera unos segundos: MySQL tarda en arrancar la primera vez.

## Segundo entorno

```powershell
terraform workspace new prod
terraform apply              # mismo código, otro estado → http://localhost:8082
terraform workspace list
```

En Docker Desktop verás `wp-web-dev` y `wp-web-prod` funcionando a la vez.

## Momento clave: los datos sobreviven

1. Instala WordPress en dev y crea una entrada.
2. Borra solo los contenedores:
   ```powershell
   terraform workspace select dev
   terraform destroy -target="docker_container.wordpress" -target="docker_container.db"
   ```
3. `terraform apply` → la entrada sigue ahí, porque el volumen no se ha tocado.

## Limpiar

```powershell
terraform workspace select prod; terraform destroy
terraform workspace select dev;  terraform destroy
```

# 04. El mismo nginx, en AWS

Este ejemplo despliega el proyecto 01 en una instancia EC2 de AWS Academy. El lenguaje y el flujo de trabajo son los mismos; lo que cambia es el proveedor y los recursos.

Además de mostrar un proveedor distinto (`hashicorp/aws`), introduce las fuentes de datos (`data`), que permiten consultar recursos existentes sin crearlos, como la AMI más reciente o la VPC por defecto. También utiliza `user_data`, el script que prepara la máquina al arrancar.

## Antes de empezar: credenciales de AWS

Para crear recursos en AWS, Terraform necesita las credenciales de tu cuenta. Estas no se escriben en el código: el proveedor de AWS las lee del mismo lugar que la AWS CLI, el fichero `.aws\credentials` de tu carpeta de usuario, por lo que basta con guardarlas en él.

En el Learner Lab se obtienen de la siguiente forma:

1. Entra en el curso, abre el Learner Lab y pulsa Start Lab. Espera a que el indicador de AWS se ponga en verde; puede tardar unos minutos.
2. Abre AWS Details (en algunas versiones aparece solo como Details) y pulsa Show junto a AWS CLI. Aparecerá un bloque similar a este:

   ```ini
   [default]
   aws_access_key_id=ASIA...
   aws_secret_access_key=...
   aws_session_token=IQoJb3JpZ2lu...
   ```

3. Copia el bloque completo y pégalo en el fichero de credenciales. Desde PowerShell puedes crearlo y abrirlo con:

   ```powershell
   mkdir $HOME\.aws -Force
   notepad $HOME\.aws\credentials
   ```

   Ten en cuenta que el Bloc de notas puede guardarlo como `credentials.txt`; en ese caso, elimina la extensión. En Linux o macOS el fichero es `~/.aws/credentials`.

El token de sesión es muy largo y debe quedar en una sola línea. Si al pegarlo se divide en varias, AWS rechazará las credenciales.

Si tienes instalada la AWS CLI, puedes comprobar que las credenciales son correctas con:

```powershell
aws sts get-caller-identity
```

En el ARN que devuelve debe aparecer `voclabs`. Si no dispones de la CLI, puedes ejecutar directamente `terraform plan`, que falla de inmediato si las credenciales no son válidas.

Estas credenciales solo son válidas durante la sesión del lab, de cuatro horas. Cada vez que inicies una sesión nueva cambiarán, y tendrás que copiarlas de nuevo. En ningún caso deben incluirse en un fichero `.tf` ni subirse a Git.

### Si ya usas AWS con otra cuenta

Si tu fichero ya contenía un perfil `[default]` con una clave que empieza por `AKIA`, no lo sobrescribas: corresponde a tu cuenta personal, y Terraform crearía la instancia en ella. Pega el bloque del lab a continuación, sustituyendo `[default]` por `[academy]`, e indica a la terminal que utilice ese perfil con el siguiente comando:

```powershell
$env:AWS_PROFILE = "academy"
```

Este paso debe repetirse en cada terminal nueva. En Linux o macOS, el equivalente es `export AWS_PROFILE=academy`.

## Pasos

```powershell
terraform init
terraform plan
terraform apply
```

Espera uno o dos minutos y abre la `url` que muestra el output.

## Limpiar

```powershell
terraform destroy
```

Este paso es importante. Cerrar el lab detiene las instancias, pero no las elimina, así que ejecuta siempre `destroy` al terminar para no consumir créditos.

## Si algo falla

La mayoría de los errores iniciales se deben a las credenciales:

- Si aparece `No valid credential sources found`, Terraform no encuentra el fichero. Comprueba que está dentro de `.aws` y que se llama `credentials`, sin extensión.
- `InvalidClientTokenId` significa que las claves no se han copiado correctamente o que el token ha quedado dividido en varias líneas.
- `ExpiredToken` indica que la sesión del lab ha finalizado. Inicia una nueva y copia las credenciales actualizadas.
- `UnauthorizedOperation` o `AccessDenied` aparecen cuando el lab no permite la operación solicitada. Suele ocurrir al cambiar la región o el tipo de instancia, por lo que se recomienda mantener los valores por defecto.

## Extra: estado remoto en S3

El fichero `backend.tf.example` explica cómo guardar el estado en un bucket de S3 en lugar de en tu equipo.

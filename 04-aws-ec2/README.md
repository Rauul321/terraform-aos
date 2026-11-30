# 04 · El mismo nginx, en AWS

El proyecto 01, desplegado en una instancia EC2 de AWS Academy. Mismo lenguaje y mismo flujo; cambian el proveedor y los recursos.

**Qué enseña:**
- Otro proveedor (`hashicorp/aws`) con el mismo `init → plan → apply → destroy`.
- Fuentes de datos (`data`): buscar la AMI más reciente y la VPC por defecto sin crearlas.
- `user_data`: el script que prepara la máquina al arrancar.

## Antes de empezar (AWS Academy Learner Lab)

1. Entra en el curso → **Start Lab** y espera a que el indicador se ponga en verde.
2. **AWS Details** → **AWS CLI: Show** → copia el bloque en `%USERPROFILE%\.aws\credentials` (crea la carpeta `.aws` si no existe).
3. Las credenciales caducan al terminar la sesión: cópialas otra vez antes de cada demo. **Nunca** las pongas en el código ni las subas a Git.

## Pasos

```powershell
terraform init
terraform plan
terraform apply
```

Espera 1–2 minutos y abre la `url` del output.

## Limpiar (importante)

```powershell
terraform destroy
```

Cerrar el lab para las instancias, pero no las borra: haz siempre `destroy` para no gastar créditos.

## Extra: estado remoto en S3

Ver `backend.tf.example`.

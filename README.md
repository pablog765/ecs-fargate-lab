# ECS Fargate Terraform Lab (us-east-1) - PostgreSQL + ALB logs to S3

## Resumen
Este laboratorio despliega una aplicación Nginx sencilla en **ECS Fargate**, detrás de un **Application Load Balancer (ALB)**.  
La arquitectura incluye:
- VPC con subnets públicas y privadas (módulo oficial).
- ALB con **Access Logs** almacenados en un **S3 bucket**.
- ECS Cluster + Fargate task (nginx:stable-alpine).
- **RDS PostgreSQL** (db.t3.micro) en subnets privadas.
- Outputs con `alb_dns` y `rds_endpoint`.
- `.devcontainer` para abrir el repo en **GitHub Codespaces** listo con Terraform, AWS CLI y Docker.
- GitHub Action workflow para construir y subir la imagen a **ECR**.

**Región por defecto:** us-east-1

---
## Archivos importantes
- `main.tf` - Infraestructura principal (VPC, ALB, ECS, RDS, S3).
- `variables.tf` - Variables utilizadas.
- `outputs.tf` - Salidas útiles (ALB DNS, RDS endpoint).
- `.devcontainer/devcontainer.json` - Configuración para Codespaces.
- `app/Dockerfile` y `app/index.html` - Contenedor de ejemplo.
- `.github/workflows/build-and-push.yml` - CI para ECR (opcional).
- `.env.example` - Ejemplo de variables AWS (NO subir credenciales).

---
## Instrucciones rápidas (Codespaces - recomendado)
1. Sube este repositorio a GitHub.
2. Crea un `Codespace` desde GitHub (Code → Codespaces → New codespace). El `.devcontainer` instalará Terraform y AWS CLI.
3. Crea un fichero `.env` en la raíz (copia `.env.example`) y añade tus credenciales:
   ```
   AWS_ACCESS_KEY_ID=...
   AWS_SECRET_ACCESS_KEY=...
   AWS_DEFAULT_REGION=us-east-1
   ```
4. En la terminal del Codespace:
   ```
   terraform init
   terraform apply -var="db_password=YourPassw0rd!" -auto-approve
   ```
5. Cuando termine, obtén la URL de la app:
   ```
   terraform output alb_dns
   ```
6. Para destruir los recursos:
   ```
   terraform destroy -auto-approve
   ```

---
## Notas sobre costos (léelas)
- **RDS**: Free Tier elegible solo si tu cuenta es elegible; usa `db.t3.micro` para minimizar costos.
- **Fargate**: No tiene Free Tier perpetuo — destruye los recursos al terminar.
- **S3**: Costos mínimos por almacenamiento (ALB logs pueden crecer si pruebas con mucho tráfico).
- Recomendación: ejecutar la pila solo cuando necesites y destruirla después.

---
## Seguridad y buenas prácticas
- **No** subas `.env` con credenciales.
- Revisa las políticas del bucket S3 y ajusta según tu entorno.
- Para producción, usa secretos (Parameter Store o Secrets Manager) para la contraseña de la DB.

---
Si quieres, puedo:
- Crear una rama `main` con todo listo y abrir un Codespace desde tu repo (si me das permiso),
- O ayudarte a adaptar el `db.t3.micro` a otro tipo de instancia.

# 🚀 AWS Scalable Web Platform con Terraform

## 📌 Descripción

Este proyecto implementa una arquitectura web escalable en AWS utilizando Terraform como herramienta de Infrastructure as Code (IaC).

El objetivo es simular un entorno real de producción siguiendo buenas prácticas de arquitectura cloud, seguridad y automatización.

---

## 🏗️ Arquitectura

El sistema está compuesto por tres capas principales:

- **Capa de entrada**
  - Application Load Balancer (ALB)

- **Capa de aplicación**
  - Auto Scaling Group con instancias EC2
  - Despliegue automático mediante `user_data`

- **Capa de datos**
  - Base de datos gestionada en Amazon RDS (MySQL)

---

## 🌐 Flujo de la aplicación

Usuario → ALB → EC2 (Auto Scaling) → RDS

---

## 🧱 Componentes principales

- VPC personalizada
- Subnets públicas y privadas
- Internet Gateway y NAT Gateway
- Security Groups (principio de mínimo privilegio)
- Application Load Balancer
- Auto Scaling Group
- Amazon RDS
- Cloud-init / user_data para automatización

---

## 🛠️ Tecnologías utilizadas

- AWS (EC2, VPC, ALB, RDS, IAM)
- Terraform
- Linux (Amazon Linux 2)
- Node.js (backend)
- MySQL

---

## 🔐 Seguridad

- Instancias EC2 en subnets privadas
- Base de datos no accesible públicamente
- Acceso controlado mediante Security Groups encadenados

---

## ⚙️ Infraestructura como código

Toda la infraestructura está definida mediante Terraform, utilizando una estructura modular:

- `modules/vpc`
- `modules/security`
- `modules/alb`
- `modules/ec2`
- `modules/rds`

---

## 🚀 Automatización

Las instancias EC2 se configuran automáticamente mediante `user_data`:

- Instalación de Node.js
- Despliegue de aplicación
- Conexión a RDS

---

## 🧠 Retos y aprendizaje

Durante el desarrollo del proyecto se abordaron problemas reales de ingeniería:

- Gestión de redes en AWS (VPC, subnets, routing)
- Configuración de ALB y health checks
- Debugging de `user_data` en EC2
- Problemas de conexión entre aplicación y base de datos
- Gestión de puertos y servicios (Nginx vs Node.js)

---

## 📈 Qué demuestra este proyecto

Este proyecto demuestra habilidades en:

- Diseño de arquitecturas cloud escalables
- Uso de Terraform en entornos reales
- Automatización de infraestructura
- Resolución de problemas en entornos distribuidos
- Buenas prácticas de seguridad en AWS

---

## 🔮 Mejoras futuras

- Uso de AWS Secrets Manager para credenciales
- Dockerización de la aplicación
- Despliegue en ECS / Fargate
- CI/CD con GitHub Actions
- HTTPS con ACM + dominio

---

## ⚙️ Scripts de automatización

El proyecto incluye scripts para facilitar la gestión de la infraestructura:

### 🚀 Deploy

```bash
./scripts/deploy.sh
```

---

## 👨‍💻 Autor

<div align="left"> <img src="https://img.shields.io/badge/Raúl%20Gutiérrez-blue?style=for-the-badge&logo=github" alt="Autor"> <a href="https://www.linkedin.com/in/raúl-gutiérrez-354073320" target="_blank"> <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn"> </a> <br><br>
  
  **🎓 Formación:** ASIR  
  **📅 Año:** 2026  
  **🛠️ Especialidad:** Administración de Sistemas y Cloud Computing
</div>

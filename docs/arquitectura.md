# 🏗️ Arquitectura del sistema

## 📌 Visión general

La arquitectura sigue un modelo de tres capas:

1. Capa de entrada (Load Balancer)
2. Capa de aplicación (EC2 Auto Scaling)
3. Capa de datos (RDS)

---

## 🌐 Red (VPC)

- CIDR: 10.0.0.0/16
- 2 Availability Zones
- Subnets:
  - Públicas (ALB)
  - Privadas (EC2)
  - Privadas (RDS)

---

## 🔐 Seguridad

Se implementa el principio de mínimo privilegio:

- ALB → acceso público (HTTP)
- EC2 → solo accesible desde ALB
- RDS → solo accesible desde EC2

---

## ⚖️ Escalabilidad

- Auto Scaling Group
- Múltiples AZ
- Load Balancing automático

---

## 🗄️ Base de datos

- Amazon RDS (MySQL)
- Subnet group privado
- No accesible desde internet

---

## 🚀 Aplicación

- Node.js
- Conexión a base de datos mediante variables de entorno

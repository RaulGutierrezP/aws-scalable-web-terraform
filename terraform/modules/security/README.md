# Módulo Security Groups

## 📌 Descripción

Este módulo define la seguridad de la arquitectura:

- ALB accesible desde internet
- EC2 accesible solo desde ALB
- RDS accesible solo desde EC2

---

## 🔐 Modelo de seguridad

Internet → ALB → EC2 → RDS

---

## 🧠 Buenas prácticas

- Principio de mínimo privilegio
- No exposición directa de recursos internos
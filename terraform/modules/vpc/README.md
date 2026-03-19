# Módulo VPC

## 📌 Descripción

Este módulo crea una VPC completa con:

- Subnets públicas (para ALB)
- Subnets privadas (para EC2)
- Subnets privadas para base de datos (RDS)
- Internet Gateway
- NAT Gateway
- Route Tables

---

## 🧱 Componentes

- VPC con DNS habilitado
- Subnets en múltiples AZ
- NAT Gateway para salida a internet desde subnets privadas
- Enrutamiento público y privado

---

## 🔐 Seguridad

- Las instancias en subnets privadas no tienen acceso directo desde internet
- El acceso externo se gestiona mediante ALB

---

## 🧠 Buenas prácticas

- Separación por capas
- Alta disponibilidad
- Uso de NAT Gateway
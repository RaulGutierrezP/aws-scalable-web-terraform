# Módulo ALB

## 📌 Descripción

Este módulo crea un Application Load Balancer público que distribuye tráfico HTTP hacia instancias EC2.

---

## 🧱 Componentes

- ALB público
- Target Group
- Listener HTTP (puerto 80)
- Health checks

---

## 🔁 Flujo

Internet → ALB → EC2

---

## 🧠 Buenas prácticas

- ALB en subnets públicas
- EC2 en subnets privadas
- Health checks activos
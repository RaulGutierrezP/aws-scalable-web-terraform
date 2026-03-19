# Módulo EC2 + Auto Scaling

## 📌 Descripción

Este módulo despliega instancias EC2 en un Auto Scaling Group.

---

## 🧱 Componentes

- Launch Template
- Auto Scaling Group
- Instalación automática de Nginx

---

## 🔁 Flujo

ALB → EC2 (Auto Scaling)

---

## 🧠 Buenas prácticas

- Instancias en subnets privadas
- Configuración automatizada (user_data)
- Escalabilidad horizontal
# 🚀 Guía de Despliegue

## 📌 Introducción

Esta guía describe paso a paso cómo desplegar una plataforma web escalable en AWS utilizando Terraform.

La infraestructura incluye:

* VPC personalizada
* Subnets públicas y privadas
* Application Load Balancer (ALB)
* Auto Scaling Group (EC2)
* Base de datos gestionada (RDS)
* Aplicación backend en Node.js

---

## 🧱 Paso 1: Preparación del entorno

### Requisitos

* Cuenta AWS
* AWS CLI instalado y configurado
* Terraform instalado
* Git

---

### Configuración de AWS CLI

```bash
aws configure
```

Verificar conexión:

```bash
aws sts get-caller-identity
```

---

## 🌐 Paso 2: Despliegue de la red (VPC)

Se crea una VPC personalizada con el siguiente diseño:

* CIDR: `10.0.0.0/16`
* 2 Availability Zones

### Subnets

* Públicas (ALB)
* Privadas (EC2)
* Privadas (RDS)

### Componentes desplegados

* VPC
* Internet Gateway
* NAT Gateway
* Route Tables

### Comando

```bash
terraform apply
```

---

## 🔐 Paso 3: Configuración de seguridad

Se implementan Security Groups encadenados:

### ALB

* Acceso HTTP desde internet (`0.0.0.0/0`)

### EC2

* Acceso solo desde el ALB

### RDS

* Acceso solo desde EC2

---

## ⚖️ Paso 4: Load Balancer (ALB)

Se despliega un Application Load Balancer con:

* Listener HTTP (puerto 80)
* Target Group
* Health check en `/health`

---

## 🚀 Paso 5: Auto Scaling Group (EC2)

Se despliega un Auto Scaling Group con:

* Múltiples instancias EC2
* Subnets privadas
* Integración con ALB
* Launch Template

### Automatización (`user_data`)

Las instancias se configuran automáticamente al arrancar:

* Instalación de Node.js
* Creación de la aplicación backend
* Instalación de dependencias
* Arranque del servidor

---

## 🗄️ Paso 6: Base de datos (RDS)

Se despliega una instancia RDS MySQL:

* Subnets privadas
* No accesible públicamente
* Acceso restringido mediante Security Group

---

## 🔗 Paso 7: Conexión aplicación → base de datos

La aplicación Node.js se conecta a RDS utilizando:

* Endpoint de RDS
* Usuario y contraseña

Se utiliza la librería `mysql2` para ejecutar consultas.

### Endpoints de prueba

* `/` → API funcionando
* `/users` → listado de bases de datos

---

## 🔎 Paso 8: Verificación

Una vez desplegado:

1. Obtener el DNS del ALB
2. Acceder desde el navegador:

```text
http://<ALB-DNS>/
```

### Resultado esperado:

```
API funcionando 🚀
```

---

```text
http://<ALB-DNS>/users
```

### Resultado esperado:

```json
[
  { "Database": "information_schema" },
  { "Database": "mysql" }
]
```

---

## 🧠 Paso 9: Troubleshooting

Problemas comunes encontrados durante el desarrollo:

---

### ❌ Error 502 (Bad Gateway)

**Causa:**

* EC2 no responde correctamente

**Solución:**

* Verificar `user_data`
* Revisar logs de `cloud-init`

---

### ❌ Health checks fallando

**Causa:**

* Endpoint incorrecto

**Solución:**

* Crear ruta `/health` en la aplicación

---

### ❌ Problemas de conexión a RDS

**Causa:**

* Endpoint con puerto incluido

**Solución:**

* Separar host y puerto en la configuración de MySQL

---

### ❌ Conflictos de puerto

**Causa:**

* Nginx y Node.js usando el mismo puerto

**Solución:**

* Usar puerto 3000 para la aplicación

---

## 🎯 Conclusión

Se ha desplegado una arquitectura completa en AWS que incluye:

* Infraestructura escalable
* Seguridad por capas
* Automatización completa
* Integración entre servicios

Este proyecto simula un entorno real de producción y demuestra conocimientos en:

* AWS
* Terraform
* Backend
* Debugging en sistemas distribuidos

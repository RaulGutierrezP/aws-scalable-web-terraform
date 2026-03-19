#!/bin/bash

set -e

echo "🚀 Iniciando despliegue con Terraform..."

cd terraform

echo "🔧 Inicializando Terraform..."
terraform init

echo "📦 Validando configuración..."
terraform validate

echo "📋 Planificando infraestructura..."
terraform plan

echo "🚀 Aplicando cambios..."
terraform apply -auto-approve

echo "✅ Despliegue completado"
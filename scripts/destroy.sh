#!/bin/bash

set -e

echo "⚠️ Destruyendo infraestructura..."

cd terraform

terraform destroy -auto-approve

echo "🧹 Infraestructura eliminada"
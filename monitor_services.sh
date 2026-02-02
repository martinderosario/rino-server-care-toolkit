#!/bin/bash

SERVICES=("ssh" "nginx" "mysql" "docker")

for SERVICE in "${SERVICES[@]}"; do
  if systemctl is-active --quiet "$SERVICE"; then
    echo "✅ $SERVICE activo"
  else
    echo "❌ $SERVICE detenido"
  fi
done

#!/bin/bash

LOG_FILE="logs/server-care.log"

log() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

echo "=== Rino Server Care Toolkit ==="
echo "1) Verificar servicios"
echo "2) Ejecutar backup"
echo "3) Todo"
read -p "Elegí una opción: " OPTION

case $OPTION in
  1)
    bash scripts/monitor_services.sh
    ;;
  2)
    bash scripts/backup.sh
    ;;
  3)
    bash scripts/monitor_services.sh
    bash scripts/backup.sh
    ;;
  *)
    echo "Opción inválida"
    ;;
esac
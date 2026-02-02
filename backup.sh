#!/bin/bash

SOURCE_DIR="/etc"
BACKUP_DIR="backups"
DATE=$(date '+%Y%m%d_%H%M%S')

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" "$SOURCE_DIR"

find "$BACKUP_DIR" -type f -mtime +7 -delete

echo "Backup realizado correctamente"
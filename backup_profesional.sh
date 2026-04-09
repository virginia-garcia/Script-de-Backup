#!/bin/bash

# --- CONFIGURACIÓN ---
SOURCE_DIR="/home/usuario/documentos"  # Carpeta a respaldar
BACKUP_DIR="/home/usuario/backups"     # Carpeta de destino
DATE=$(date +%Y-%m-%d_%H%M%S)
BACKUP_NAME="backup_$DATE.tar.gz"
LOG_FILE="$BACKUP_DIR/backup_log.txt"

# Crear carpeta de backup si no existe
mkdir -p "$BACKUP_DIR"

# --- INICIO DEL BACKUP ---
echo "[$(date)] Iniciando backup de $SOURCE_DIR..." >> "$LOG_FILE"

# Comprimir archivos (tar), c=create, z=gzip, f=file
tar -czf "$BACKUP_DIR/$BACKUP_NAME" "$SOURCE_DIR" 2>> "$LOG_FILE"

if [ $? -eq 0 ]; then
    echo "[$(date)] EXITO: Backup creado: $BACKUP_NAME" >> "$LOG_FILE"
else
    echo "[$(date)] ERROR: Fallo al crear el backup" >> "$LOG_FILE"
fi

# --- LIMPIEZA (Retención de 7 días) ---
find "$BACKUP_DIR" -name "*.tar.gz" -type f -mtime +7 -exec rm {} \;
echo "[$(date)] Limpieza de backups antiguos completada." >> "$LOG_FILE"
echo "-----------------------------------------------" >> "$LOG_FILE"

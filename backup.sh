#!/bin/bash
BACKUP_DIR="$HOME/Backup"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILE="$BACKUP_DIR/website-backup-$TIMESTAMP.tar.gz"
mkdir -p "$BACKUP_DIR"
tar -czf "$FILE" -C /var/www html
echo "Backup created: $FILE"
ls -lh "$FILE"

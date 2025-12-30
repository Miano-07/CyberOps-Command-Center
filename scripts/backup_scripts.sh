SOURCE_DIR="/home/miano/CyberOps-Command-Center/scripts"
BACKUP_FILE="/home/miano/CyberOps-Command-Center/backups/weekly/scripts_$(date +%Y%m%d_%H%M%S).tar.gz"
LOG_FILE="/home/miano/CyberOps-Command-Center/logs/backup.log"
echo "Creating backup of scripts folder..."
tar -czf "$BACKUP_FILE" "$SOURCE_DIR"
if [ $? -eq 0 ]; then
    echo "Backup successful: $BACKUP_FILE"
    echo "Backup completed: $(date) - $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "Backup failed!" >&2
    echo "Backup failed: $(date)" >> "$LOG_FILE"
    exit 1
fi

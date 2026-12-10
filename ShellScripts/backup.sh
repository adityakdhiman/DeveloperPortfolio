
#!/bin/bash

# Student Name: Aditya Kumar Dhiman
# Roll Number: 77
# Date: 10-12-2026
# Script: Automated Directory Backup

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

echo "======================================"
echo "       AUTOMATED BACKUP SCRIPT"
echo "======================================"

# Check whether an argument is provided
if [ $# -eq 0 ]; then
    echo "Error: Please provide a directory path."
    echo "Usage: ./ShellScripts/backup.sh <directory>"
    exit 1
fi

SOURCE_DIR="$1"

# Check whether the directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Directory does not exist: $SOURCE_DIR"
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
DIR_NAME=$(basename "$SOURCE_DIR")
BACKUP_FILE="$BACKUP_DIR/${DIR_NAME}_backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$DIR_NAME"; then

    BACKUP_SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $BACKUP_SIZE"

    echo "$(date): Successfully backed up $SOURCE_DIR to $BACKUP_FILE" >> "$LOG_FILE"

else
    echo "Error: Backup creation failed."
    exit 1
fi

echo "======================================"
echo " Script executed successfully!"
echo "======================================"

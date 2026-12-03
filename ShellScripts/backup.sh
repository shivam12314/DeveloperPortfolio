
#!/bin/bash

# Author: Shivam
# Project: Developer Portfolio - Backup Script

# Check whether source path is provided
if [ -z "$1" ]; then
    echo "Error: Please provide a file or folder to backup."
    echo "Usage: ./backup.sh <source_path>"
    exit 1
fi

SOURCE="$1"

# Check whether source exists
if [ ! -e "$SOURCE" ]; then
    echo "Error: Source file or folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and backup filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup completed successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $BACKUP_FILE - $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."

    echo "$TIMESTAMP - FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi

#!/bin/bash

# Author: Yashika Goswami
# Purpose: Create a compressed backup of a folder

# Check if an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check if the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist!"
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Generate backup filename
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$(basename "$1")"; then

    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Filename: $BACKUP_FILE"
    echo "Size: $SIZE"

    echo "$TIMESTAMP - Backup successful: $BACKUP_FILE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup failed!"
    echo "$TIMESTAMP - Backup failed: $1" >> "$BACKUP_DIR/backup.log"
    exit 1
fi


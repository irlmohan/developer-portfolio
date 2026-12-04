#!/bin/bash

# Author: Mohan
# Roll Number: 2601730153
# Purpose: Create compressed folder backups

SOURCE="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Check argument
if [ -z "$SOURCE" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check folder existence
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Create backup archive
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $(basename "$BACKUP_FILE")"
    echo "Backup size: $SIZE"

    echo "$TIMESTAMP - SUCCESS - $(basename "$BACKUP_FILE")" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$TIMESTAMP - FAILED" >> "$BACKUP_DIR/backup.log"
    exit 1
fi

#!/bin/bash

# Define paths
SOURCE_DIR="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE_NAME="linux-$TIMESTAMP.tar.gz"

# Check if source directory exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Source directory $SOURCE_DIR does not exist!"
    exit 1
fi

# Create backup directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
fi

# Create the archive
tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" -C "$HOME/assignment" linux

echo "Backup successful! Created: $BACKUP_DIR/$ARCHIVE_NAME"

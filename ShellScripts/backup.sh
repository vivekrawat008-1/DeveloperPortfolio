#!/bin/bash
# Author: Shreyansh Bisht
# Description: Creates a compressed backup of a folder

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SRC="$1"

if [ ! -d "$SRC" ]; then
    echo "Error: folder '$SRC' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TS=$(date +%Y-%m-%d_%H-%M-%S)
FILE="backup_$TS.tar.gz"

if tar -czf "$BACKUP_DIR/$FILE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    SIZE=$(du -h "$BACKUP_DIR/$FILE" | cut -f1)
    echo "Backup successful: $FILE (size: $SIZE)"
    echo "$TS - SUCCESS - $FILE ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$TS - FAILED - $SRC" >> "$BACKUP_DIR/backup.log"
    exit 1
fi

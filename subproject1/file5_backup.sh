#!/bin/bash

# Usage
DEFAULT=~/os_project/subproject1/backup_test
SRC="${1:-$DEFAULT}"
BACKUP_DIR=~/os_project/subproject1/backups
RESTORE_DIR=~/os_project/subproject1/restored
STAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="$BACKUP_DIR/backup_$STAMP.tar.gz"

# Create sample data for the default test folder
if [ "$SRC" = "$DEFAULT" ] && [ ! -d "$SRC" ]; then
    mkdir -p "$SRC"
    echo "important notes" > "$SRC/notes.txt"
    echo "data 1,2,3" > "$SRC/data.csv"
fi

# Handle missing source
if [ ! -d "$SRC" ]; then
    echo "ERROR: source directory '$SRC' does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR" "$RESTORE_DIR"

# Backup (date in the name, so runs never overwrite each other)
if tar -czf "$ARCHIVE" -C "$(dirname "$SRC")" "$(basename "$SRC")"; then
    echo "SUCCESS: backup created: $ARCHIVE"
else
    echo "FAILED: backup could not be created."
    exit 1
fi

echo "-- Archive contents --"
tar -tzf "$ARCHIVE"

# Restore one selected file
NAME=$(basename "$SRC")
if tar -xzf "$ARCHIVE" -C "$RESTORE_DIR" "$NAME/notes.txt"; then
    echo "SUCCESS: restored notes.txt to $RESTORE_DIR/$NAME"
    ls -l "$RESTORE_DIR/$NAME"
else
    echo "FAILED: restore."
fi

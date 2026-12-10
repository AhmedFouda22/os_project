#!/bin/bash

# Usage
WORK="${1:-$HOME/os_project/subproject1/menu_area}"
BACKUP="$(dirname "$WORK")/menu_backups"
mkdir -p "$WORK" "$BACKUP" || { echo "Cannot create folders"; exit 1; }

# Name must be non-empty and must not contain /
valid_name() {
    [[ -n "$1" && "$1" != */* ]]
}

create_file() {
    read -p "File name: " name
    valid_name "$name" || { echo "Invalid name."; return 1; }
    if [ -e "$WORK/$name" ]; then
        echo "Already exists, not overwriting."; return 1
    fi
    read -p "Text: " text
    echo "$text" > "$WORK/$name" && echo "Created $name"
}

search_files() {
    read -p "Word to search: " word
    [ -z "$word" ] && { echo "Empty word."; return 1; }
    find "$WORK" -type f
    grep -rn -- "$word" "$WORK" || { echo "No match."; return 1; }
}

change_perm() {
    read -p "File name: " name
    valid_name "$name" && [ -f "$WORK/$name" ] || { echo "File not found."; return 1; }
    ls -l "$WORK/$name"
    read -p "New mode (e.g. 644): " mode
    [[ "$mode" =~ ^[0-7]{3}$ ]] || { echo "Invalid mode."; return 1; }
    chmod "$mode" "$WORK/$name" && ls -l "$WORK/$name"
}

system_info() {
    whoami; date; hostname
    df -h | head -n 5
    free -h
}

do_backup() {
    archive="$BACKUP/backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
    tar -czf "$archive" -C "$(dirname "$WORK")" "$(basename "$WORK")" \
        && echo "Backup created: $archive"
}

delete_file() {
    read -p "File name to delete: " name
    valid_name "$name" && [ -f "$WORK/$name" ] || { echo "File not found."; return 1; }
    read -p "Type yes to delete '$name': " ans
    if [ "$ans" = "yes" ]; then
        rm -- "$WORK/$name" && echo "Deleted."
    else
        echo "Cancelled."; return 1
    fi
}

while true; do
    echo ""
    echo "=MENU (work dir: $WORK) ="
    echo "1) Create file   2) Search      3) Change permissions"
    echo "4) System info   5) Backup      6) Delete file"
    echo "0) Exit"
    read -p "Choice: " choice
    case "$choice" in
        1) create_file ;;
        2) search_files ;;
        3) change_perm ;;
        4) system_info ;;
        5) do_backup ;;
        6) delete_file ;;
        0) echo "Bye."; exit 0 ;;
        *) echo "Invalid choice."; continue ;;
    esac
    if [ $? -eq 0 ]; then
        echo "[OK]"
    else
        echo "[Operation failed]"
    fi
done

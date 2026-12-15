#!/bin/bash

# Script 6: Advanced Menu

PROJECT="$HOME/OS_Project"
REPORT="$PROJECT/reports/menu_report.txt"
BACKUP_DIR="$PROJECT/Backups"

mkdir -p "$PROJECT/reports" "$BACKUP_DIR" 

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$REPORT"
}

valid_name() {
    [[ "$1" =~ ^[a-zA-Z0-9._-]+$ && "$1" != "." && "$1" != ".." ]]#
}

create_directory() {
    read -r -p "Enter directory name: " dirname

    if ! valid_name "$dirname"; then
        echo "Invalid directory name!"
        return
    fi

    if [ -e "$PROJECT/$dirname" ]; then
        echo "This name already exists!"
    elif mkdir "$PROJECT/$dirname"; then
        echo "Directory created successfully!"
        log_message "Directory created: $dirname"
    else
        echo "Directory creation failed!"
        log_message "Directory creation failed: $dirname"
    fi
}

create_file() {
    read -r -p "Enter file name: " filename

    if ! valid_name "$filename"; then
        echo "Invalid file name!"
        return
    fi

    if [ -e "$PROJECT/$filename" ]; then
        echo "This name already exists!"
    elif touch "$PROJECT/$filename"; then
        echo "File created successfully!"
        log_message "File created: $filename"
    else
        echo "File creation failed!"
        log_message "File creation failed: $filename"
    fi
}

search_file() {
    read -r -p "Enter file name to search: " filename

    if ! valid_name "$filename"; then
        echo "Invalid file name!"
        return
    fi

    if find "$PROJECT" -type f -name "$filename" ; then
        log_message "Search completed: $filename"
    else
        echo "Search failed!"
        log_message "Search failed: $filename"
    fi
}

system_info() {
    echo
    echo "===== SYSTEM INFORMATION ====="

    whoami
    date
    hostname
    pwd
    df -h
    free -h

    log_message "System information displayed"
}

create_backup() {
    SOURCE="$PROJECT/Test_Management"
     if [ ! -d "$SOURCE" ]; then
        echo "Source directory does not exist!"
        log_message "Backup failed: source directory missing"
        return
    fi

    BACKUP="menu_backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
    BACKUP_PATH="$BACKUP_DIR/$BACKUP"

    counter=1
    while [ -e "$BACKUP_PATH" ]; do
        BACKUP="menu_backup_$(date +%Y-%m-%d_%H-%M-%S)_$counter.tar.gz"
        BACKUP_PATH="$BACKUP_DIR/$BACKUP"
        counter=$((counter + 1))
    done

    if tar -czf "$BACKUP_PATH" \
            -C "$(dirname "$SOURCE")" \
            "$(basename "$SOURCE")"; then

        echo "Backup created successfully!"
        echo "Backup path: $BACKUP_PATH"
        log_message "Backup created: $BACKUP_PATH"
    else
        echo "Backup failed!"
        rm -f "$BACKUP_PATH"
        log_message "Backup failed"
    fi
}

show_menu() {
    echo
    echo "========== OS PROJECT MENU =========="
    echo "1. Create Directory"
    echo "2. Create File"
    echo "3. Search for File"
    echo "4. Display System Information"
    echo "5. Create Backup"
    echo "6. Exit"
    echo "====================================="
}

while true
do
    show_menu

    read -r -p "Choose an option (1-6): " choice

    case "$choice" in
        1)
            create_directory
            ;;
        2)
            create_file
            ;;
        3)
            search_file
            ;;
        4)
            system_info
            ;;
        5)
            create_backup
            ;;
        6)
            echo "Exiting program..."
            log_message "Program closed"
            break
            ;;
        *)
            echo "Invalid choice! Please try again."
            ;;
    esac
done

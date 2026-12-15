
#!/bin/bash

# Script 5: Backup and Restore

SOURCE="$HOME/OS_Project/Test_Management"
BACKUP_DIR="$HOME/OS_Project/Backups"
REPORT="$HOME/OS_Project/reports/backup_report.txt"
RESTORE_DIR="$HOME/OS_Project/Restored_Test_Management"

mkdir -p "$BACKUP_DIR"
mkdir -p "$HOME/OS_Project/reports"

echo "===== BACKUP AND RESTORE REPORT =====" >> "$REPORT"

prepare_test_directory() {
    mkdir -p "$SOURCE" #test_menagement 

    if [ ! -f "$SOURCE/file1.txt" ]; then # condition: file missing
        echo "This is test file 1" > "$SOURCE/file1.txt"
    fi

    if [ ! -f "$SOURCE/file2.txt" ]; then
        echo "This is test file 2" > "$SOURCE/file2.txt"
    fi

    echo "Test directory is ready!"
}

create_backup() {
    if [ -d "$SOURCE" ]; then

        BACKUP_NAME="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"  #  implement date time,name with specific way
        BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

        counter=1
        while [ -e "$BACKUP_PATH" ]; do# name taken? retry loop beyfdal mkamel l had ma 2 ysed
            BACKUP_NAME="backup_$(date +%Y-%m-%d_%H-%M-%S)_$counter.tar.gz"
            BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"
            counter=$((counter + 1))
        done
# tar: c=create, z=gzip, f=file, -C=enter folder first
        if tar -czf "$BACKUP_PATH" \
            -C "$(dirname "$SOURCE")" \
            "$(basename "$SOURCE")"; then

            echo "Backup created successfully!"
            echo "$BACKUP_PATH"
            echo "Backup created: $BACKUP_PATH" >> "$REPORT"
        else
            echo "Backup failed!"
            rm -f "$BACKUP_PATH" # delete 
            echo "Backup failed!" >> "$REPORT"
        fi

    else
        echo "Error: Source directory does not exist!"
        echo "Backup failed: Source directory does not exist!" >> "$REPORT"
    fi
}

list_backups() {
    echo
    echo "Available backups:"
    ls -lh "$BACKUP_DIR" # print list long foemat readable_human 
}

restore_backup() {
    backups=("$BACKUP_DIR"/backup_*.tar.gz)  # array 

    if [ ! -f "${backups[0]}" ]; then
        echo "No backups available!"
        echo "Restore failed: No backups available!" >> "$REPORT"
        return
    fi

    echo "Choose a backup to restore:"
    select backup in "${backups[@]}"; do  # first element in array to sure all copies have one group
        if [ -n "$backup" ]; then  # not empty

            mapfile -t files < <(tar -tzf "$backup" | grep -v '/$') # list files into array

            if [ ${#files[@]} -eq 0 ]; then 
                echo "No files found in this backup!"
                break
            fi

            echo "Choose a file to restore:"
            select selected_file in "${files[@]}"; do# sure that copies have files
                if [ -n "$selected_file" ]; then

                    mkdir -p "$RESTORE_DIR"

                    if tar -xzf "$backup" -C "$RESTORE_DIR" "$selected_file"; then # x=extract one file in folder
                        echo "Restore completed successfully!"
                        echo "Restored file: $selected_file"
                        echo "Restored in: $RESTORE_DIR"
                        echo "Restored: $selected_file from $backup" >> "$REPORT"
                    else
                        echo "Restore failed!"
                        echo "Restore failed: $selected_file" >> "$REPORT"
                    fi

                    break
                else
                    echo "Invalid choice. Try again."
                fi
            done

            break
        else
            echo "Invalid choice. Try again."
        fi
    done
}

while true; do
    echo
    echo "1. Prepare Test Directory"
    echo "2. Create Backup"
    echo "3. Restore Backup"
    echo "4. List Backups"
    echo "5. Exit"

    read -p "Enter your choice: " choice

    case "$choice" in
    1) prepare_test_directory ;;
    2) create_backup ;;
    3) restore_backup ;;
    4) list_backups ;;
    5) echo "Exiting program..."; break ;;
    *) echo "Invalid choice!" ;;
    esac
done 

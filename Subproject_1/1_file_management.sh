#!/bin/bash

# Script 1: File and Directory Management

PROJECT="$HOME/OS_Project"
SOURCE="$PROJECT/Source"
DESTINATION="$PROJECT/Destination"
DOCUMENTS="$PROJECT/Documents"

# Create main project directory and subdirectories
mkdir -p "$SOURCE" "$DESTINATION" "$DOCUMENTS"
#mkdir -p "$PROJECT"/{Source,Destination,Documents}
echo "===== FILE MANAGEMENT SYSTEM ====="

# Create sample files if they do not already exist
if [ ! -f "$SOURCE/sample1.txt" ]; then
    echo "This is sample file 1." > "$SOURCE/sample1.txt"
fi

if [ ! -f "$SOURCE/sample2.txt" ]; then
    echo "This is sample file 2." > "$SOURCE/sample2.txt"
fi

if [ ! -f "$SOURCE/test_to_delete.txt" ]; then
    echo "This file is created for deletion testing." > "$SOURCE/test_to_delete.txt"
fi

if [ ! -f "$DOCUMENTS/notes.txt" ]; then
    echo "Operating Systems Project Notes." > "$DOCUMENTS/notes.txt"
fi

echo
echo "Project structure initialized successfully!"
echo "Main directory: $PROJECT"

# Display directory structure
show_structure() {
    echo
    echo "===== DIRECTORY STRUCTURE ====="

    find "$PROJECT" -print
}
# Copy a file
copy_file() {
    read -p "Enter source file name: " filename

    source_file="$SOURCE/$filename"
    destination_file="$DESTINATION/$filename"

    if [ -f "$source_file" ]; then
        if [ -e "$destination_file" ]; then
            echo "Destination file already exists!"
        else
            cp "$source_file" "$destination_file"

            if [ $? -eq 0 ]; then
                echo "File copied successfully!"
            else
                echo "Copy failed!"
            fi
        fi
    else
        echo "Source file not found!"
    fi
}

# Move a file
move_file() {
    read -p "Enter file name to move: " filename

    source_file="$SOURCE/$filename"
    destination_file="$DESTINATION/$filename"

    if [ -f "$source_file" ]; then
        if [ -e "$destination_file" ]; then
            echo "Destination file already exists!"
        else
            mv "$source_file" "$destination_file"

            if [ $? -eq 0 ]; then
                echo "File moved successfully!"
            else
                echo "Move failed!"
            fi
        fi
    else
        echo "Source file not found!"
    fi
}

# Rename a file
rename_file() {
    read -p "Enter current file name: " old_name
    read -p "Enter new file name: " new_name

    old_path="$DOCUMENTS/$old_name"
    new_path="$DOCUMENTS/$new_name"

    if [ -f "$old_path" ]; then
        if [ -e "$new_path" ]; then
            echo "New file name already exists!"
        else
            mv "$old_path" "$new_path"

            if [ $? -eq 0 ]; then
                echo "File renamed successfully!"
            else
                echo "Rename failed!"
            fi
        fi
    else
        echo "File not found!"
    fi
}

# Delete the designated test file
delete_test_file() {
    test_file="$SOURCE/test_to_delete.txt"

    if [ -f "$test_file" ]; then
        read -p "Are you sure you want to delete the test file? (y/n): " confirm

        if [ "$confirm" = "y" ]; then
            rm "$test_file"

            if [ $? -eq 0 ]; then
                echo "Test file deleted successfully!"
            else
                echo "Deletion failed!"
            fi
        else
            echo "Deletion cancelled."
        fi
    else
        echo "Test file does not exist!"
    fi
}

# Demonstrate absolute and relative paths
show_paths() {
    echo
    echo "===== PATH DEMONSTRATION ====="

    echo "Absolute path:"
    echo "$SOURCE/sample1.txt"

    echo
    echo "Relative path:"
    echo "Source/sample1.txt"

    echo
    echo "Current project directory:"
    cd "$PROJECT" || return
    pwd
}

# Display file information
file_information() {
    read -p "Enter file name from Source: " filename

    file_path="$SOURCE/$filename"

    if [ -f "$file_path" ]; then
        ls -lh "$file_path"
       # stat "$file_path"
    else
        echo "File not found!"
    fi
}

# Main menu
while true
do
    echo
    echo "========== FILE MANAGEMENT MENU =========="
    echo "1. Create a new file"
    echo "2. Create a new directory"
    echo "3. Display directory structure"
    echo "4. Copy a file"
    echo "5. Move a file"
    echo "6. Rename a file"
    echo "7. Delete test file"
    echo "8. Show file information"
    echo "9. Demonstrate absolute and relative paths"
    echo "10. Exit"
    echo "=========================================="

    read -p "Enter your choice: " choice

    case "$choice" in
        1)
            read -p "Enter file name: " filename

            if [ -e "$SOURCE/$filename" ]; then
                echo "File already exists!"
            else
                touch "$SOURCE/$filename"

                if [ $? -eq 0 ]; then
                    echo "File created successfully!"
                else
                    echo "File creation failed!"
                fi
            fi
            ;;

        2)
            read -p "Enter directory name: " dirname

            if [ -d "$PROJECT/$dirname" ]; then
                echo "Directory already exists!"
            else
                mkdir "$PROJECT/$dirname"

                if [ $? -eq 0 ]; then
                    echo "Directory created successfully!"
                else
                    echo "Directory creation failed!"
                fi
            fi
            ;;

        3)
            show_structure
            ;;

        4)
            copy_file
            ;;

        5)
            move_file
            ;;

        6)
            rename_file
            ;;

        7)
            delete_test_file
            ;;

        8)
            file_information
            ;;

        9)
            show_paths
            ;;

        10)
            echo "Exiting File Management System..."
            break
            ;;

        *)
            echo "Invalid choice! Please try again."
            ;;
    esac
done


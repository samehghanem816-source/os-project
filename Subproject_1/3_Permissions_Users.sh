#!/bin/bash

# Script 3: Permissions and User/Group Management


PROJECT_DIR="$HOME/OS_Project/Permissions_Test" # work folder
REPORT="$HOME/OS_Project/reports/permissions_report.txt"# report path

mkdir -p "$PROJECT_DIR" "$HOME/OS_Project/reports" # -p: no error

echo "===== Permissions and User/Group Management ====="

# Create test files and directories
if [ ! -f "$PROJECT_DIR/test_file.txt" ]; then # condition: file missing
    echo "This is a permissions test file." > "$PROJECT_DIR/test_file.txt"  # write into file
fi

if [ ! -d "$PROJECT_DIR/test_directory" ]; then # condition: no folder
    mkdir "$PROJECT_DIR/test_directory" # create folder
fi

if [ ! -f "$PROJECT_DIR/test_directory/inside.txt" ]; then # condition: no folder
    echo "This file is inside the test directory." > "$PROJECT_DIR/test_directory/inside.txt"
fi

# Display original permissions
echo
echo "===== Original Permissions ====="

ls -l "$PROJECT_DIR" # list with permissions detailss
ls -ld "$PROJECT_DIR/test_directory"  # -d: folder itself see folder not inside it

# Change file permissions using chmod
echo
echo "===== Changing File Permissions ====="

chmod 640 "$PROJECT_DIR/test_file.txt"# owner read write group read other no thing

echo "Permissions changed to 640."
ls -l "$PROJECT_DIR/test_file.txt"

# Change directory permissions
echo
echo "===== Changing Directory Permissions ====="

chmod 750 "$PROJECT_DIR/test_directory"# owner read write implement group read  implement other imp. implement

echo "Directory permissions changed to 750."
ls -ld "$PROJECT_DIR/test_directory"

echo
echo "===== User Information ====="

echo "Current username:"
whoami   # print name

echo
echo "User ID and Group ID:"
id

echo
echo "Groups:"
groups

# Display current user's account information
echo
echo "===== User Account Information ====="
#Command Substitution
getent passwd "$(whoami)" # account details

# Display group information
echo
echo "===== Group Information ====="

getent group "$(id -gn)" # show data Primary Group 

# Explain permission values
echo
echo "===== Permission Explanation ====="

echo "Read (r)  = 4"
echo "Write (w) = 2"
echo "Execute (x) = 1"

echo
echo "Permission 640:"
echo "Owner = Read + Write (6)"
echo "Group = Read (4)"
echo "Others = No permissions (0)"

echo
echo "Permission 750:"
echo "Owner = Read + Write + Execute (7)"
echo "Group = Read + Execute (5)"
echo "Others = No permissions (0)"

# Basic user and group administration commands
echo
echo "===== User and Group Administration Commands ====="

echo "Create user command:"
echo "sudo useradd username"

echo "Create group command:"
echo "sudo groupadd groupname"

echo "Add user to group command:"
echo "sudo usermod -aG groupname username"#Supplementary Groups

echo "Display user information command:"
echo "id username"

echo "Display group information command:"
echo "getent group groupname"

echo
echo "Note: Administrative commands are displayed only."
echo "No system users or groups were modified."

# Save report
{
    echo "===== PERMISSIONS AND USER/GROUP REPORT ====="
    echo
    echo "Date: $(date)"
    echo
    echo "===== File Permissions ====="
    ls -l "$PROJECT_DIR/test_file.txt"
    ls -ld "$PROJECT_DIR/test_directory"
    echo
    echo "===== Stat Information ====="
    stat "$PROJECT_DIR/test_file.txt"
    echo
    echo "===== User Information ====="
    whoami
    id
    groups
    echo
    echo "===== User Account ====="
    getent passwd "$(whoami)"
    echo
    echo "===== Group Information ====="
    getent group "$(id -gn)"
    echo
    echo "===== Permission Explanation ====="
    echo "640 = Owner read/write, group read, others none"
    echo "750 = Owner read/write/execute, group read/execute, others none"
    echo
    echo "===== Administration Commands ====="
    echo "sudo useradd username"
    echo "sudo groupadd groupname"
    echo "sudo usermod -aG groupname username"
    echo "id username"
    echo "getent group groupname"
    echo
    echo "No system users or groups were modified."
} > "$REPORT"

echo
echo "Report saved to:"
echo "$REPORT"

echo
echo "Script completed successfully."

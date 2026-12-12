#!/bin/bash

# Script 3: Permissions and User/Group Management

#set -u

PROJECT_DIR="$HOME/OS_Project/Permissions_Test"
REPORT="$HOME/OS_Project/reports/permissions_report.txt"

mkdir -p "$PROJECT_DIR" "$HOME/OS_Project/reports"

echo "===== Permissions and User/Group Management ====="

# Create test files and directories
if [ ! -f "$PROJECT_DIR/test_file.txt" ]; then
    echo "This is a permissions test file." > "$PROJECT_DIR/test_file.txt"
fi

if [ ! -d "$PROJECT_DIR/test_directory" ]; then
    mkdir "$PROJECT_DIR/test_directory"
fi

if [ ! -f "$PROJECT_DIR/test_directory/inside.txt" ]; then
    echo "This file is inside the test directory." > "$PROJECT_DIR/test_directory/inside.txt"
fi

# Display original permissions
echo
echo "===== Original Permissions ====="

ls -l "$PROJECT_DIR"
ls -ld "$PROJECT_DIR/test_directory"

# Change file permissions using chmod
echo
echo "===== Changing File Permissions ====="

chmod 640 "$PROJECT_DIR/test_file.txt"

echo "Permissions changed to 640."
ls -l "$PROJECT_DIR/test_file.txt"

# Change directory permissions
echo
echo "===== Changing Directory Permissions ====="

chmod 750 "$PROJECT_DIR/test_directory"

echo "Directory permissions changed to 750."
ls -ld "$PROJECT_DIR/test_directory"

# Display permissions using stat
#echo
#echo "===== Stat Information ====="

#stat "$PROJECT_DIR/test_file.txt"

# Display user information
echo
echo "===== User Information ====="

echo "Current username:"
whoami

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
getent passwd "$(whoami)"

# Display group information
echo
echo "===== Group Information ====="

getent group "$(id -gn)"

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
echo "sudo usermod -aG groupname username"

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

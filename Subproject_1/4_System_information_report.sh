#!/bin/bash

# Script 4: System Information Report

REPORT="$HOME/OS_Project/reports/system_report.txt"

mkdir -p "$HOME/OS_Project/reports"

# Create report file
echo "===== SYSTEM INFORMATION REPORT =====" > "$REPORT"

# Function to display and save command output
run_command() {
    echo
    echo "===== $1 ====="
    echo "===== $1 =====" >> "$REPORT"

    shift

    "$@" | tee -a "$REPORT"
}

echo "===== System Information Report ====="

# Current user
run_command "Current User" whoami

# Current date and time
run_command "Date and Time" date

# Computer hostname
run_command "Hostname" hostname

# Current directory
run_command "Current Directory" pwd

# Disk usage
run_command "Disk Space" df -h

# Memory usage
run_command "Memory Information" free -h

# Running processes
run_command "Running Processes" ps aux

echo
echo "Report saved successfully."
echo "$REPORT"

echo
echo "Script completed successfully."

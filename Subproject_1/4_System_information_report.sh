#!/bin/bash

# Script 4: System Information Report

REPORT="$HOME/OS_Project/reports/system_report.txt"

mkdir -p "$HOME/OS_Project/reports"

# Create report file
echo "===== SYSTEM INFORMATION REPORT =====" > "$REPORT"

# Function to display and save command output
run_command() {
    echo
    echo "===== $1 =====" # = first argument
    echo "===== $1 =====" >> "$REPORT"

    shift #remve all ,make him first

    "$@" | tee -a "$REPORT"# $@ = every thing separately,tee=show result at sreen&file,-a =add not clear
}

echo "===== System Information Report ====="

# Current user
run_command "Current User" whoami

# Current date and time
run_command "Date and Time" date

# print name device name 
run_command "Hostname" hostname

# Current directory
run_command "Current Directory" pwd

# Disk usage
run_command "Disk Space" df -h # df = disk free=mesaha, -h = readable miga giga

# Memory usage
run_command "Memory Information" free -h   # free = memory, -h = readable

# Running processes
run_command "Running Processes" ps 

echo
echo "Report saved successfully."
echo "$REPORT"

echo
echo "Script completed successfully."

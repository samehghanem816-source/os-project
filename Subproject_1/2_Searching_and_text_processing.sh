#!/bin/bash

# Script 2: Searching and Text Processing

PROJECT_DIR="$HOME/OS_Project/Search_Test" # work folder
REPORT="$HOME/OS_Project/reports/search_report.txt"  # report path

mkdir -p "$PROJECT_DIR" "$HOME/OS_Project/reports"  # -p: no error

echo "===== Searching and Text Processing ====="

# Create sample text files
#  heredoc: write file
cat > "$PROJECT_DIR/file1.txt" << EOF
Linux is an operating system.
Linux is powerful.
Bash is used in Linux.
Operating systems manage hardware.
EOF

cat > "$PROJECT_DIR/file2.txt" << EOF
Linux commands are useful.
Bash scripts automate tasks.
Linux supports multiple users.
Text processing is important.
EOF

cat > "$PROJECT_DIR/file3.log" << EOF
System started.
User logged in.
Linux system is running.
Error test message.
EOF

# Start report
{
    echo "===== SEARCH AND TEXT PROCESSING REPORT =====" 
    echo
    echo "Date: $(date)" # run date here
    echo
} > "$REPORT"  # block: overwrite

# Search for files by name
echo
echo "===== Find files by name ====="

find "$PROJECT_DIR" -name "file1.txt" # find by name

{
    echo "===== Find files by name ====="
    find "$PROJECT_DIR" -name "file1.txt"
    echo
} >> "$REPORT"

# Search for files by extension
echo
echo "===== Find text files ====="

find "$PROJECT_DIR" -name "*.txt" # all .txt files

{
    echo "===== Find text files ====="
    find "$PROJECT_DIR" -name "*.txt"
    echo
} >> "$REPORT"

# Search for a word using grep
echo
echo "===== Search for Linux ====="

grep -n "Linux" "$PROJECT_DIR"/*.txt # search + line number

{
    echo "===== Search for Linux ====="
    grep -n "Linux" "$PROJECT_DIR"/*.txt
    echo
} >> "$REPORT"

# Display first lines using head
echo
echo "===== Head ====="

head -n 2 "$PROJECT_DIR/file1.txt" # first 2 lines

{
    echo "===== Head ====="
    head -n 2 "$PROJECT_DIR/file1.txt"
    echo
} >> "$REPORT"

# Display last lines using tail
echo
echo "===== Tail ====="

tail -n 2 "$PROJECT_DIR/file2.txt"  # last 2 lines

{
    echo "===== Tail ====="
    tail -n 2 "$PROJECT_DIR/file2.txt"
    echo
} >> "$REPORT"

# Sort words
echo
echo "===== Sort ====="

sort "$PROJECT_DIR/file1.txt" # sort lines

{
    echo "===== Sort ====="
    sort "$PROJECT_DIR/file1.txt"
    echo
} >> "$REPORT"

# Count repeated lines using sort and uniq using pipes 
echo
echo "===== Sort and Uniq ====="

sort "$PROJECT_DIR/file1.txt" | uniq -c #uniq remove similar c count,range num w each 

{
    echo "===== Sort and Uniq ====="
    sort "$PROJECT_DIR/file1.txt" | uniq -c
    echo
} >> "$REPORT"

# Count lines, words, and characters
echo
echo "===== Word Count ====="

wc "$PROJECT_DIR/file1.txt" # lines, words, bytes

{
    echo "===== Word Count ====="
    wc "$PROJECT_DIR/file1.txt"
    echo
} >> "$REPORT"

# Count matching lines
echo
echo "===== Count Linux matching lines ====="

grep -c "Linux" "$PROJECT_DIR"/*.txt # search about txt in file print lines in

{
    echo "===== Count Linux matching lines ====="
    grep -c "Linux" "$PROJECT_DIR"/*.txt
    echo
} >> "$REPORT"

# Count text files
echo
echo "===== Count text files ====="

find "$PROJECT_DIR" -name "*.txt" | wc -l # return count files

{
    echo "===== Count text files ====="
    find "$PROJECT_DIR" -name "*.txt" | wc -l
    echo
} >> "$REPORT"

# Demonstrate pipeline
echo
echo "===== Pipeline Example ====="

cat "$PROJECT_DIR"/*.txt | grep "Linux" | sort # read, filter, sort   #twsel awamer ganb ba3d

{
    echo "===== Pipeline Example ====="
    cat "$PROJECT_DIR"/*.txt | grep "Linux" | sort
    echo
} >> "$REPORT"

echo
echo "Report saved successfully to:"
echo "$REPORT"

echo
echo "Script completed successfully."

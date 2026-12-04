
#!/bin/bash

# Author: Mohan
# Roll Number: 2601730153
# Purpose: Generate System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Mohan"
echo "Roll Number: 2601730153"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION"
echo "CPU Model: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
echo "CPU Cores: $(nproc)"
echo "------------------------------------------"

echo "MEMORY INFORMATION"
free -h | awk '/^Mem:/ {
    printf "Total Memory: %s\n", $2
    printf "Used Memory: %s\n", $3
}'
echo "------------------------------------------"

echo "TOP 3 PROCESSES BY CPU USAGE"
ps aux --sort=-%cpu | head -4
echo "------------------------------------------"

echo "Report generated successfully."
echo "=========================================="

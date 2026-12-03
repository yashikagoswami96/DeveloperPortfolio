#!/bin/bash

# Author: Yashika Goswami
# Purpose: Display system information report

echo "===================================="
echo "       SYSTEM INFORMATION REPORT"
echo "===================================="

echo "Name: Yashika Goswami"
echo "Roll Number: 2601410053"
echo "Date: $(date)"

echo ""
echo "CPU INFORMATION"
lscpu | grep -E 'Model name|^CPU\(s\):'

echo ""
echo "MEMORY INFORMATION"
free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."


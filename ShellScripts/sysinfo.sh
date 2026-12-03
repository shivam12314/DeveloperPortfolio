
#!/bin/bash

# Author: Shivam
# Project: Developer Portfolio - System Information

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: Shivam"
echo "Roll Number: YOUR_ROLL_NUMBER"
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU INFORMATION:"
lscpu | grep "Model name" | head -1
echo "CPU Cores: $(nproc)"
echo "------------------------------------------"

echo "MEMORY INFORMATION:"
free -h | awk 'NR==2 {
    printf "Total Memory: %s\nUsed Memory: %s\n", $2, $3
}'
echo "------------------------------------------"

echo "TOP 3 CPU CONSUMING PROCESSES:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
echo "------------------------------------------"

echo "       END OF SYSTEM REPORT"
echo "=========================================="

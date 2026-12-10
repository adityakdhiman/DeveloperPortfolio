
#!/bin/bash

# Student Name: Aditya Kumar Dhiman
# Roll Number: 77
# Date: 10-12-2026
# Script: System Information Report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo ""
echo "[CPU INFORMATION]"
grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2

echo ""
echo "[PHYSICAL CPU CORES]"
lscpu | awk -F: '/Core\(s\) per socket/ {cores=$2} /Socket\(s\)/ {sockets=$2} END {print cores*sockets}'

echo ""
echo "[LOGICAL CPU COUNT]"
nproc

echo ""
echo "[MEMORY INFORMATION]"
free -h

echo ""
echo "[TOP 3 PROCESSES BY CPU USAGE]"
ps aux --sort=-%cpu | head -4

echo ""
echo "======================================"
echo " Script executed successfully!"
echo "======================================"


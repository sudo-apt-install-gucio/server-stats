#!/bin/bash

echo "===== Server Stats ====="

# CPU
CPU_IDLE=$(grep 'cpu ' /proc/stat | awk '{print $5}')
CPU_TOTAL=$(grep 'cpu ' /proc/stat | awk '{print $2+$3+$4+$5+$6+$7+$8}')
CPU_USAGE=$((100 * (CPU_TOTAL - CPU_IDLE) / CPU_TOTAL))
echo "CPU usage: ${CPU_USAGE}%"

# Memory
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_USED=$(free -m | awk '/Mem:/ {print $3}')
MEM_PERCENT=$(( 100 * MEM_USED / MEM_TOTAL ))
echo "Memory: ${MEM_USED}MB / ${MEM_TOTAL}MB (${MEM_PERCENT}%)"

# Disk
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')
DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_PERCENT=$(df -h / | awk 'NR==2 {print $5}')
echo "Disk: ${DISK_USED} / ${DISK_TOTAL} (${DISK_PERCENT})"

# Top 5 CPU processes
echo "Top 5 CPU processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

# Top 5 Memory processes
echo "Top 5 Memory processes:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

#!/bin/bash

echo "========================================"
echo "      SERVER PERFORMANCE STATS"
echo "========================================"

# -------------------------------
# CPU Usage
# -------------------------------

echo ""
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"

# -------------------------------
# Memory Usage
# -------------------------------

echo ""
echo "Memory Usage:"

memory=$(free -m | grep Mem)

total_memory=$(echo $memory | awk '{print $2}')
used_memory=$(echo $memory | awk '{print $3}')
free_memory=$(echo $memory | awk '{print $4}')

memory_percentage=$((used_memory * 100 / total_memory))

echo "Total Memory : ${total_memory} MB"
echo "Used Memory  : ${used_memory} MB"
echo "Free Memory  : ${free_memory} MB"
echo "Memory Usage : ${memory_percentage}%"

# -------------------------------
# Disk Usage
# -------------------------------

echo ""
echo "Disk Usage:"

disk=$(df -h / | tail -1)

total_disk=$(echo $disk | awk '{print $2}')
used_disk=$(echo $disk | awk '{print $3}')
free_disk=$(echo $disk | awk '{print $4}')
disk_percentage=$(echo $disk | awk '{print $5}')

echo "Total Disk : $total_disk"
echo "Used Disk  : $used_disk"
echo "Free Disk  : $free_disk"
echo "Disk Usage : $disk_percentage"

# -------------------------------
# Top 5 CPU Processes
# -------------------------------

echo ""
echo "Top 5 Processes by CPU Usage"

ps -eo pid,comm,%cpu --sort=-%cpu | head -6

# -------------------------------
# Top 5 Memory Processes
# -------------------------------

echo ""
echo "Top 5 Processes by Memory Usage"

ps -eo pid,comm,%mem --sort=-%mem | head -6

# -------------------------------
# Extra Information
# -------------------------------

echo ""
echo "Operating System"

grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'

echo ""
echo "System Uptime"

uptime -p

echo ""
echo "Load Average"

uptime | awk -F'load average:' '{print $2}'

echo ""
echo "Logged-in Users"

who

echo ""
echo "========================================"
echo "          END OF REPORT"
echo "========================================"

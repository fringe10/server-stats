#!/bin/bash

echo "================================"
echo "       SERVER STATISTICS"
echo "================================"

# CPU Usage

read cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

IDLE1=$((idle + iowait))
TOTAL1=$((user + nice + system + idle + iowait + irq + softirq + steal))

sleep 1

read cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

IDLE2=$((idle + iowait))
TOTAL2=$((user + nice + system + idle + iowait + irq + softirq + steal))

IDLE_DIFF=$((IDLE2 - IDLE1))
TOTAL_DIFF=$((TOTAL2 - TOTAL1))

CPU_USAGE=$(awk "BEGIN {printf \"%.2f\", (1 - $IDLE_DIFF / $TOTAL_DIFF) * 100}")

echo ""
echo "CPU USAGE"
echo "Total CPU Usage: $CPU_USAGE%"

# Memory Usage

MEM_TOTAL=$(free -m | awk '/^Mem:/ {print $2}')
MEM_AVAILABLE=$(free -m | awk '/^Mem:/ {print $7}')

MEM_USED=$((MEM_TOTAL - MEM_AVAILABLE))

MEM_PERCENT=$(awk "BEGIN {printf \"%.2f\", ($MEM_USED/$MEM_TOTAL)*100}")

echo ""
echo "MEMORY USAGE"
echo "Total Memory: $MEM_TOTAL MB"
echo "Used Memory: $MEM_USED MB"
echo "Available Memory: $MEM_AVAILABLE MB"
echo "Memory Usage: $MEM_PERCENT%"

# Disk Usage

DISK_TOTAL=$(df -m / | awk 'NR==2 {print $2}')
DISK_USED=$(df -m / | awk 'NR==2 {print $3}')
DISK_AVAILABLE=$(df -m / | awk 'NR==2 {print $4}')
DISK_PERCENT=$(df -m / | awk 'NR==2 {print $5}')

echo ""
echo "DISK USAGE"
echo "Total Disk: $DISK_TOTAL MB"
echo "Used Disk: $DISK_USED MB"
echo "Available Disk: $DISK_AVAILABLE MB"
echo "Disk Usage: $DISK_PERCENT"

# Top 5 Processes by CPU Usage

echo ""
echo "TOP 5 PROCESSES BY CPU USAGE"

ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | awk 'NR==1 || $5 != "ps"' | head -n 6

# Top 5 Processes by Memory Usage

echo ""
echo "TOP 5 PROCESSES BY MEMORY USAGE"

ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -n 6

# System Information

echo ""
echo "========================================"
echo "           SYSTEM INFORMATION"
echo "========================================"

echo "Hostname: $(hostname)"
echo "Operating System: $(grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f2)"
echo "Kernel Version: $(uname -r)"
echo "Uptime: $(uptime -p)"
echo "Current Date: $(date)"
echo "Logged-in Users: $(who | wc -l)"

echo ""
echo "LOAD AVERAGE"
uptime

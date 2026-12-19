#!/bin/bash

# Linux System Health Monitoring Tool

LOG_FILE="$HOME/DevOps/Projects/linux-server-monitoring/logs/system-health.log"

# Create logs directory if missing
mkdir -p "$(dirname "$LOG_FILE")"

# Timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# CPU Usage
CPU=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8}')

# Memory Usage
MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

# Disk Usage
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

# Health status
STATUS="HEALTHY"

if (( $(echo "$CPU > 80" | bc -l) )) || \
   [ "$MEMORY" -gt 80 ] || \
   [ "$DISK" -gt 80 ]; then
    STATUS="WARNING"
fi

# Display report
echo "=================================="
echo "      LINUX HEALTH MONITOR"
echo "=================================="
echo "Time: $TIMESTAMP"
echo "CPU Usage: ${CPU}%"
echo "Memory Usage: ${MEMORY}%"
echo "Disk Usage: ${DISK}%"
echo "----------------------------------"
echo "System Status: $STATUS"
echo "=================================="

# Save report to log
{
    echo "=================================="
    echo "Time: $TIMESTAMP"
    echo "CPU Usage: ${CPU}%"
    echo "Memory Usage: ${MEMORY}%"
    echo "Disk Usage: ${DISK}%"
    echo "System Status: $STATUS"
    echo "=================================="
} >> "$LOG_FILE"
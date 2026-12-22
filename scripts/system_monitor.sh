
#!/bin/bash

# Linux System Monitoring & Automation
# DevOps Portfolio Project 01

# Set alert thresholds
CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

# Report directory
LOG_DIR="$(dirname "$0")/../logs"
mkdir -p "$LOG_DIR"

# Timestamp
TIMESTAMP=$(date '+%Y-%m-%d_%H-%M-%S')
REPORT="$LOG_DIR/system_report_$TIMESTAMP.log"

# CPU usage (idle percentage converted to used percentage)
CPU_IDLE=$(LC_ALL=C mpstat 1 1 | awk '/Average:/ {print $NF}')

if [[ -z "$CPU_IDLE" ]]; then
    CPU_IDLE=$(top -bn1 | awk '/Cpu\(s\)/ {print $8}')
fi

CPU_USAGE=$(awk "BEGIN {printf \"%.0f\", 100-$CPU_IDLE}")

# Memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')
MEMORY_TOTAL=$(free -h | awk '/Mem:/ {print $2}')
MEMORY_AVAILABLE=$(free -h | awk '/Mem:/ {print $7}')

# Disk usage of root filesystem
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')
DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_AVAILABLE=$(df -h / | awk 'NR==2 {print $4}')

# System load
LOAD_AVERAGE=$(uptime | awk -F'load average:' '{print $2}')

# Host information
HOSTNAME=$(hostname)
OS=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')

# Network connectivity
if curl -Is --max-time 5 https://www.google.com >/dev/null 2>&1; then
    NETWORK_STATUS="CONNECTED"
else
    NETWORK_STATUS="DISCONNECTED"
fi

# SSH service check
if systemctl is-active --quiet ssh; then
    SSH_STATUS="RUNNING"
else
    SSH_STATUS="NOT RUNNING"
fi

# Create report
{
    echo "======================================"
    echo "      LINUX SYSTEM HEALTH REPORT"
    echo "======================================"
    echo "Date          : $(date)"
    echo "Hostname      : $HOSTNAME"
    echo "Operating OS  : $OS"
    echo "--------------------------------------"
    echo "CPU Usage     : ${CPU_USAGE}%"
    echo "RAM Usage     : ${MEMORY_USAGE}%"
    echo "RAM Total     : $MEMORY_TOTAL"
    echo "RAM Available : $MEMORY_AVAILABLE"
    echo "Disk Usage    : ${DISK_USAGE}%"
    echo "Disk Total    : $DISK_TOTAL"
    echo "Disk Available: $DISK_AVAILABLE"
    echo "Load Average  : $LOAD_AVERAGE"
    echo "Network       : $NETWORK_STATUS"
    echo "SSH Service   : $SSH_STATUS"
    echo "--------------------------------------"

    if (( CPU_USAGE >= CPU_THRESHOLD )); then
        echo "WARNING: High CPU usage!"
    else
        echo "CPU Status: NORMAL"
    fi

    if (( MEMORY_USAGE >= MEMORY_THRESHOLD )); then
        echo "WARNING: High memory usage!"
    else
        echo "Memory Status: NORMAL"
    fi

    if (( DISK_USAGE >= DISK_THRESHOLD )); then
        echo "WARNING: High disk usage!"
    else
        echo "Disk Status: NORMAL"
    fi

    echo "======================================"

} > "$REPORT"

# Display report
cat "$REPORT"

echo
echo "Report saved to: $REPORT"

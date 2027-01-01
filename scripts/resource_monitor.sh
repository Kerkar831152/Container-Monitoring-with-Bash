#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/resource.log"
CONFIG_FILE="$PROJECT_DIR/config/thresholds.conf"

mkdir -p "$LOG_DIR"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "ERROR: Threshold configuration not found."
    exit 1
fi

source "$CONFIG_FILE"

if ! docker info > /dev/null 2>&1; then
    echo "ERROR: Docker is not available."
    exit 1
fi

echo "===================================="
echo "       CONTAINER RESOURCE MONITOR"
echo "===================================="

while IFS='|' read -r name cpu memory mem_percent
do
    cpu_value="${cpu%\%}"
    memory_value="${mem_percent%\%}"

    echo ""
    echo "Container: $name"
    echo "CPU: $cpu"
    echo "Memory: $memory"

    if awk "BEGIN {exit !($cpu_value > $CPU_THRESHOLD)}"; then
        echo "ALERT: High CPU usage in $name"
    fi

    if awk "BEGIN {exit !($memory_value > $MEMORY_THRESHOLD)}"; then
        echo "ALERT: High memory usage in $name"
    fi

    {
        echo "Timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Container: $name | CPU: $cpu | Memory: $memory | Memory %: $mem_percent"

        if awk "BEGIN {exit !($cpu_value > $CPU_THRESHOLD)}"; then
            echo "ALERT: High CPU usage in $name"
        fi

        if awk "BEGIN {exit !($memory_value > $MEMORY_THRESHOLD)}"; then
            echo "ALERT: High memory usage in $name"
        fi

        echo "------------------------------------"
    } >> "$LOG_FILE"

done < <(
    docker stats --no-stream \
        --format '{{.Name}}|{{.CPUPerc}}|{{.MemUsage}}|{{.MemPerc}}'
)

echo ""
echo "Resource check complete."
echo "Log: $LOG_FILE"

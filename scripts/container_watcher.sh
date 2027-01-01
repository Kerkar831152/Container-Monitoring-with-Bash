#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_FILE="$PROJECT_DIR/logs/container_events.log"

INTERVAL=15

declare -A PREVIOUS_STATES

echo "===================================="
echo "       CONTAINER WATCHER"
echo "===================================="
echo "Monitoring interval: ${INTERVAL} seconds"
echo "Press Ctrl+C to stop."
echo ""

if ! docker info > /dev/null 2>&1; then
    echo "ERROR: Docker is unavailable."
    exit 1
fi

while true
do
    CURRENT_STATES=()

    while IFS='|' read -r name state
    do
        [ -z "$name" ] && continue

        CURRENT_STATES["$name"]="$state"

        if [ -z "${PREVIOUS_STATES[$name]+exists}" ]; then
            message="NEW CONTAINER: $name ($state)"
            echo "$message"
            echo "$(date '+%Y-%m-%d %H:%M:%S') | $message" >> "$LOG_FILE"

        elif [ "${PREVIOUS_STATES[$name]}" != "$state" ]; then
            message="STATE CHANGE: $name | ${PREVIOUS_STATES[$name]} -> $state"
            echo "$message"
            echo "$(date '+%Y-%m-%d %H:%M:%S') | $message" >> "$LOG_FILE"
        fi

    done < <(
        docker ps -a --format '{{.Names}}|{{.State}}'
    )

    for name in "${!PREVIOUS_STATES[@]}"
    do
        if [ -z "${CURRENT_STATES[$name]+exists}" ]; then
            message="CONTAINER REMOVED: $name"
            echo "$message"
            echo "$(date '+%Y-%m-%d %H:%M:%S') | $message" >> "$LOG_FILE"
        fi
    done

    PREVIOUS_STATES=()
    for name in "${!CURRENT_STATES[@]}"
    do
        PREVIOUS_STATES["$name"]="${CURRENT_STATES[$name]}"
    done

    sleep "$INTERVAL"
done

#!/bin/bash

CONTAINER_STATUS="running"

if [ "$CONTAINER_STATUS" = "running" ]; then
    echo "Container is running."
else
    echo "Container is not running."
fi

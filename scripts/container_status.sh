#!/bin/bash

echo "===================================="
echo "       CONTAINER HEALTH MONITOR"
echo "===================================="

if ! docker info > /dev/null 2>&1
then
    echo "ERROR: Docker is not available."
    exit 1
fi

echo ""
echo "Docker connection: OK"
echo "Checking all containers..."
echo ""

docker ps -a --format "table {{.Names}}\t{{.Image}}\t{{.Status}}"

echo ""
echo "===================================="
echo "          CHECK COMPLETE"
echo "===================================="

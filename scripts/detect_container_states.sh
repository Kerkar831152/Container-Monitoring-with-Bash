#!/bin/bash

echo "===================================="
echo "       CONTAINER STATE DETECTOR"
echo "===================================="

if ! docker info > /dev/null 2>&1
then
    echo "ERROR: Docker is not available."
    exit 1
fi

docker ps -a --format '{{.Names}}|{{.State}}' |
while IFS='|' read -r container_name container_state
do

    if [ "$container_state" = "running" ]
    then
        echo "$container_name : RUNNING"

    elif [ "$container_state" = "exited" ]
    then
        echo "$container_name : STOPPED"

    elif [ "$container_state" = "restarting" ]
    then
        echo "$container_name : RESTARTING"

    elif [ "$container_state" = "created" ]
    then
        echo "$container_name : CREATED"

    elif [ "$container_state" = "paused" ]
    then
        echo "$container_name : PAUSED"

    else
        echo "$container_name : UNKNOWN ($container_state)"
    fi

done

echo "===================================="
echo "          CHECK COMPLETE"
echo "===================================="

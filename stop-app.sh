#!/bin/bash
echo "Stopping app..."

# Stop and remove running containers (data is safe in the volume)
docker stop web-service db-service 2>/dev/null
docker rm web-service db-service 2>/dev/null

echo "App stopped safely. State preserved in persistent volume."

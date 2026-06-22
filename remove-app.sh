#!/bin/bash
echo "Removed app."

# Stop and remove containers
docker stop web-service db-service 2>/dev/null
docker rm web-service db-service 2>/dev/null

# Remove network
docker network rm web_network 2>/dev/null

# Remove persistent named volume
docker volume rm db_data 2>/dev/null

# Remove built image
docker rmi custom-web-app:latest 2>/dev/null

echo "All resources removed successfully."

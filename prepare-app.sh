#!/bin/bash
echo "Preparing application resources..."

# Create custom bridge network
docker network create web_network 2>/dev/null || echo "Network 'web_network' already exists."

# Create named volume for database state persistence
docker volume create db_data 2>/dev/null || echo "Volume 'db_data' already exists."

# Build the custom Flask web application image
echo "Building custom web application image..."
docker build -t custom-web-app:latest ./app

echo "Preparation complete."

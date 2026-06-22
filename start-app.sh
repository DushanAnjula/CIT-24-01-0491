#!/bin/bash
echo "Running app ..."

# 1. Start Database Service (Official Postgres Image)
docker run -d \
  --name db-service \
  --network web_network \
  --restart always \
  -v db_data:/var/lib/postgresql/data \
  -e POSTGRES_DB=mydb \
  -e POSTGRES_USER=user \
  -e POSTGRES_PASSWORD=password \
  postgres:15-alpine

# 2. Start Web Application Service (Custom Image)
docker run -d \
  --name web-service \
  --network web_network \
  --restart always \
  -p 5000:5000 \
  -e DB_HOST=db-service \
  -e DB_NAME=mydb \
  -e DB_USER=user \
  -e DB_PASSWORD=password \
  custom-web-app:latest

echo "The app is available at http://localhost:5000"

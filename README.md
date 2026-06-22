# Web Application Deployment with Docker

## Deployment Requirements
* Docker Engine (v20.10+ recommended)
* Bash shell environment (Linux, macOS, or Git Bash on Windows)

## Application Description
This is a two-tier microservices application consisting of a custom Python Flask front-end/API tier and a PostgreSQL database backend. The application tracks page view counts dynamically inside a persistent SQL table.

## Network and Volume Details
* **Network (`web_network`)**: A private custom Docker bridge network designed to securely isolate container-to-container traffic. 
* **Volume (`db_data`)**: A managed Docker named volume maps to `/var/lib/postgresql/data` within the PostgreSQL container to ensure system states and historical hit counts persist through updates and reboots.

## Container Configuration
* **`db-service`**: Runs the official `postgres:15-alpine` image. Exposes port `5432` internally to the network and maps database states to `db_data`.
* **`web-service`**: Runs a custom image (`custom-web-app:latest`). Maps internal port `5000` to the host machine's port `5000` for client web browser access.

## Instructions
1. Give execution permissions to the scripts: `chmod +x *.sh`
2. Prepare the environment: `./prepare-app.sh`
3. Launch the stack: `./start-app.sh`
4. Access via your web browser at `http://localhost:5000`
5. Spin down the containers: `./stop-app.sh`
6. Clean up everything: `./remove-app.sh`

## Example Workflow
```bash
# Create application resources
./prepare-app.sh
Preparing app

# Run the application
./start-app.sh
Running app ...
The app is available at http://localhost:5000

# Open a web browser and interact with the application

# Pause the application
./stop-app.sh
Stopping app

# Delete all application resources
./remove-app.sh
Removed app.

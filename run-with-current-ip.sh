#!/bin/bash

# Get current public IP
PUBLIC_IP=$(curl -s ifconfig.me)
echo "Current public IP: $PUBLIC_IP"

# Build Docker image with current IP
echo "Building Docker image with IP: $PUBLIC_IP"
docker build --build-arg PUBLIC_IP=$PUBLIC_IP -t ssl-app .

# Run the container
echo "Starting container on port 8443..."
docker run -p 8443:8443 ssl-app

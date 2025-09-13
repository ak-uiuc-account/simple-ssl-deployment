#!/bin/bash

# Get current public IP
echo "Fetching current public IP..."
PUBLIC_IP=$(curl -s https://ifconfig.me || curl -s https://api.ipify.org || echo "localhost")
echo "Current public IP: $PUBLIC_IP"

# Generate certificates with current IP
echo "Generating SSL certificates for: localhost, 127.0.0.1, ::1, $PUBLIC_IP"
mkcert -key-file /app/certs/key.pem -cert-file /app/certs/cert.pem localhost 127.0.0.1 ::1 $PUBLIC_IP

# Start the application
echo "Starting FastAPI application..."
exec uvicorn main:app --host 0.0.0.0 --port 443 --ssl-keyfile /app/certs/key.pem --ssl-certfile /app/certs/cert.pem

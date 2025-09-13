#!/bin/bash

# Get current public IP
echo "Fetching current public IP..."
PUBLIC_IP=$(curl -s https://ifconfig.me 2>/dev/null || curl -s https://api.ipify.org 2>/dev/null || python3 -c "
import requests
try:
    print(requests.get('https://ifconfig.me', timeout=5).text.strip())
except:
    try:
        print(requests.get('https://api.ipify.org', timeout=5).text.strip())
    except:
        print('localhost')
" 2>/dev/null || echo "localhost")
echo "Current public IP: $PUBLIC_IP"

# Generate certificates with current IP
echo "Generating SSL certificates for: localhost, 127.0.0.1, ::1, $PUBLIC_IP"
mkcert -key-file /app/certs/key.pem -cert-file /app/certs/cert.pem localhost 127.0.0.1 ::1 $PUBLIC_IP

# Start the application
echo "Starting FastAPI application..."
exec uvicorn main:app --host 0.0.0.0 --port 443 --ssl-keyfile /app/certs/key.pem --ssl-certfile /app/certs/cert.pem

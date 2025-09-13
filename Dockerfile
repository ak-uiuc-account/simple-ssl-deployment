# Use Python 3.11 slim image
FROM python:3.11-slim

# Install system dependencies including mkcert
RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install mkcert
RUN wget -O mkcert https://github.com/FiloSottile/mkcert/releases/download/v1.4.4/mkcert-v1.4.4-linux-amd64 \
    && chmod +x mkcert \
    && mv mkcert /usr/local/bin/

# Set working directory
WORKDIR /app

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code and startup script
COPY main.py startup.sh ./

# Create certificates directory
RUN mkdir -p /app/certs

# Install mkcert (already done above)
# Certificates will be generated at runtime

# Expose HTTPS port
EXPOSE 443

# Run the startup script that generates certificates and starts the app
CMD ["./startup.sh"]

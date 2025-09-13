from fastapi import FastAPI
import requests
import os

# Create FastAPI app instance
app = FastAPI(title="Simple Uvicorn Server", version="1.0.0")

def get_public_ip():
    """Get the current public IP address"""
    try:
        response = requests.get('https://ifconfig.me', timeout=5)
        return response.text.strip()
    except:
        try:
            response = requests.get('https://api.ipify.org', timeout=5)
            return response.text.strip()
        except:
            return "localhost"  # fallback

@app.get("/")
async def read_root():
    """Root endpoint that returns a simple message"""
    return {"message": "Hello, World! This is a simple uvicorn server running in Docker."}

@app.get("/health")
async def health_check():
    """Health check endpoint"""
    return {"status": "healthy", "message": "Server is running"}

@app.get("/items/{item_id}")
async def read_item(item_id: int, q: str = None):
    """Example endpoint with path parameter and query parameter"""
    return {"item_id": item_id, "q": q}

if __name__ == "__main__":
    import uvicorn
    # Run with SSL certificates (for local development)
    uvicorn.run(
        app, 
        host="0.0.0.0", 
        port=443,
        ssl_keyfile="/app/certs/key.pem",
        ssl_certfile="/app/certs/cert.pem"
    )
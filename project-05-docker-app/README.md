Goal
Run Python app in Docker container using Dockerfile + docker-compose.

## Architecture
Dockerfile -> docker build -> Image -> docker run -> Container
Dockerfile -> Registry stores Image -> Container runs Image

Files
app.py - Python app on port 5000
Dockerfile - Recipe to build Image
docker-compose.yml - Run with one command
How to run
Bash
# Build + Run
docker compose up -d --build

# Check
docker ps

## Dockerfile Explained
Dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY app.py /app/
EXPOSE 5000
CMD ["python3", "app.py"]

## docker-compose.yml Explained
YAML
services:
  web:
    build: .  # Build from local Dockerfile
    ports:
      - "5000:5000"
    restart: unless-stopped

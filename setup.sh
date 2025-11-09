#!/bin/bash

echo "Setting up FastAPI Calculator with PostgreSQL..."

# Build and start services
echo "Starting Docker Compose services..."
docker-compose up --build -d

# Wait for services to be ready
echo "Waiting for services to start..."
sleep 15

# Check if services are running
echo "Checking service status..."
docker-compose ps

echo ""
echo "Setup complete!"
echo "Access pgAdmin at: http://localhost:5050"
echo "  Email: admin@example.com"
echo "  Password: admin"
echo ""
echo "FastAPI app at: http://localhost:8000"
echo ""
echo "To connect to PostgreSQL in pgAdmin:"
echo "  Host: db"
echo "  Port: 5432"
echo "  Database: fastapi_db"
echo "  Username: postgres"
echo "  Password: password"

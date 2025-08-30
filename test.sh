#!/bin/bash

# Complete setup for Docker networking demo

echo "🚀 Setting up Docker Networking Demo..."


# Build and start services
echo "🐳 Building and starting containers..."
docker-compose up --build -d

# Wait for services to be healthy
echo "⏳ Waiting for services to be ready..."
sleep 30

# Test the setup
echo "🧪 Testing the setup..."
curl -s http://localhost:8080/health
curl -s http://localhost:8080/api/demo/networking

echo "✅ Setup complete!"
echo ""
echo "🌐 Access your application:"
echo "  Web App:     http://localhost:8080"
echo "  phpMyAdmin:  http://localhost:8081"
echo ""
echo "📊 Monitor containers:"
echo "  docker-compose logs -f"
echo "  docker-compose ps"
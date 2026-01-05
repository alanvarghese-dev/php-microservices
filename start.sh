#!/bin/bash
echo "Starting PHP Microservices..."
echo "=============================="

# Check Docker
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker."
    exit 1
fi

# Start services
echo "Starting containers..."
docker-compose up -d --build

echo ""
echo "⏳ Waiting for services to initialize..."
sleep 25

echo ""
echo "✅ Services started!"
echo "🌐 Dashboard: http://localhost:8080"
echo "🔧 API: http://localhost:8080/api/"
echo ""
echo "📋 Commands:"
echo "   docker-compose logs -f  # View logs"
echo "   docker-compose ps       # Check status"
echo "   ./stop.sh              # Stop services"

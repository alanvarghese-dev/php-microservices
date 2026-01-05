#!/bin/bash
echo "Testing PHP Microservices..."
echo "============================="

echo "1. Checking containers..."
docker-compose ps

echo ""
echo "2. Testing Frontend (port 8080)..."
curl -s -o /dev/null -w "HTTP Status: %{http_code}\n" http://localhost:8080

echo ""
echo "3. Testing API endpoints..."
curl -s http://localhost:8080/api/ | jq -r '.status' 2>/dev/null || curl -s http://localhost:8080/api/

echo ""
echo "4. Testing database connection..."
docker-compose exec mysql mysql -uapp_user -puserpass123 microservices_db -e "SELECT COUNT(*) as user_count FROM users;" 2>/dev/null || echo "Database test failed"

echo ""
echo "5. Testing load balancer (port 8081)..."
curl -s -o /dev/null -w "Load Balancer HTTP: %{http_code}\n" http://localhost:8081 2>/dev/null || echo "Load balancer not responding"

echo ""
echo "✅ Testing complete!"
echo "Access the dashboard at: http://localhost:8080"

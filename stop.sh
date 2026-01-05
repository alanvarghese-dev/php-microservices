#!/bin/bash
echo "Stopping PHP Microservices..."
docker-compose down
echo ""
echo "✅ Services stopped!"
echo "To remove volumes (deletes database):"
echo "   docker-compose down -v"

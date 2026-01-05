#!/bin/bash
echo "Resetting PHP Microservices..."
echo "This will delete all data!"

read -p "Are you sure? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker-compose down -v
    docker-compose up -d --build
    echo "✅ Reset complete! Services restarted."
fi

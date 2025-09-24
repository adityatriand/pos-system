#!/bin/bash

# Script to install npm packages and automatically rebuild Docker container
# Usage: ./install-and-rebuild.sh package-name

if [ -z "$1" ]; then
    echo "Usage: ./install-and-rebuild.sh <package-name>"
    echo "Example: ./install-and-rebuild.sh chart.js vue-chartjs"
    exit 1
fi

echo "📦 Installing packages: $@"

# Navigate to frontend directory
cd frontend

# Install the package(s)
npm install "$@"

# Go back to project root
cd ..

echo "🔄 Rebuilding and restarting frontend container..."

# Stop the frontend container
docker-compose stop frontend

# Remove the container to force rebuild
docker-compose rm -f frontend

# Rebuild and start the frontend container
docker-compose up -d --build frontend

echo "✅ Installation complete! Frontend container rebuilt and restarted."
echo "🌐 Frontend should be available at http://localhost:3000"

# Show container logs for verification
echo "📝 Container logs:"
docker-compose logs -f frontend
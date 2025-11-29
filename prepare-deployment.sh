#!/bin/bash
# Deployment preparation script

echo "Preparing application for deployment..."

# Clean up any existing build artifacts and node_modules
echo "Cleaning existing node_modules and build directories..."
rm -rf ./frontend/node_modules ./frontend/build
rm -rf ./backend/node_modules

# Install only production dependencies for backend
echo "Installing production dependencies for backend..."
cd backend
npm ci --only=production
cd ..

# Build the frontend for production (this creates optimized, minified assets)
echo "Building frontend for production..."
cd frontend
npm ci  # Install all dependencies first to run build
npm run build
# Now remove the heavy dev dependencies to reduce size for deployment
rm -rf node_modules
cd ..

echo "Deployment preparation complete!"
echo ""
echo "To deploy using Docker:"
echo "  1. docker-compose up --build"
echo ""
echo "To deploy files manually:"
echo "  Backend: contents of ./backend (with node_modules)"
echo "  Frontend: contents of ./frontend/build (serve via web server)"
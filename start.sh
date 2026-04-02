#!/bin/bash
# Emotion Chat - Setup and Run Script for Unix/Linux/Mac

echo ""
echo "========================================"
echo "  Emotion Chat - Setup & Run"
echo "========================================"
echo ""

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    echo ""
    npm install
    if [ $? -ne 0 ]; then
        echo ""
        echo "ERROR: Failed to install dependencies."
        echo "Please ensure Node.js and npm are installed."
        echo "Download from: https://nodejs.org/"
        exit 1
    fi
    echo ""
    echo "Dependencies installed successfully!"
    echo ""
else
    echo "Dependencies already installed."
    echo ""
fi

echo "Starting development server..."
echo ""
echo "The app will open at: http://localhost:8080/"
echo ""
echo "Press Ctrl+C to stop the server."
echo ""

npm run dev

#!/bin/bash

# Face Recognition Attendance System - Quick Setup Script
# This script helps you quickly set up and run the dashboard

echo "🚀 Face Recognition Attendance System Setup"
echo "=========================================="

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8 or higher."
    exit 1
fi

# Check if pip is installed
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 is not installed. Please install pip3."
    exit 1
fi

echo "✅ Python 3 found"

# Install dependencies
echo "📦 Installing dependencies..."
if [ -f "requirements.txt" ]; then
    pip3 install -r requirements.txt
    echo "✅ Dependencies installed"
else
    echo "❌ requirements.txt not found"
    exit 1
fi

# Create necessary directories
mkdir -p db logs static templates

# Check if database exists, if not initialize it
if [ ! -f "db/app.db" ]; then
    echo "🗄️  Initializing database..."
    python3 -c "
import sqlite3
from main import Base, engine
Base.metadata.create_all(bind=engine)
print('Database initialized successfully')
"
fi

echo "🎯 Setup complete!"
echo ""
echo "🌟 Starting the Face Recognition Dashboard..."
echo "   Dashboard URL: http://localhost:8001"
echo "   API Documentation: http://localhost:8001/docs"
echo ""
echo "📋 Default Admin Credentials:"
echo "   Username: admin"
echo "   Password: admin"
echo ""
echo "🚨 IMPORTANT: Change the default admin password after first login!"
echo ""

# Start the server
echo "Starting server on port 8001..."
python3 -m uvicorn main:app --host 0.0.0.0 --port 8001 --reload

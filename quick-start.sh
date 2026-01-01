# Quick Start Script for Zomato Review ETL POC

#!/bin/bash

echo "🚀 Starting Zomato Review ETL and Enrichment POC"
echo "================================================="

# Check if Python is available
if ! command -v python &> /dev/null; then
    echo "❌ Python is not installed. Please install Python 3.7+ first."
    exit 1
fi

# Check if Java is available
if ! command -v java &> /dev/null; then
    echo "❌ Java is not installed. Please install Java 21+ first."
    exit 1
fi

# Check if Maven is available
if ! command -v mvn &> /dev/null; then
    echo "❌ Maven is not installed. Please install Maven 3.6+ first."
    exit 1
fi

echo "✅ Prerequisites check passed"

# Install Python dependencies
echo "📦 Installing Python dependencies..."
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo "❌ Failed to install Python dependencies"
    exit 1
fi

echo "✅ Python dependencies installed"

# Run Python ETL
echo "🔄 Running Python ETL pipeline..."
python src/main.py

if [ $? -ne 0 ]; then
    echo "❌ Python ETL failed"
    exit 1
fi

echo "✅ Python ETL completed"

# Build Java application
echo "🔨 Building Java application..."
cd zomato-review-enrichment
mvn clean package -DskipTests

if [ $? -ne 0 ]; then
    echo "❌ Java build failed"
    exit 1
fi

echo "✅ Java application built"

# Start Java application in background
echo "🚀 Starting Java enrichment service..."
java -jar target/zomato-review-enrichment-0.0.1-SNAPSHOT.jar &
JAVA_PID=$!

# Wait for service to start
echo "⏳ Waiting for service to start..."
sleep 5

# Test the API
echo "🧪 Testing API endpoints..."
if curl -s http://localhost:8080/api/reviews/sentiment-stats > /dev/null; then
    echo "✅ API is responding"
    echo ""
    echo "📊 Sentiment Statistics:"
    curl -s http://localhost:8080/api/reviews/sentiment-stats
    echo ""
    echo "🎉 POC is running successfully!"
    echo ""
    echo "📋 Available endpoints:"
    echo "  - http://localhost:8080/api/reviews/enriched"
    echo "  - http://localhost:8080/api/reviews/sentiment-stats"
    echo ""
    echo "Press Ctrl+C to stop the service"
    wait $JAVA_PID
else
    echo "❌ API is not responding"
    kill $JAVA_PID 2>/dev/null
    exit 1
fi
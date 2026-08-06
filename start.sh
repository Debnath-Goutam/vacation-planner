#!/bin/bash

echo "🚀 Booting up local Docker containers (Ollama + Jupyter)..."
docker compose up -d

echo "⏳ Waiting 3 seconds for services to initialize..."
sleep 3

echo "🌐 Opening Jupyter Lab in your default browser..."
xdg-open http://localhost:8888 > /dev/null 2>&1 &

echo "✅ All set! Docker is running in the background."
echo "💡 To stop everything later, run: docker compose down"

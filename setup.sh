#!/bin/bash
echo "🚀 Booting up Docker containers..."
docker compose up -d --build

echo "⏳ Waiting for Ollama to start..."
sleep 5

echo "📥 Pulling local LLM model (qwen2.5:3b)..."
docker exec -it local_ollama ollama pull qwen2.5:3b

echo "✅ Environment is ready! Open http://localhost:8888 in your browser."

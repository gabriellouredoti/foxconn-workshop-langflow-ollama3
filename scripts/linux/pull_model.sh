#!/bin/bash

CONTAINER="ollama"
MODEL="gemma:2b"

echo "🔍 Verificando container..."

if [ "$(docker ps -q -f name=$CONTAINER)" ]; then
  echo "📥 Baixando $MODEL..."
  docker exec -it $CONTAINER ollama pull $MODEL
  echo "✅ Concluído!"
else
  echo "❌ Container $CONTAINER não está rodando"
fi
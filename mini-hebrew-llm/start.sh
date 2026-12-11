#!/bin/sh
set -eu

PORT="${PORT:-10000}"
MODEL_PATH="/tmp/Qwen2.5-0.5B-Instruct-Q2_K.gguf"
MODEL_URL="https://huggingface.co/tensorblock/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/Qwen2.5-0.5B-Instruct-Q2_K.gguf?download=true"

if [ ! -s "$MODEL_PATH" ]; then
  echo "Downloading Qwen2.5-0.5B-Instruct Q2_K model..."
  curl -fL --retry 5 --retry-delay 3 --connect-timeout 20 "$MODEL_URL" -o "$MODEL_PATH"
fi

if [ -z "${MODEL_API_KEY:-}" ]; then
  echo "ERROR: MODEL_API_KEY must be configured in Render environment."
  exit 1
fi

echo "Starting llama.cpp with a deliberately small context for the 512MB test plan."
exec /app/llama-server \
  --model "$MODEL_PATH" \
  --host 0.0.0.0 \
  --port "$PORT" \
  --ctx-size 128 \
  --threads 1 \
  --threads-batch 1 \
  --batch-size 16 \
  --ubatch-size 16 \
  --parallel 1 \
  --n-predict 96 \
  --api-key "$MODEL_API_KEY"

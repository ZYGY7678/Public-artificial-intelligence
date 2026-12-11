# Mini Hebrew LLM — Render Free test

An isolated experiment for running Qwen2.5-0.5B-Instruct GGUF on a Render Free web service (512 MB RAM, 0.1 CPU).

## Model
- Repository: `tensorblock/Qwen2.5-0.5B-Instruct-GGUF`
- File: `Qwen2.5-0.5B-Instruct-Q2_K.gguf`
- Quantization: Q2_K (about 339 MB on disk; substantial quality loss)
- Runtime: official `ghcr.io/ggml-org/llama.cpp:server` image
- Context: 128 tokens, one inference thread, one parallel slot.

The model is downloaded at container startup into ephemeral storage. A restart may download it again.

## Required Render environment variable
Set `MODEL_API_KEY` to a long random secret. The OpenAI-compatible API requires this key.

## API
- Health: `GET /health`
- Chat: `POST /v1/chat/completions`
- Models: `GET /v1/models`

Example:
```bash
curl https://YOUR-SERVICE.onrender.com/v1/chat/completions \
  -H "Authorization: Bearer $MODEL_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"qwen2.5-0.5b-instruct","messages":[{"role":"system","content":"ענה בעברית ברורה וקצרה."},{"role":"user","content":"שלום, מי אתה?"}],"max_tokens":64}'
```

## Important limits
This is a feasibility test, not a claim that the model fits. The GGUF file size is not the same as runtime RAM use. The process can exceed 512 MB and be killed by Render. Check Render memory metrics and logs during model loading and a Hebrew generation request. Free services may spin down when idle, and their local filesystem is ephemeral.

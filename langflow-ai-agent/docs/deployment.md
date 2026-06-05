# 🚀 Deployment Guide — Chat with Codebase Agent

## Local (Docker) — Recommended

```bash
# Copy dan isi .env
cp .env.example .env
# Edit .env dengan API key kamu

# Jalankan
docker compose up -d

# Akses di http://localhost:7860
```

## Local (pip)

```bash
pip install -r requirements.txt
langflow run --host 0.0.0.0 --port 7860
```

## Langflow Cloud (Managed)

1. Daftar di [Langflow Cloud / DataStax Astra](https://astra.datastax.com/langflow)
2. Import `flows/chat-with-codebase.json` dari UI
3. Set environment variables di Settings

## Self-Hosted (VPS/Cloud)

```bash
# Install
pip install langflow==1.7.1

# Jalankan dengan env
export OPENAI_API_KEY=sk-...
export COMPOSIO_API_KEY=...
langflow run --host 0.0.0.0 --port 7860
```

## Environment Variables

| Variable | Keterangan |
|---|---|
| `OPENAI_API_KEY` | API key OpenAI untuk LLM Agent |
| `COMPOSIO_API_KEY` | API key Composio untuk GitHub Toolkit |

Dapatkan Composio API key di: https://platform.composio.dev/auth

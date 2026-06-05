#!/bin/bash
# Setup script for Langflow AI Agent project

echo "🤖 Setting up Langflow AI Agent..."

# Install Python dependencies
echo "📦 Installing dependencies..."
pip install -r requirements.txt

# Copy example env file
if [ ! -f .env ]; then
  cp .env.example .env 2>/dev/null || cat > .env << EOF
OPENAI_API_KEY=
ANTHROPIC_API_KEY=
LANGFLOW_SECRET_KEY=changeme
EOF
  echo "✅ File .env dibuat. Isi API key kamu di dalamnya."
fi

echo ""
echo "✅ Setup selesai!"
echo ""
echo "Jalankan Langflow dengan:"
echo "  docker compose up -d    (via Docker)"
echo "  langflow run            (via pip)"
echo ""
echo "Akses di: http://localhost:7860"

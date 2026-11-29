#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if ! command -v python3 >/dev/null 2>&1; then
  echo "Install Python 3.10+ first."; exit 1
fi
if ! command -v ollama >/dev/null 2>&1; then
  echo "Install Ollama first: https://ollama.com/download"; exit 1
fi
[ -f .env ] || cp .env.example .env
[ -d .venv ] || python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo "Downloading starter model gemma3:1b (about 806 MB)..."
ollama pull gemma3:1b
echo "Starting SUPER AI at http://127.0.0.1:8000"
echo "On the same Wi-Fi, your phone can use http://YOUR-COMPUTER-LAN-IP:8000"
echo "Do not expose this development server directly to the public internet."
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000

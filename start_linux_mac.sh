#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if [ ! -x .venv/bin/python ]; then echo "Run setup_linux_mac.sh first."; exit 1; fi
.venv/bin/python -m uvicorn app.main:app --host 0.0.0.0 --port 8000

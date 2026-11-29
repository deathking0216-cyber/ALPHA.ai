#!/usr/bin/env bash
set -e
echo "Downloading optional model checkpoints; allow several GB of free disk space."
ollama pull deepseek-r1:1.5b
ollama pull llama3.2:1b
ollama pull granite4:350m
ollama pull mistral:7b
echo "Done. Refresh SUPER AI; installed models will appear in the selector."

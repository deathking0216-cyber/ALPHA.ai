# SUPER AI v2.0 — Online & Android Voice Assistant (JARVIS / FRIDAY / EDITH / ALEXA)

## What Was Built From Your Source Code
1. **Multi-Persona Voice & HUD Engine (`app/config.py`, `app/main.py`, `static/index.html`)**:
   - Switch live or via wake word between **J.A.R.V.I.S.**, **F.R.I.D.A.Y.**, **E.D.I.T.H.**, and **ALEXA**.
   - Built-in **Web Speech Recognition (Mic + Wake Word)** and **Neural Voice Synthesis (TTS)** with persona-tuned pitch/rate.
2. **Online Cloud + Local Inference Router**:
   - Supports your local Ollama models (`gemma3:1b`, `deepseek-r1:1.5b`, `llama3.2:1b`, `granite4:350m`, `mistral:7b`) **AND** online cloud APIs (Groq, OpenAI, OpenRouter, Gemini) in `.env`.
   - Includes a `Dockerfile` so you can host it online on Render, Railway, or Fly.io for 24/7 access from anywhere.
3. **Android Installation Options**:
   - **Option A (Instant Install — No PC Build Required)**: Run the server (`setup_windows.bat` or `bash setup_linux_mac.sh` or deploy `Dockerfile` online), open the URL in Chrome on Android, and tap **"Add to Home screen" / "Install App"** (powered by `manifest.json` + `sw.js`).
   - **Option B (Native Android APK Project in `android_app/`)**: Open the `android_app/` folder in Android Studio and click **Build > Build Bundle(s) / APK(s) > Build APK(s)** to generate a standalone `.apk` with native `RECORD_AUDIO` and `INTERNET` permissions.

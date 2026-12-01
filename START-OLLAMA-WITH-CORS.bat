@echo off
set OLLAMA_ORIGINS=*
echo Starting Ollama with browser access enabled...
echo If you see a port-in-use error, Ollama is already running. Quit it from the system tray first, then run this file again.
ollama serve
pause

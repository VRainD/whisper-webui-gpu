@echo off
cd /d %~dp0
docker compose up -d
if errorlevel 1 (
  echo Failed to start container.
  pause
  exit /b 1
)
echo Whisper WebUI started.
echo Open http://127.0.0.1:7860
pause

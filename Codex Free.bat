@echo off
setlocal EnableExtensions
title Codex Free - Qwen2.5-Coder 7B
set "MODEL=qwen2.5-coder:7b"

where winget >nul 2>nul || (
  echo [ERROR] winget is required. Install App Installer from Microsoft Store.
  pause
  exit /b 1
)

where ollama >nul 2>nul
if errorlevel 1 (
  echo Installing Ollama...
  winget install --id Ollama.Ollama -e --silent --accept-package-agreements --accept-source-agreements
  if errorlevel 1 goto error
)

where node >nul 2>nul
if errorlevel 1 (
  echo Installing Node.js LTS...
  winget install --id OpenJS.NodeJS.LTS -e --silent --accept-package-agreements --accept-source-agreements
  if errorlevel 1 goto error
)

for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P;%LOCALAPPDATA%\Programs\Ollama;%APPDATA%\npm;%ProgramFiles%\nodejs"

where npm >nul 2>nul || (
  echo [ERROR] npm is not available yet. Close this window and run the BAT again.
  goto error
)

where codex >nul 2>nul
if errorlevel 1 (
  echo Installing OpenAI Codex CLI...
  call npm install -g @openai/codex
  if errorlevel 1 goto error
  set "PATH=%PATH%;%APPDATA%\npm"
)

where ollama >nul 2>nul || (
  echo [ERROR] Ollama is not available in PATH. Reopen this BAT and retry.
  goto error
)

ollama list >nul 2>nul
if errorlevel 1 (
  echo Starting Ollama...
  start "Ollama Server" /min ollama serve
  timeout /t 5 /nobreak >nul
)

echo Downloading %MODEL% if it is not installed...
ollama pull %MODEL%
if errorlevel 1 goto error

echo Starting Codex with local Ollama model %MODEL%...
codex --oss --local-provider ollama -m %MODEL%
if errorlevel 1 goto error
exit /b 0

:error
echo.
echo Installation or launch failed. Check the message above.
pause
exit /b 1

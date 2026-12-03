@echo off
setlocal EnableExtensions
title Claude Code Free - Qwen2.5-Coder 7B
set "MODEL=qwen2.5-coder:7b"

echo.
echo ============================================
echo   CLAUDE CODE FREE
echo   Claude Code + Ollama + %MODEL%
echo ============================================
echo.
echo This setup uses a local model. No Anthropic API key
echo or paid Claude subscription is used for model inference.
echo Your PC needs enough RAM and disk space for the model.
echo.

REM Check Windows Package Manager
where winget >nul 2>nul
if errorlevel 1 (
  echo [ERROR] winget was not found.
  echo Install "App Installer" from the Microsoft Store, then retry.
  pause
  exit /b 1
)

REM Install Ollama if missing
where ollama >nul 2>nul
if errorlevel 1 (
  echo [1/3] Installing Ollama...
  winget install --id Ollama.Ollama -e --silent --accept-package-agreements --accept-source-agreements
  if errorlevel 1 (
    echo.
    echo [ERROR] Ollama installation failed.
    echo Install it manually from https://ollama.com/download
    pause
    exit /b 1
  )
)

REM Refresh PATH for this process after installation
for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P;%LOCALAPPDATA%\Programs\Ollama"

where ollama >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Ollama was installed, but Windows cannot find ollama.exe yet.
  echo Close this window, reopen the BAT file and try again.
  pause
  exit /b 1
)

REM Start the Ollama server if it is not already running
ollama list >nul 2>nul
if errorlevel 1 (
  echo Starting Ollama...
  start "Ollama Server" /min ollama serve
  timeout /t 5 /nobreak >nul
)

echo [2/3] Downloading %MODEL% (this may take several minutes)...
ollama pull %MODEL%
if errorlevel 1 (
  echo.
  echo [ERROR] Model download failed. Check your internet connection and disk space.
  pause
  exit /b 1
)

echo.
echo [3/3] Launching Claude Code...
echo Ollama will install Claude Code if it is not already installed.
echo.
ollama launch claude --model %MODEL% --yes
if errorlevel 1 (
  echo.
  echo [ERROR] Launch failed.
  echo Update Ollama from https://ollama.com/download and try again.
  pause
  exit /b 1
)

echo.
echo Claude Code has closed.
pause
endlocal

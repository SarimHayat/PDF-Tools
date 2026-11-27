@echo off
cd /d "%~dp0"
echo.
echo === File tools ===
echo.

where python >nul 2>nul
if errorlevel 1 (
  echo Python is not installed. Install Python 3.12 from python.org/downloads
  echo IMPORTANT: tick "Add python.exe to PATH" on the first screen of the installer.
  echo Then double-click this file again.
  pause
  exit /b
)

if not exist .venv (
  echo First run: setting things up. This can take 5 minutes, please wait...
  python -m venv .venv
  call .venv\Scripts\activate.bat
  pip install -r requirements.txt
  if errorlevel 1 (
    echo Setup failed. Check your internet connection and try again.
    rmdir /s /q .venv
    pause
    exit /b
  )
  pip install -r requirements-extra.txt
  if errorlevel 1 echo Some extra tools could not be installed. The rest will still work.
) else (
  call .venv\Scripts\activate.bat
)

echo.
echo Starting. Your browser will open. Keep this window open while you use the site.
echo To stop: close this window.
echo.
start "" http://localhost:8000
python -m uvicorn app.main:app --port 8000
pause

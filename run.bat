@echo off
cd /d "%~dp0"
python agent.py
if errorlevel 1 (
  echo.
  echo Fehler: Ist Python installiert? https://www.python.org/downloads/
  pause
  exit /b 1
)
start "" "output\index.html"
echo.
echo Die Job-Liste wurde aktualisiert und im Browser geoeffnet.
timeout /t 3 >nul

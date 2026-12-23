@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8123
echo.
echo   Christmas Tree - local server
echo   http://localhost:%PORT%/
echo   Close this window to stop.
echo.
start "" cmd /c "timeout /t 2 >nul & start "" http://localhost:%PORT%/"
python -m http.server %PORT%
if errorlevel 1 py -m http.server %PORT%
pause

@echo off
title AI Japanese Tutor - Local Server
cd /d "%~dp0"

set PY=python
where python >nul 2>&1 || set PY=py
where %PY% >nul 2>&1 || (
  echo Python was not found. Please install Python and check "Add Python to PATH".
  pause
  exit /b
)

echo Starting server, please wait...
start /b "" %PY% -m http.server 8000

rem Wait until the server actually responds (up to about 20 seconds)
set /a tries=0
:wait
set /a tries+=1
curl -s -o nul http://localhost:8000/ && goto ready
if %tries% geq 20 goto ready
timeout /t 1 /nobreak >nul
goto wait

:ready
start "" "http://localhost:8000"
echo.
echo Server is running at http://localhost:8000
echo Keep this window open. Close it to stop the server.
pause >nul

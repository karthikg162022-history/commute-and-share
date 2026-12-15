@echo off
title CommuteShare Dev Server
cd /d "%~dp0"
set "PATH=%LOCALAPPDATA%\Programs\nodejs;%PATH%"

echo ==================================================
echo   Starting CommuteShare (http://localhost:3000)
echo ==================================================
echo   Close this window or press Ctrl+C to stop.
echo.

where node >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Node.js was not found in PATH or "%LOCALAPPDATA%\Programs\nodejs".
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Installing dependencies first...
  call npm.cmd install
  if errorlevel 1 (
    echo [ERROR] npm install failed.
    pause
    exit /b 1
  )
)

REM Wait for localhost:3000 to start listening (up to 60s), then open the default browser automatically
start "" /b powershell -NoProfile -WindowStyle Hidden -Command "for ($i=0; $i -lt 120; $i++) { try { $c = New-Object System.Net.Sockets.TcpClient('127.0.0.1', 3000); $c.Close(); Start-Process 'http://localhost:3000'; break } catch { Start-Sleep -Milliseconds 500 } }"

call npm.cmd run dev
if errorlevel 1 (
  echo.
  echo [ERROR] Server exited with an error.
  pause
)

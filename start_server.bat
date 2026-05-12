@echo off
chcp 65001 > nul
cd /d "%~dp0"

echo ========================================
echo      文昌木偶戏 - 一键启动服务器
echo ========================================
echo.

echo [Check] Checking Node.js...
where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js not found! Please install Node.js first.
    echo Download: https://nodejs.org/
    pause
    exit /b 1
)
echo [OK] Node.js found
echo.

echo [Start] Starting server on http://localhost:8084
echo [Tip] Press Ctrl+C to stop the server
echo.

node server.js

pause
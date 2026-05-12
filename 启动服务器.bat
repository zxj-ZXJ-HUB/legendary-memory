@echo off
chcp 936 > nul
title WenChang Puppet Server

echo ========================================
echo       WenChang Puppet - Server Start
echo ========================================
echo.

cd /d "%~dp0"

echo [Step 1/3] Checking Node.js...
echo.

set "NODE_PATH="

where node >nul 2>nul
if errorlevel 1 goto :check_paths
set "NODE_PATH=node"
goto :found_node

:check_paths
if exist "D:\Nodejs\node.exe" (
    set "NODE_PATH=D:\Nodejs\node.exe"
    goto :found_node
)
if exist "D:\nodejs\node.exe" (
    set "NODE_PATH=D:\nodejs\node.exe"
    goto :found_node
)
if exist "C:\Program Files\nodejs\node.exe" (
    set "NODE_PATH=C:\Program Files\nodejs\node.exe"
    goto :found_node
)
if exist "C:\Program Files (x86)\nodejs\node.exe" (
    set "NODE_PATH=C:\Program Files (x86)\nodejs\node.exe"
    goto :found_node
)

echo.
echo ========================================
echo [ERROR] Node.js not found!
echo ========================================
echo.
echo Please install Node.js from: https://nodejs.org/
echo.
echo Press any key to exit...
pause >nul
exit /b 1

:found_node
echo [OK] Node.js found
echo Path: %NODE_PATH%
echo.

echo [Step 2/3] Checking server.js...
if not exist "server.js" (
    echo.
    echo ========================================
    echo [ERROR] server.js not found!
    echo ========================================
    echo.
    echo Current directory: %cd%
    echo.
    echo Press any key to exit...
    pause >nul
    exit /b 1
)
echo [OK] server.js found
echo.

echo [Step 3/3] Starting server...
echo.
echo ========================================
echo   Server starting...
echo   Open browser and visit:
echo.
echo   http://localhost:8084/
echo ========================================
echo.
echo Tip: Do not close this window
echo       Press Ctrl+C to stop server
echo.
echo Starting...
echo.

"%NODE_PATH%" server.js

echo.
echo ========================================
if errorlevel 1 (
    echo [ERROR] Server stopped unexpectedly
    echo.
    echo Possible causes:
    echo - Port 8084 already in use
    echo - Error in server.js
    echo.
    echo Try closing programs using port 8084
) else (
    echo Server stopped normally
)
echo ========================================
echo.
echo Press any key to exit...
pause >nul
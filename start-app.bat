@echo off
REM Agrilease Hub - Database Setup Script
REM This script sets up the backend server and starts both frontend and backend

echo.
echo ========================================
echo  Agrilease Hub - Database Setup
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo [1/4] Installing server dependencies...
cd server
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install server dependencies
    pause
    exit /b 1
)
cd ..

echo.
echo [2/4] Installation complete!
echo.
echo [3/4] Starting backend server (Port 5000)...
start cmd /k "cd server && npm start"

echo.
echo [4/4] Starting frontend (will open in new terminal)...
timeout /t 2 /nobreak
start cmd /k "npm run dev"

echo.
echo ========================================
echo  Setup Complete!
echo ========================================
echo.
echo Server: http://localhost:5000
echo Frontend: http://localhost:8082 (check terminal)
echo.
echo Two new terminals have been opened:
echo - Backend terminal (npm start)
echo - Frontend terminal (npm run dev)
echo.
echo Keep both terminals open while using the app.
echo Close this window when done.
echo.
pause

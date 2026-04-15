@echo off
REM Cyberspace Identity Management System - Automated Setup Script for Windows
REM This script will verify prerequisites and set up the entire system

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║  Cyberspace Identity Management System - Setup                ║
echo ║  Automated Installation for Windows                           ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.

REM Check Node.js
echo [1/5] Checking Node.js installation...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js not found!
    echo   Please install Node.js from https://nodejs.org/
    echo   Download the LTS version (18.x or 20.x recommended)
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('node --version') do set NODE_VERSION=%%i
echo ✅ Node.js %NODE_VERSION% found

REM Check npm
echo [2/5] Checking npm installation...
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm not found!
    pause
    exit /b 1
)
for /f "tokens=*" %%i in ('npm --version') do set NPM_VERSION=%%i
echo ✅ npm %NPM_VERSION% found

REM Check MySQL
echo [3/5] Checking MySQL installation...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  MySQL not found or not in PATH
    echo   Make sure MySQL service is running!
    echo.
) else (
    for /f "tokens=*" %%i in ('mysql --version') do set MYSQL_VERSION=%%i
    echo ✅ %MYSQL_VERSION% found
)

REM Install backend dependencies
echo [4/5] Installing backend dependencies...
cd server
if not exist node_modules (
    echo   Installing packages...
    call npm install
    if %errorlevel% neq 0 (
        echo ❌ Backend installation failed
        pause
        exit /b 1
    )
)
echo ✅ Backend dependencies installed
cd ..

REM Install frontend dependencies
echo [5/5] Installing frontend dependencies...
cd client
if not exist node_modules (
    echo   Installing packages...
    call npm install
    if %errorlevel% neq 0 (
        echo ❌ Frontend installation failed
        pause
        exit /b 1
    )
)
echo ✅ Frontend dependencies installed
cd ..

echo.
echo ╔════════════════════════════════════════════════════════════════╗
echo ║  ✅ Setup Complete!                                           ║
echo ╚════════════════════════════════════════════════════════════════╝
echo.
echo Next steps:
echo.
echo 1. Create MySQL Database:
echo    mysql -u root -p
echo    CREATE DATABASE cyberspace_identity;
echo    EXIT;
echo.
echo 2. Start Backend (in Terminal 1):
echo    cd server
echo    npm run dev
echo.
echo 3. Start Frontend (in Terminal 2):
echo    cd client
echo    npm run dev
echo.
echo 4. Open http://localhost:5173 in your browser
echo.
echo For more help, read: INDEX.md or SETUP.md
echo.
pause

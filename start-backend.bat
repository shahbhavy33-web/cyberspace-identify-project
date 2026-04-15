@echo off
cd /d "C:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\server"
echo.
echo ============================================================
echo Starting Cyberspace Identity Backend Server
echo Backend running at: http://localhost:5000
echo ============================================================
echo.

REM Add Node.js to PATH
set PATH=C:\Program Files\nodejs;%PATH%

REM Start the server directly with node
"C:\Program Files\nodejs\node.exe" src/server.js

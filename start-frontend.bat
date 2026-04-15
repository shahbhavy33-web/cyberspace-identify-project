@echo off
cd /d "C:\Users\shahb\OneDrive\Desktop\personal\cyberspace-identity-system\client"
echo.
echo ============================================================
echo Starting Cyberspace Identity Frontend Server
echo Frontend running at: http://localhost:5173
echo ============================================================
echo.

REM Add Node.js to PATH
set PATH=C:\Program Files\nodejs;%PATH%

REM Run Vite dev server directly with node
"C:\Program Files\nodejs\node.exe" node_modules\.bin\vite

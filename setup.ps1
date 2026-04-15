# Cyberspace Identity Management System - Automated Setup Script (PowerShell)
# Save this as: setup.ps1
# Run with: powershell -ExecutionPolicy Bypass -File setup.ps1

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Cyberspace Identity Management System - Setup                ║" -ForegroundColor Cyan
Write-Host "║  Automated Installation for Windows PowerShell                ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check Node.js
Write-Host "[1/5] Checking Node.js installation..." -ForegroundColor Yellow
try {
    $nodeVersion = & node --version
    Write-Host "✅ Node.js $nodeVersion found" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js not found!" -ForegroundColor Red
    Write-Host "   Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    Write-Host "   Download the LTS version (18.x or 20.x recommended)" -ForegroundColor Yellow
    Read-Host "   Press Enter to exit"
    exit 1
}

# Check npm
Write-Host "[2/5] Checking npm installation..." -ForegroundColor Yellow
try {
    $npmVersion = & npm --version
    Write-Host "✅ npm $npmVersion found" -ForegroundColor Green
} catch {
    Write-Host "❌ npm not found!" -ForegroundColor Red
    Read-Host "   Press Enter to exit"
    exit 1
}

# Check MySQL
Write-Host "[3/5] Checking MySQL installation..." -ForegroundColor Yellow
try {
    $mysqlVersion = & mysql --version
    Write-Host "✅ $mysqlVersion found" -ForegroundColor Green
} catch {
    Write-Host "⚠️  MySQL not found or not in PATH" -ForegroundColor Yellow
    Write-Host "   Make sure MySQL service is running!" -ForegroundColor Yellow
}

# Install backend dependencies
Write-Host "[4/5] Installing backend dependencies..." -ForegroundColor Yellow
Push-Location server
if (-not (Test-Path "node_modules")) {
    Write-Host "   Installing packages..." -ForegroundColor Gray
    & npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Backend installation failed" -ForegroundColor Red
        Pop-Location
        Read-Host "   Press Enter to exit"
        exit 1
    }
}
Write-Host "✅ Backend dependencies installed" -ForegroundColor Green
Pop-Location

# Install frontend dependencies
Write-Host "[5/5] Installing frontend dependencies..." -ForegroundColor Yellow
Push-Location client
if (-not (Test-Path "node_modules")) {
    Write-Host "   Installing packages..." -ForegroundColor Gray
    & npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Frontend installation failed" -ForegroundColor Red
        Pop-Location
        Read-Host "   Press Enter to exit"
        exit 1
    }
}
Write-Host "✅ Frontend dependencies installed" -ForegroundColor Green
Pop-Location

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  ✅ Setup Complete!                                           ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Create MySQL Database:" -ForegroundColor Cyan
Write-Host "   mysql -u root -p" -ForegroundColor White
Write-Host "   CREATE DATABASE cyberspace_identity;" -ForegroundColor White
Write-Host "   EXIT;" -ForegroundColor White
Write-Host ""
Write-Host "2. Start Backend (in Terminal 1):" -ForegroundColor Cyan
Write-Host "   cd server" -ForegroundColor White
Write-Host "   npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "3. Start Frontend (in Terminal 2):" -ForegroundColor Cyan
Write-Host "   cd client" -ForegroundColor White
Write-Host "   npm run dev" -ForegroundColor White
Write-Host ""
Write-Host "4. Open http://localhost:5173 in your browser" -ForegroundColor Cyan
Write-Host ""
Write-Host "For more help, read: INDEX.md or SETUP.md" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"

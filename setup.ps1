# =============================================================================
# UI/UX Agency System — One-Click Setup (Windows PowerShell)
# =============================================================================

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  UI/UX Agency System — Setup" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# -- 1. Check Python --
Write-Host "[1/5] Checking Python..." -ForegroundColor Yellow
$python = $null
$cmds = @("python", "python3", "py")
foreach ($c in $cmds) {
    try {
        $v = & $c --version 2>&1
        if ($v -match "Python 3") {
            $python = $c
            Write-Host "  ✓ Found: $v (using '$c')" -ForegroundColor Green
            break
        }
    } catch {
        # Command failed, move to next
    }
}

if ($null -eq $python) {
    Write-Host "  ✗ Python 3 not found. Please install Python 3.12+ from python.org" -ForegroundColor Red
    exit 1
}

# -- 2. Check Node.js --
Write-Host "[2/5] Checking Node.js..." -ForegroundColor Yellow
try {
    $nv = node --version 2>&1
    Write-Host "  ✓ Node.js $nv found." -ForegroundColor Green
} catch {
    Write-Host "  ✗ Node.js not found. Please install Node.js from nodejs.org" -ForegroundColor Red
    exit 1
}

# -- 3. Install uipro-cli --
Write-Host "[3/5] Installing uipro-cli..." -ForegroundColor Yellow
npx -y uipro-cli@latest init --ai antigravity
Write-Host "  ✓ uipro-cli initialized." -ForegroundColor Green

# -- 4. Install NPM audit tools --
Write-Host "[4/5] Installing audit tools (Lighthouse, Axe-core)..." -ForegroundColor Yellow
npm install --save-dev lighthouse @axe-core/cli
Write-Host "  ✓ Audit tools installed." -ForegroundColor Green

# -- 5. Verify --
Write-Host "[5/5] Verifying skill..." -ForegroundColor Yellow
$sp = ".\.agent\skills\ui-ux-pro-max\scripts\search.py"
if (Test-Path $sp) {
    Write-Host "  ✓ Skill found." -ForegroundColor Green
} else {
    Write-Host "  ! Skill script not found at $sp - suggest running uipro-cli init manualy." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Setup Complete! System is ready to use." -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor White
Write-Host "  - Use /design-elite to generate high-end UI" -ForegroundColor Gray
Write-Host "  - Use /audit-ui to verify quality" -ForegroundColor Gray
Write-Host "  - Use /agency-handoff for Vercel + GitHub" -ForegroundColor Gray
Write-Host ""

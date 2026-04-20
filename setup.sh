#!/bin/bash
# =============================================================================
# UI/UX Agency System — One-Click Setup (macOS / Linux)
# =============================================================================
# Run: chmod +x setup.sh && ./setup.sh
# =============================================================================

set -e

echo ""
echo "============================================"
echo "  UI/UX Agency System — Setup"
echo "============================================"
echo ""

# ── 1. Check Python ────────────────────────────────────────────────────────
echo "[1/5] Checking Python 3..."
PYTHON=""
for cmd in python3 python; do
  if command -v $cmd &>/dev/null && $cmd --version 2>&1 | grep -q "Python 3"; then
    PYTHON=$cmd
    echo "  ✓ Found: $($cmd --version) (using '$cmd')"
    break
  fi
done

if [ -z "$PYTHON" ]; then
  echo "  ✗ Python 3 not found."
  if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "  Installing via Homebrew..."
    brew install python3
  else
    echo "  Installing via apt..."
    sudo apt update && sudo apt install -y python3
  fi
  PYTHON=python3
fi

# ── 2. Check Node.js ──────────────────────────────────────────────────────
echo "[2/5] Checking Node.js..."
if command -v node &>/dev/null; then
  echo "  ✓ Node.js $(node --version) found."
else
  echo "  ✗ Node.js not found. Installing..."
  if [[ "$OSTYPE" == "darwin"* ]]; then
    brew install node
  else
    curl -fsSL https://deb.nodesource.com/setup_lts.x | sudo -E bash -
    sudo apt-get install -y nodejs
  fi
fi

# ── 3. Install uipro-cli ──────────────────────────────────────────────────
echo "[3/5] Installing uipro-cli..."
npx -y uipro-cli@latest init --ai antigravity
echo "  ✓ uipro-cli initialized."

# ── 4. Install audit tools ────────────────────────────────────────────────
echo "[4/5] Installing audit tools (Lighthouse, Axe-core)..."
npm install --save-dev lighthouse @axe-core/cli
echo "  ✓ Audit tools installed."

# ── 5. Verify search engine ───────────────────────────────────────────────
echo "[5/5] Verifying skill search engine..."
SKILL_PATH=".agent/skills/ui-ux-pro-max/scripts/search.py"
if [ -f "$SKILL_PATH" ]; then
  $PYTHON "$SKILL_PATH" "SaaS dashboard dark mode" --design-system -p "Test" 2>&1 | head -10
  echo "  ✓ Search engine OK."
else
  echo "  ! Skill not found. Re-run uipro-cli init."
fi

echo ""
echo "============================================"
echo "  Setup Complete! System is ready to use."
echo "============================================"
echo ""
echo "Next Steps:"
echo "  • Open this folder in Claude / Cursor / Windsurf"
echo "  • Use workflows in .agent/workflows/"
echo "  • Run: ./setup.sh on any new laptop to replicate"
echo ""

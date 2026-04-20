# UI/UX Agency System

<div align="center">

![Version](https://img.shields.io/badge/version-3.0.0-6366F1?style=for-the-badge)
![Platform](https://img.shields.io/badge/platform-Claude%20%7C%20Cursor%20%7C%20Windsurf-8B5CF6?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-10B981?style=for-the-badge)

**Top-tier, agency-level UI/UX design intelligence for AI coding assistants.**
Generates → Audits → Delivers. No beginner designs. Ever.

</div>

---

## ⚡ Install on Any Laptop (1 Command)

### Windows
```powershell
.\setup.ps1
```

### macOS / Linux
```bash
chmod +x setup.sh && ./setup.sh
```

The setup script automatically:
- ✅ Checks / installs Python 3
- ✅ Checks / installs Node.js
- ✅ Installs `uipro-cli` (the design intelligence CLI)
- ✅ Installs `lighthouse` + `axe-core` (free audit tools)
- ✅ Verifies the search engine works

---

## 🧠 What This System Does

| Capability | Tool |
|-----------|------|
| Generate elite designs | `ui-ux-pro-max` skill + design-elite workflow |
| Audit any UI (A11y, Perf, SEO) | `audit-ui` workflow + Lighthouse + Axe-core |
| Inject premium micro-interactions | 21st.dev MCP |
| Produce visual screen variants | StitchMCP |
| Deploy live preview | Vercel CLI |
| Create client PR | GitHub CLI |

---

## 🎨 Design Standards (What Makes This Agency-Level)

Every design this system generates is **banned from being basic**. Standards enforced:

✅ Asymmetrical/editorial layouts — not centered-text-only  
✅ 80–96px hero headlines with extreme weight contrast  
✅ Gradient text on all hero headlines  
✅ Glassmorphic floating navbar with `backdrop-filter: blur`  
✅ Dark base colors (`#080B14`) or curated premium light mode  
✅ 1px ghost borders on all cards  
✅ Layered ambient glow shadows  
✅ Scroll-triggered animations  
✅ Google Fonts — never system fonts  
✅ SVG icons (Heroicons/Lucide) — never emojis  

---

## 📁 Workspace Structure

```
.agent/
├── skills/
│   └── ui-ux-pro-max/       # AI design intelligence (50+ styles, 161 palettes)
│       ├── SKILL.md          # Skill instructions
│       ├── data/             # CSV databases
│       └── scripts/          # Search engine (Python)
└── workflows/
    ├── design-elite.md       # /design-elite — Generate elite designs
    ├── audit-ui.md           # /audit-ui — Run automated audits
    └── agency-handoff.md     # /agency-handoff — Deploy + PR handoff

scripts/
└── audit.js                  # Headless Lighthouse + axe-core runner

setup.ps1                     # Windows one-click installer
setup.sh                      # macOS/Linux one-click installer
package.json                  # Node dependencies
CLAUDE.md                     # AI instructions (agency design rules)
```

---

## 🚀 Usage

### 1. Generate an Elite Design
Simply ask your AI assistant (in Claude/Cursor/Windsurf):
> "Design a SaaS landing page for a project management tool"

The system will automatically:
1. Run the design intelligence search
2. Up-scale your prompt to elite agency standards
3. Apply the correct typography, colors, animations
4. Deliver a design that looks like it cost $10,000

### 2. Audit a Design
```bash
# Audit a local file
node scripts/audit.js --file preview/my-design.html

# Audit a local dev server
node scripts/audit.js --url http://localhost:3000

# Or use the workflow
# Ask AI: "Audit my design at preview/urchaag-design.html"
```

### 3. Run Design System Search
```bash
python .agent/skills/ui-ux-pro-max/scripts/search.py "fintech dark dashboard" --design-system -p "MyProject"
```

---

## 🔧 Requirements

| Tool | Version | Install |
|------|---------|---------|
| Python | 3.8+ | `winget install Python.Python.3.12` |
| Node.js | 18+ | `winget install OpenJS.NodeJS.LTS` |
| Git | Any | `winget install Git.Git` |
| GitHub CLI | Any | `winget install GitHub.cli` (optional, for PR handoff) |
| Vercel CLI | Any | `npm i -g vercel` (optional, for live preview) |

---

## 🌍 Portability

This system is designed to be **100% portable**. To install on a new laptop:

1. Clone the repository:
   ```bash
   git clone https://github.com/your-repo/ui-ux-agency-system
   cd ui-ux-agency-system
   ```

2. Run the setup script:
   ```powershell
   # Windows
   .\setup.ps1

   # macOS / Linux
   ./setup.sh
   ```

3. Open in your AI coding assistant (Claude, Cursor, or Windsurf)

That's it. Every tool is automatically downloaded from free, open-source registries.

---

## 📄 License

MIT — Free forever.

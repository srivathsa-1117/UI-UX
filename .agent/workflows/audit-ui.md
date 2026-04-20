---
description: Automated UI audit — runs Lighthouse + UX heuristics on any HTML file or URL
---
# UI Audit Workflow

Run this workflow whenever you want to audit a generated design for performance, accessibility, UX quality, and aesthetics.

## Usage

- Ask: "Audit `preview/my-design.html`"
- Ask: "Audit `http://localhost:3000`"
- Ask: "Audit my current design"

---

## Step 1 — Identify the Audit Target

Determine what to audit:
- **Local HTML file** → get absolute path from user (e.g., `preview/urchaag-design.html`)
- **Local dev server** → ensure server is running on `localhost:PORT`
- **Live URL** → use the provided URL directly

---

## Step 2 — Automated Accessibility Check (Axe-Core)

```bash
# For a local HTML file, serve it first:
npx serve <directory> -p 8080 &

# Run axe accessibility audit
npx @axe-core/cli http://localhost:8080/<filename>.html --stdout
```

**Interpret results:**
- **Critical violations** → fix before delivery (color contrast, missing labels, etc.)
- **Serious violations** → fix if possible
- **Moderate/Minor** → flag in report, fix in next iteration

---

## Step 3 — Performance & SEO Audit (Lighthouse)

```bash
# Run Lighthouse on local server (headless)
npx lighthouse http://localhost:8080/<filename>.html \
  --output=json \
  --output-path=./audit-report.json \
  --chrome-flags="--headless --no-sandbox" \
  --only-categories=performance,accessibility,best-practices,seo
```

**Target scores for agency delivery:**
| Category | Minimum | Agency Target |
|----------|---------|---------------|
| Performance | 80 | 95+ |
| Accessibility | 90 | 100 |
| Best Practices | 85 | 95+ |
| SEO | 85 | 95+ |

---

## Step 4 — Browser Visual Inspection

Use the Browser Subagent to:
1. Open the design in a browser
2. Screenshot at 375px (mobile), 768px (tablet), 1440px (desktop)
3. Verify:
   - [ ] Navbar stays fixed and visible when scrolling
   - [ ] Hover states work on all interactive elements
   - [ ] No horizontal overflow on any breakpoint
   - [ ] Animations play smoothly (no jank)
   - [ ] Glass/backdrop-blur renders correctly
   - [ ] Dark mode colors visible (not washed out)

---

## Step 5 — UX Heuristics Review

Run the ui-ux-pro-max search for the relevant domain to cross-check against best practices:

```bash
python .agent/skills/ui-ux-pro-max/scripts/search.py "animation accessibility z-index" --domain ux
python .agent/skills/ui-ux-pro-max/scripts/search.py "contrast loading skeleton" --domain ux
```

Check for violations of:
- Nielsen's 10 usability heuristics
- WCAG 2.1 AA accessibility standards
- Core Web Vitals (LCP < 2.5s, CLS < 0.1, FID < 100ms)

---

## Step 6 — Generate Audit Report

After completing Steps 2–5, compile a structured `audit-report.md` artifact with:

```markdown
# UI Audit Report — [Design Name]
**Date:** [date]
**Target:** [file/URL]

## Scores
| Lighthouse | Score |
|------------|-------|
| Performance | [X] |
| Accessibility | [X] |
| Best Practices | [X] |
| SEO | [X] |

## Critical Issues (Fix Before Delivery)
- [Issue] → [Fix]

## Improvements
- [Improvement] → [Action]

## Screenshots
[Embed responsive screenshots]

## Verdict
PASS / NEEDS REVISION
```

---

## Step 7 — Apply Fixes

For each critical/serious issue:
1. Reference the SKILL.md Pre-Delivery Checklist
2. Apply the fix directly to the design file
3. Re-run the audit to confirm the score improved

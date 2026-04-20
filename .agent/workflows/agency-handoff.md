---
description: Agency-level design handoff — 21st.dev micro-interactions + Vercel live preview
---
# Agency Handoff Workflow

Run this AFTER the design is generated and audited. This workflow produces:
1. Premium micro-interactions via 21st.dev components
2. A live preview URL via Vercel
3. A GitHub PR for code review

---

## Step 1 — Inject 21st.dev Premium Components

Use the **21st.dev MCP** to replace generic components with elite, production-ready ones.

Priority components to upgrade:
- **Hero section** → Animated text reveal + parallax background
- **Feature cards** → Bento-grid with hover illumination
- **CTA buttons** → Shimmer/spotlight button with Framer Motion
- **Navbar** → Floating glass nav with active indicator
- **Stats section** → Number counter animation (IntersectionObserver)

When using the 21st.dev MCP, request:
> "Give me a [component name] that uses Tailwind CSS and Framer Motion, with dark mode support and a glassmorphic aesthetic."

After receiving the component, integrate it into the design file ensuring:
- All color tokens match the `design-system/MASTER.md` palette
- Animations respect `prefers-reduced-motion` media query
- Components are accessible (ARIA labels, keyboard navigable)

---

## Step 2 — Initialize Next.js Project (if not already done)

```bash
# Scaffold the project
npx -y create-next-app@latest ./ \
  --typescript \
  --tailwind \
  --eslint \
  --app \
  --no-src-dir \
  --import-alias "@/*"

# Install animation libraries
npm install framer-motion @radix-ui/react-icons lucide-react class-variance-authority clsx tailwind-merge
```

---

## Step 3 — Deploy to Vercel (Live Preview)

```bash
# Install Vercel CLI if not present
npm install -g vercel

# Login (first time only)
vercel login

# Deploy preview
vercel --yes
```

Vercel will output a URL like: `https://project-name-abc123.vercel.app`

Share this URL with the client for live feedback.

---

## Step 4 — GitHub PR Creation

```bash
# Stage all design files
git add .

# Commit with descriptive message
git commit -m "feat: add [project-name] agency design

- Elite dark-mode design with glassmorphic components
- 21st.dev micro-interactions integrated
- Lighthouse score: Performance 95+, A11y 100
- Live preview: [VERCEL_URL]"

# Push to feature branch
git checkout -b feat/[project-name]-design
git push -u origin feat/[project-name]-design

# Create PR
gh pr create \
  --title "feat: [Project Name] — Agency Design Delivery" \
  --body "## Design Delivery

**Live Preview:** [VERCEL_URL]

### What's included:
- [ ] Full design system applied
- [ ] 21st.dev micro-interactions
- [ ] Lighthouse A11y: 100/100
- [ ] Mobile responsive (375px, 768px, 1440px)
- [ ] Audit report attached

### Screenshots:
[Embed screenshots from audit]"
```

---

## Step 5 — Generate Agency Presentation Artifact

Create a final `agency-delivery.md` artifact with:

```markdown
# Agency Delivery — [Project Name]

## Live Preview
[VERCEL_URL]

## Design System Applied
- **Style:** [e.g. Glassmorphism Dark Mode]
- **Primary:** [#hex]
- **Fonts:** [Heading Font] / [Body Font]

## Components Used
- Hero: [description]
- Features: [description]
- CTA: [description]

## Audit Results
| Metric | Score |
|--------|-------|
| Performance | 95 |
| Accessibility | 100 |
| SEO | 95 |

## Screenshots
[Desktop / Tablet / Mobile]

## Next Steps
- [ ] Client review
- [ ] Apply feedback
- [ ] Merge PR
```

#!/usr/bin/env node
/**
 * UI/UX Agency System — Automated Audit Runner
 * Runs Lighthouse + axe-core on any HTML file or URL
 *
 * Usage:
 *   node scripts/audit.js --file preview/my-design.html
 *   node scripts/audit.js --url http://localhost:3000
 *   node scripts/audit.js --url https://example.com
 */

const { execSync, spawn } = require("child_process");
const path = require("path");
const fs = require("fs");
const http = require("http");

const args = process.argv.slice(2);
const fileIndex = args.indexOf("--file");
const urlIndex = args.indexOf("--url");

let targetUrl = null;
let serverProcess = null;
const PORT = 8787;

// ── Parse arguments ────────────────────────────────────────────────────────
if (fileIndex !== -1) {
  const filePath = path.resolve(args[fileIndex + 1]);
  const dir = path.dirname(filePath);
  const file = path.basename(filePath);

  console.log(`\n📂 Serving ${filePath} on port ${PORT}...`);
  serverProcess = spawn("npx", ["serve", dir, "-p", PORT, "--no-clipboard"], {
    stdio: "ignore",
    shell: true,
    detached: true,
  });
  serverProcess.unref();

  // Give server time to start
  execSync("node -e \"setTimeout(() => {}, 2000)\"");
  targetUrl = `http://localhost:${PORT}/${file}`;
} else if (urlIndex !== -1) {
  targetUrl = args[urlIndex + 1];
} else {
  console.error("❌ Usage: node scripts/audit.js --file <path> OR --url <url>");
  process.exit(1);
}

console.log(`\n🎯 Auditing: ${targetUrl}\n`);
console.log("=".repeat(60));

// ── Run axe-core (Accessibility) ───────────────────────────────────────────
console.log("\n🔍 Running Accessibility Audit (axe-core)...\n");
try {
  const axeResult = execSync(
    `npx @axe-core/cli "${targetUrl}" --reporter=v2`,
    { encoding: "utf8", stdio: ["pipe", "pipe", "pipe"] }
  );
  console.log(axeResult);
} catch (err) {
  if (err.stdout) console.log(err.stdout);
  if (err.stderr) console.error("axe-core errors:", err.stderr.slice(0, 500));
}

// ── Run Lighthouse ─────────────────────────────────────────────────────────
console.log("\n⚡ Running Lighthouse Audit...\n");
const reportPath = path.resolve("audit-report.json");
try {
  execSync(
    `npx lighthouse "${targetUrl}" ` +
    `--output=json ` +
    `--output-path="${reportPath}" ` +
    `--chrome-flags="--headless --no-sandbox --disable-gpu" ` +
    `--only-categories=performance,accessibility,best-practices,seo ` +
    `--quiet`,
    { encoding: "utf8", stdio: "inherit" }
  );

  // Parse and display scores
  const report = JSON.parse(fs.readFileSync(reportPath, "utf8"));
  const cats = report.categories;
  const scores = {
    Performance: Math.round(cats.performance?.score * 100) || "N/A",
    Accessibility: Math.round(cats.accessibility?.score * 100) || "N/A",
    "Best Practices": Math.round(cats["best-practices"]?.score * 100) || "N/A",
    SEO: Math.round(cats.seo?.score * 100) || "N/A",
  };

  console.log("\n" + "=".repeat(60));
  console.log("  LIGHTHOUSE RESULTS");
  console.log("=".repeat(60));
  for (const [cat, score] of Object.entries(scores)) {
    const icon = score >= 90 ? "✅" : score >= 70 ? "⚠️ " : "❌";
    console.log(`  ${icon} ${cat.padEnd(20)} ${score}/100`);
  }
  console.log("=".repeat(60));

  // Agency target check
  const allPass = Object.values(scores).every((s) => s >= 80);
  if (allPass) {
    console.log("\n✅ VERDICT: PASSES agency standards\n");
  } else {
    console.log("\n⚠️  VERDICT: Needs improvement before agency delivery\n");
  }
} catch (err) {
  console.error("Lighthouse error:", err.message.slice(0, 300));
}

// ── Cleanup ────────────────────────────────────────────────────────────────
if (serverProcess) {
  try { process.kill(-serverProcess.pid); } catch {}
}

console.log(`\n📄 Full report saved to: audit-report.json\n`);

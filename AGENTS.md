# AGENTS.md - claude-duet-teardown

## Project Goal
Build a single-file, zero-build interactive web app (index.html) presenting a technical security, autonomy, economics, and multi-agent teardown of Anthropic Claude Duet (GA Dec 10, 2026).

## Stack & Environment Constraints
- Pure vanilla HTML5, CSS3, and ES6+ JavaScript in a single index.html.
- Zero build steps: no npm, React, TypeScript, Vite, or Tailwind.
- CDN-only GSAP + ScrollTrigger (pinned HTTPS) with pure CSS + IntersectionObserver fallback.
- Light architectural editorial color scheme (no hardcoded dark themes).
- Deploy target: Cloudflare Pages static root (no build command, output directory .).
- Execution: remote-only via agy --remote-agent.

## Context Offloading Map
- docs/content-data.md - All ground-truth facts, 14 evaluation Q&As, pricing, and architecture details.
- .agent/skills/zero-build-ui.md - CSS tokens, layout rules, animation constraints, and accessibility rules.
- .agent/hooks/pre-commit.sh - Pre-commit gate enforcing line limits and blocking bundler files.

## Required Interactive Modules
1. Executive Header & Risk Scorecard: Summary stats for GA date, isolation model, checkout rails, and quota pooling.
2. Axis Filter Tabs (4 Domains): Security & Blast Radius, Autonomy & Memory, Platform & Economics, Multi-Agent & Teams.
3. Expandable Q&A Teardown Cards: All 14 questions mapped to exact Claude Duet findings with status badges.
4. Trust Boundary & Approval Flow Diagram: Pure HTML/CSS interactive SVG/DOM diagram.
5. Audit Checklist (localStorage): Interactive vendor due-diligence checklist persisted in localStorage.

## Hard Guardrails
- Keep AGENTS.md strictly under 100 lines and 800 tokens.
- Never invent metrics, CVEs, or unverified specs beyond docs/content-data.md.
- Pin any external CDN URLs to exact HTTPS versions.

# AGY Execution Prompts & Contingencies

## Primary /goal Prompt (Run via agy --remote-agent)
/goal Read AGENTS.md, docs/content-data.md, and .agent/skills/zero-build-ui.md. Build the complete single-file index.html interactive security teardown for Anthropic Claude Duet. Include all 5 required interactive modules, light editorial palette, keyboard-accessible tabs/accordions, SVG/DOM trust-boundary diagram, and localStorage checklist. Do not invent facts or create bundler files. Verify with ./.agent/hooks/pre-commit.sh.

## Contingency Plans
- Plan A (Primary): Run /goal via agy --remote-agent, push index.html to main, connect repo to Cloudflare Pages (no build command, output directory .).
- Plan B (CDN Blocked): Strip GSAP CDN script tags and animate with pure CSS + IntersectionObserver.
- Plan C (Token Limit): Split into two passes (Pass 1: HTML/CSS/diagram; Pass 2: 14 Q&As + localStorage checklist).
- Plan D (Mirror Fallback): Enable GitHub Pages from branch main root /.

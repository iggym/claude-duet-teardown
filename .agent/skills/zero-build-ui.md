# Local UI Skill - Zero-Build Editorial Light

## Design Tokens (:root)
--bg: #f8f7f4;
--surface: #ffffff;
--surface-alt: #f0eee9;
--text: #1c1b18;
--text-muted: #5c5952;
--border: #ddd9d0;
--accent: #1d4e89;
--status-hard: #1e6f50;
--status-ood: #1d4e89;
--status-partial: #9a5b13;
--status-single: #5a4e8c;

## Rules
- Single index.html file with one <script> block.
- CSS Grid and Flexbox responsive layout (single column under 768px).
- No dark mode hardcoding or build tools.
- Include ARIA attributes (aria-expanded, aria-selected, role=tablist).
- Persist checklist state in localStorage key: claude-duet-teardown-checks.
- Load GSAP + ScrollTrigger from [https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js](https://cdnjs.cloudflare.com/ajax/libs/gsap/3.12.5/gsap.min.js) with IntersectionObserver fallback.

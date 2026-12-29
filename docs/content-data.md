# Claude Duet Technical Teardown Data (GA: December 10, 2026)

## 1. Security, Isolation & Blast Radius
| Question | Finding | Posture |
| --- | --- | --- |
| Trust boundary between agent & credentials | Uses Claude Managed Agents credential isolation pattern. Passwords, cookies, and sign-in tokens never enter model context. Passwords go through an in-app phishing-guarded form encrypted with a single-use key held only on the cloud browser VM. API/token calls use placeholders injected out-of-band by an external proxy. 1Password integration listed as coming soon. | Out-of-Model |
| Multi-bot VM sharing | Structured as one assistant with topic channels sharing a single memory, rather than parallel independent bots. Cloud browser runs in a dedicated VM separate from the agent process; agent uses fixed commands (`open`, `click`, `type`) and cannot read raw browser cookies. | Single-Agent |
| Egress filtering & covert exfiltration | Out-of-band network egress controls enforced; Team orgs that disabled network egress are excluded from auto-enablement. Granular L7 packet-inspection specs for bodiless GET/HEAD/OPTIONS, DNS tunneling, or unapproved query params to allowlisted domains are not published. Browser uses distinct User-Agent and published Anthropic IP ranges. | Partial/Opaque |
| CAPTCHAs, MFA & payment walls | As of Dec 10, 2026 GA, supports live browser viewing and human-in-the-loop takeover (unavailable in initial Oct preview). User can watch, take over to clear CAPTCHA/MFA/checkout, and hand control back. | Hard-Blocked |

## 2. Autonomy, Memory & Failure Modes
| Question | Finding | Posture |
| --- | --- | --- |
| Auditing & rolling back learned skills/memory | Inherits existing Claude account memory, skills, and connected apps; cites inputs (email, file, spreadsheet). No native Git-style diff, version history, or rollback log for silently updated memory inside Duet. | Partial/Opaque |
| Preventing silent 3:00 AM loops | Checks connected accounts only every few hours rather than continuous event-driven polling. Background checks draw from the unified 5-hour and weekly quota pool shared with Claude Chat and Claude Code. Hitting cap causes a "5-Hour Limit Reached" stall unless pay-as-you-go overflow credits are enabled. | Out-of-Model |
| Drafting vs. committing enforcement | Approval gates run outside the task-executing model. Reads/drafts run autonomously; sending messages, payments, signing documents, or deleting data pause the micro-VM for explicit approval showing action, destination, and content. External classifier blocks card numbers and government IDs. Trading securities, moving bank funds, and accessing someone else's account are hard-blocked even with approval. | Hard-Blocked |
| Multi-party state & indirect prompt injection | Three layers: model safety training, prompt-injection defenses, and an out-of-model auto-mode classifier checking whether actions match user intent. Classifier can miss edge cases or over-flag benign text, so it sits alongside deterministic approval gates. | Out-of-Model |

## 3. Platform Friction & Unit Economics
| Question | Finding | Posture |
| --- | --- | --- |
| Surviving merchant & platform pushback | Prioritizes official APIs and MCPs (15,000+ connectors and plugins in Claude Marketplace as of Dec 10, 2026). Falls back to cloud browser; several major websites chose to block Duet via its published User-Agent and IP ranges. Checkout uses one-time merchant-locked virtual cards via Stripe Link or Shopify Shop Pay (US). | Partial/Opaque |
| Liability on unauthorized transactions | Explicit per-transaction approval via single-use virtual card (Stripe Link or Shop Pay). No platform-backed chargeback guarantee or transaction insurance advertised; liability generally flows back to user and payment-rail dispute rules. | Partial/Opaque |
| Compute/API unit economics | No free tier. Bundled in Pro ($20/mo, $17 annual), Max ($100/mo), Ultra ($200/mo), Team ($20-$25/seat standard, $100-$125/seat premium). Enterprise private beta ($20/seat/mo + API usage). Margins protected via few-hour polling throttle and unified 5-hour/weekly quota pool. Custom hosted Managed Agents loops bill $0.08/active session-hour + Opus 5.5 token rates. | Out-of-Model |
| Context portability | MCP connectors are portable and standard skills/prompts can be reused. Accumulated conversational memory and hosted runtime state remain tied to Claude subscription and Anthropic ecosystem. | Partial/Opaque |

## 4. Multi-Agent & Team Dynamics
| Question | Finding | Posture |
| --- | --- | --- |
| Multi-bot handoff synchronization | Single assistant with topic channels avoids cross-bot filesystem race conditions by design. Primary stale-state risk is human-induced latency during async approval pauses if external CRM/ticket state changes before sign-off. | Single-Agent |
| Access scoping in shared workspaces | Team plans auto-enabled Dec 17, 2026 unless disabled by an owner. Seat/org governance excludes model training on content by default. Actions execute under the individual user's connected apps and OAuth identity, not a shared org-wide service account. | Out-of-Model |

## Vendor Due-Diligence Checklist
- Confirm whether L7 egress rules block bodiless GET/HEAD/OPTIONS and DNS tunneling on allowlisted domains.
- Verify Team org egress setting before Dec 17, 2026 auto-enablement policy applies.
- Document which workflows hit the 5-hour quota pool vs. requiring pay-as-you-go overflow.
- Map high-risk sites that block Duet's published User-Agent or Anthropic IP ranges.
- Audit MCP connector scopes so individual OAuth tokens follow least-privilege rules.

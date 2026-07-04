---
name: brand-research
description: Use when the user wants to pitch a brand and needs it researched first — gathers recent campaigns, values, existing creator partners, likely partnership contact, and 2-3 personalization hooks before any pitch is drafted.
version: 1.0.0
metadata:
  hermes:
    tags: [outreach, research, creator, brands]
    category: outreach
    requires_toolsets: [web]
---

# Brand Research

## When to use this
Before drafting any pitch. The single biggest lever on reply rate is personalization: ~15 minutes of real brand research roughly doubles response rates. Never let `pitch-writer` run without this first (or without notes the user supplied).

## What you produce
A brand brief saved to `~/.hermes/skills/outreach/brands/<brand-slug>.md` AND stored in memory, containing everything `pitch-writer` needs. Also check the brand against `../_profile/boundaries.md` and STOP with a warning if it violates a hard rule.

## Steps
1. **Boundary check first.** Read `~/.hermes/skills/outreach/_profile/boundaries.md`. If the brand is in a "won't work with" category or hits a hard rule, warn the user and ask whether to continue before spending research effort.
2. **Gather** (use web search + browser). Aim for concrete, recent, specific facts — not marketing fluff:
   - Recent campaigns / product launches / collabs (last 6–12 months). Get names and dates.
   - Brand values & tone of voice (from their site "About", recent posts).
   - Creators they already partner with, and roughly what tier — signals whether they pay and who they like.
   - Likely **partnership / PR contact**: search LinkedIn for "influencer/partnerships/brand marketing" titles at the company; check the site's press/contact page. Note the email pattern (e.g. `first.last@domain`) — do NOT invent an address; record confidence.
   - Their Instagram handle (verify it's the official one).
3. **Distill 2–3 personalization hooks** — specific, true things the pitch can open with. A hook is a fact + why it connects to this creator's audience. Bad: "I love your brand." Good: "your March refillable-packaging launch — my audience asks about low-waste swaps constantly."
4. **Save** the brief using the template in `references/research-checklist.md`. Update the pipeline: set this brand's status to `Researching` (hand to the `pipeline` skill).
5. **Flag gaps honestly.** If you couldn't find a contact email or recent campaign, say so — don't pad. `pitch-writer` needs to know what's real.

## Rules
- Only record facts you actually found. Never fabricate numbers, campaigns, or contact emails.
- Prefer the last 6 months. A stale "hook" (a campaign from 2 years ago) reads as lazy.
- Keep the brief scannable — bullets, not prose.

## Example
User: "research Glossier before I pitch them"
→ boundary check passes → web search + browse glossier.com + recent IG + LinkedIn → save brief with: latest launch (name + date), 2 values, 3 creators they've used, best-guess contact + confidence, 3 hooks → set status `Researching` → tell the user the 3 hooks and any gaps.

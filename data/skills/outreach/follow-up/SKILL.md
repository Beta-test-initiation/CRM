---
name: follow-up
description: Use when checking which pitched brands are due for a follow-up, or when drafting a follow-up message — enforces the creator follow-up cadence (wait 5-7 business days, max 2 follow-ups, same thread, add value each time) and drafts in the creator's voice. Draft-only.
version: 1.0.0
metadata:
  hermes:
    tags: [outreach, follow-up, email, creator]
    category: outreach
    related_skills: [pipeline, anti-ai-writing]
---

# Follow-up

## When to use this
- "Who's due for follow-up?" — list brands past their follow-up date.
- "Follow up with <brand>" — draft the next follow-up.
- On a schedule (see `config.yaml` → `outreach.followup`), surface due brands each morning.

## The cadence (creator norm — this is the default, kept per config)
- Wait **5–7 business days** after the last touch, then **follow-up #1**.
- Optional **follow-up #2** ~7–10 days after #1.
- **Max 2 follow-ups.** A third damages the relationship — stop.
- After 2 unanswered → set status `Passed/No-reply` and a re-engage reminder ~3 months out.

## Rules for the message itself
- **Same email thread** (reply, don't start fresh). For DMs, same conversation.
- **Under ~50 words.**
- **Add one new piece of value** — a recent relevant post, a fresh idea, a result — not just "bumping this."
- Never guilt-trip or fake urgency. One light, specific nudge.
- Run the `anti-ai-writing` gate before showing it.

## Steps
1. **"Who's due"**: ask `pipeline` for brands where `Next follow-up <= today`, status is `Contacted` or `Followed-up`, and `# follow-ups < 2`. List them with days-since-last-touch.
2. **Draft**: read the brand brief + the original pitch (what hook/ideas were used) + `../_profile/voice.md`. Use `templates/follow-up-1.md` or `follow-up-2.md`. Add one genuinely new value item.
3. **Gate**: run `anti-ai-writing`. Fix flags.
4. **Present** for the user to send (draft-only).
5. **On send**: hand to `pipeline` → status `Followed-up`, increment `# follow-ups`, update `Last touch` and `Next follow-up`, append to the Activity log.
6. **If already at 2 follow-ups**: don't draft a third. Recommend marking `Passed/No-reply` + 3-month re-engage.

## Example
"Who's due?" → pipeline returns Glossier (last touch 6 business days ago, 0 follow-ups) → draft a <50-word reply in the original thread adding a new idea ("just posted a refill Reel that hit 12k views — same energy I'd bring to yours") → anti-ai gate → present → on send, status `Followed-up`, next follow-up +8 days.

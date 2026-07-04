---
name: pitch-writer
description: Use when the user wants to draft an outreach pitch to a brand — produces an on-voice email pitch and a short Instagram DM from the creator's profile plus the brand brief, then runs the anti-ai-writing gate. Draft-only; the user sends.
version: 1.0.0
metadata:
  hermes:
    tags: [outreach, writing, email, instagram, creator]
    category: outreach
    related_skills: [brand-research, anti-ai-writing, pipeline]
---

# Pitch Writer

## When to use this
When the user says "pitch <brand>", "draft an email/DM to <brand>", etc. Produces two drafts (email + IG DM). **Draft-only: never send. The user reviews and sends manually.**

## Inputs you read every run
- `~/.hermes/skills/outreach/_profile/creator-profile.md` — who the creator is, stats, offers.
- `~/.hermes/skills/outreach/_profile/voice.md` — cadence, phrases, banned words.
- `~/.hermes/skills/outreach/_profile/offers-and-rates.md` — what to propose + rate-quoting policy.
- `~/.hermes/skills/outreach/brands/<brand>.md` — the brief from `brand-research` (run it first if missing).
- Templates in `templates/` — starting structures, not fill-in-the-blank forms.

## Steps
1. **Confirm you have a brief.** No brief and no user-supplied notes → run `brand-research` first.
2. **Pick the strongest hook** from the brief (specific + recent + genuinely connects to this audience).
3. **Draft the email** (see `templates/email-pitch.md`):
   - Subject: brand name + niche + a benefit. Under ~50 chars. Never "Sponsorship Opportunity" / "Collaboration Opportunity".
   - Body: 150–250 words, 5–7 sentences. Structure: specific hook (1–2 lines) → who I am + why my audience fits them (2–3 lines) → 2–3 idea-led collab points tied to their goal → ONE precise CTA → signature with media-kit link.
   - Rates: follow the policy in `offers-and-rates.md` (default: propose the collab, no hard price in first touch).
4. **Draft the IG DM** (see `templates/dm-first-touch.md`):
   - Its job is to move the conversation to email, NOT to close. 3 sentences: personalized hook → one line on who I am + audience fit → one soft CTA (e.g. "mind if I send a couple of ideas to your email?"). ~60 seconds to read. No wall of text, no link in a first cold DM.
5. **Run the `anti-ai-writing` gate** on BOTH drafts before showing them. Fix every flag. This is mandatory, not optional.
6. **Present** both drafts + one line on which hook you used and why. Offer to tweak.
7. **On approval**, hand to `pipeline`: set status `Drafted` → after the user confirms they sent, `Contacted` with date, channel, subject line, and hook used.

## Rules
- Everything must be true. Only claim stats/results that are in `creator-profile.md`.
- One CTA. Precise beats open-ended ("Are you planning Q4 creator collabs?" beats "let me know if interested").
- Match `voice.md`. If a sample sounds like the creator, mirror that rhythm; use their real phrases.
- Draft-only. Do not send email or DM. (Email-send is disabled by config: `outreach.email_mode: draft`.)

## Example
User: "pitch Glossier"
→ read profile + Glossier brief → hook = March refillable launch → email (subject "Glossier refills + a low-waste beauty audience", 180 words, one CTA asking about Q3 creator plans) + DM (3 sentences ending "ok if I send two ideas to your partnerships email?") → anti-ai gate → present both, note hook → on send, log `Contacted`.

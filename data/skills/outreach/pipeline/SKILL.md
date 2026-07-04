---
name: pipeline
description: Use to read or update the brand-outreach pipeline in Google Sheets — moves brands through status stages, appends every status change to an activity log, answers "who's due for follow-up", and reports metrics on what's converting. The single source of truth for outreach state.
version: 1.0.0
metadata:
  hermes:
    tags: [outreach, crm, pipeline, google-sheets, metrics]
    category: outreach
    requires_toolsets: [google-workspace]
    config:
      - key: outreach.pipeline_sheet_id_env
        description: "Name of the env var holding the Google Sheet ID"
        default: "PIPELINE_SHEET_ID"
        prompt: "Env var name for your pipeline Sheet ID"
---

# Pipeline (Google Sheets)

## When to use this
Any time outreach state changes or is queried: after research, after a pitch is sent, after a follow-up, when a brand replies, when the user asks "who's due" or "how's outreach going". Other skills call this one to record state — don't track status anywhere else.

## Where the data lives
- Google Sheet ID: env var `${PIPELINE_SHEET_ID}` (set in `~/.hermes/.env`; never hardcode it).
- Accessed via the Google Workspace skill (OAuth2 read/write/append).
- Schema (tabs + columns): see `references/sheet-schema.md`. If the sheet is empty, create the three tabs and headers from that file first.

## The three tabs
1. **Pipeline** — one row per brand, current state. Update in place.
2. **Activity log** — append-only. One row per event. NEVER overwrite; always append.
3. **Dashboard** — formula-driven metrics. Don't hand-edit; it reads from Activity log.

## Status stages
`Researching → Drafted → Contacted → Followed-up → Replied → Negotiating → Won → Passed/No-reply`

## Steps — updating
1. Find the brand's row in **Pipeline** (match on Brand). Create it if new.
2. Update the changed fields (Status, Last touch, Next follow-up, # follow-ups, Rate quoted, Notes, Outcome).
3. **Append a row to Activity log** with: timestamp, brand, event, channel, subject line used, hook used, notes. This is what makes metrics work — never skip it.
4. Keep Hermes memory in sync (remember the outcome so future pitches recall context).
5. When setting `Contacted` or `Followed-up`, compute `Next follow-up` from the cadence (default +5–7 business days for #1, +7–10 for #2; read `config.yaml` → `outreach.followup`).

## Steps — querying
- **"Who's due"**: from Pipeline, return rows where `Next follow-up <= today`, status in {Contacted, Followed-up}, `# follow-ups < 2`. Sort by most overdue.
- **"How's it going" / metrics**: read the Dashboard tab and summarize — response rate overall + by channel + by category, funnel conversion, which subject lines/hooks converted, volume trend. Call out the single clearest "what's working" and "what's not".

## Rules
- Activity log is append-only. Overwriting it destroys the metrics history.
- Never invent outcomes. Only log events that happened (pitch sent, reply received, etc.).
- Store only the sheet ID reference by env-var name; no credentials or IDs in the skill text.

## Example
pitch-writer says "Glossier email sent" → find/create Glossier row → Status `Contacted`, Date today, Next follow-up +6 business days, subject + hook recorded → append Activity log row (event: pitched, channel: email, subject, hook) → confirm.
User: "how's outreach going?" → read Dashboard → "23% reply rate overall; DMs converting 2× email in beauty; the 'refill launch' hook got 3 of your 4 replies; slowest stage is Replied→Negotiating."

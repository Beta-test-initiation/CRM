# Brand-Outreach Agent (Hermes skill pack)

A brand-outreach agent for an Instagram creator, built as a [Hermes](https://hermes-agent.nousresearch.com/) skill pack and run in Docker. It researches a brand, drafts an on-voice email and Instagram DM, applies an anti-AI-writing gate, and tracks the pipeline in Google Sheets with metrics. Instagram messages are draft-only; email is draft-only in the current configuration.

Specification: [PRD-Hermes.md](PRD-Hermes.md). Deployment steps: [DEPLOY.md](DEPLOY.md). Worked example (fictional creator and brand): [examples/](examples/) — a filled-in voice file, a sample brand brief, and a full pitch with the anti-AI audit.

## Layout
```
Dockerfile              base image (Hermes v2026.6.5), built-in skills retained
docker-compose.yml      bind-mounts ./data, exposes gateway (8642) + dashboard (9119)
data/                   mounted to /opt/data — the single source of truth
├── config.yaml         model (OpenRouter), web backend, outreach settings
├── .env                secrets (git-ignored; copy from .env.example)
└── skills/outreach/
    ├── _profile/       voice, stats, rates, boundaries — filled in locally
    ├── brand-research/ brand → brief + personalization hooks
    ├── pitch-writer/   drafts email + DM from profile + brief
    ├── anti-ai-writing/ voice gate applied to every message
    ├── follow-up/      5–7 day cadence, max 2, drafted follow-ups
    ├── pipeline/       Google Sheet: status + append-only log + metrics
    └── brands/         generated briefs
```

## Skills
| Skill | Function |
|---|---|
| `brand-research` | Gathers recent campaigns, values, existing creator partners, likely contact, and personalization hooks. Checks brand against boundaries first. |
| `pitch-writer` | Drafts a 150–250 word email and a 3-sentence Instagram DM from the profile and brief. Applies the anti-AI-writing gate. |
| `anti-ai-writing` | Final voice filter on every message: kills negative parallelism, opener clichés, hype, and formatting tells. |
| `follow-up` | Enforces the cadence (5–7 business days, max 2, same thread, one new value item) and drafts follow-ups. |
| `pipeline` | Reads and writes the Google Sheet, appends every status change to an activity log, answers "who's due", and reports metrics. |

## Setup
See [DEPLOY.md](DEPLOY.md). Summary:
1. `cp data/.env.example data/.env` and set `OPENROUTER_API_KEY`, `PIPELINE_SHEET_ID`.
2. `docker compose run --rm hermes setup` then `docker compose run --rm hermes gateway setup` (Google Workspace OAuth).
3. `docker compose up -d --build`.
4. Fill in `data/skills/outreach/_profile/` (voice.md carries the writing samples that shape every pitch).

## Usage
Via the dashboard (http://localhost:9119) or CLI (`docker exec -it hermes-outreach /opt/hermes/.venv/bin/hermes`):
- `research <brand>` — brand brief and hooks
- `pitch <brand>` — email and DM drafts to review and send
- `who's due for follow-up?` — due list and drafted follow-ups
- `mark <brand> as replied` — updates the sheet
- `how's outreach going?` — metrics from the Dashboard tab

## Safety
- Instagram is draft-only; automated DMs risk account restriction.
- Email is draft-only in the current configuration (`outreach.email_mode: draft`).
- Secrets remain in `data/.env`. No personal data is committed.

# Deployment — Docker Desktop

The agent runs as a Hermes container on Docker Desktop. State lives in `./data`, bind-mounted to `/opt/data` (the container's single source of truth: config, secrets, skills, memory, sessions). The container is available while Docker Desktop is running.

## Prerequisites
- Docker Desktop (macOS).
- An OpenRouter API key.
- A Google account for Workspace (Sheets + Gmail) access.

## First run
1. Create secrets:
   ```bash
   cp data/.env.example data/.env
   ```
   Set `OPENROUTER_API_KEY` and `PIPELINE_SHEET_ID` in `data/.env`.

2. Run the setup wizard (writes tokens into `data/.env`):
   ```bash
   docker compose run --rm hermes setup
   ```

3. Connect Google Workspace (Sheets + Gmail) and complete the OAuth flow when prompted:
   ```bash
   docker compose run --rm hermes gateway setup
   ```
   The OAuth redirect opens in the host browser; tokens persist in `./data`.

4. Start the agent:
   ```bash
   docker compose up -d --build
   ```

## Interaction
- **Dashboard:** http://localhost:9119
- **CLI chat** inside the running container:
  ```bash
  docker exec -it hermes-outreach /opt/hermes/.venv/bin/hermes
  ```
- **Gateway API:** port 8642 (also used by messaging connectors configured in `gateway setup`).

## Common commands
```bash
docker compose logs -f          # view logs
docker compose restart          # restart after editing data/config.yaml or skills
docker compose down             # stop
```

Skill edits under `data/skills/outreach/` apply on restart. No rebuild is required for skill or config changes; rebuild only to change the base image version.

## Model
Set in `data/config.yaml` (`anthropic/claude-sonnet-5` via OpenRouter by default). Change `model.default` to switch; confirm slugs at openrouter.ai/models.

## Upgrade the base image
Update the tag in the `Dockerfile`, then:
```bash
docker compose up -d --build
```
Configuration migrates on startup; timestamped backups are written first.

## Backup
Back up `./data`. It contains config, memory, learned skills, and pipeline state. Excluded from git: `data/.env`, `data/memories/`, `data/sessions/`, `data/logs/`, and the filled-in `_profile/`.

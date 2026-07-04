FROM nousresearch/hermes-agent:v2026.6.5

# Built-in skills (Google Workspace, browser, web search) are required by the
# outreach pack and remain in the image. Custom skills load from the
# bind-mounted /opt/data/skills directory defined in docker-compose.yml.

CMD ["gateway", "run"]

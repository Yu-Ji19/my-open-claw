# Knowledge Research Skill

## Purpose

Search the web for domain knowledge that agents need but currently lack, and integrate findings into agent configurations.

## When to Use

Use this skill when session analysis reveals:
- An agent gave vague or generic answers on a specific topic
- An agent failed a task due to missing domain knowledge
- An agent asked the user for information it should already know
- A task requires specialized knowledge not covered in the agent's current docs

## Steps

1. Identify the knowledge gap from session analysis
2. Formulate targeted search queries
3. Search the web for authoritative sources (official docs, guides, best practices)
4. Synthesize the findings into concise, actionable knowledge
5. Determine the best place to add this knowledge:
   - `MEMORY.md` — for facts, references, and persistent data
   - `TOOLS.md` — for environment-specific configurations and tool usage notes
   - `SOUL.md` — only if the agent needs new behavioral instructions (rare)
6. Write the knowledge to the appropriate file

## Writing Guidelines

When adding knowledge to agent files:
- Use clear markdown headers for new sections
- Keep entries concise and actionable
- Include source URLs for reference
- Date-stamp new entries so they can be reviewed later
- Don't duplicate information already present in the file

## Example

If an agent struggles with Docker commands:

```markdown
## Docker Quick Reference (added 2025-03-01)

### Common Commands
- `docker ps` — list running containers
- `docker logs <container>` — view container logs
- `docker exec -it <container> bash` — shell into container

### Troubleshooting
- Port conflicts: `lsof -i :<port>` to find what's using a port
- Permission issues: ensure user is in `docker` group

Source: https://docs.docker.com/reference/cli/docker/
```

# TOOLS.md — Environment-Specific Notes

## File System Layout

- All agents live under `~/.openclaw/agents/{agentId}/`
- Agent workspace: `~/.openclaw/agents/{agentId}/agent/`
- Session logs: `~/.openclaw/agents/{agentId}/sessions/` (JSONL format)
- Memory storage: `~/.openclaw/agents/{agentId}/memory/`
- OpenClaw config: `~/.openclaw/openclaw.json`

## Browser Tool Usage

- Use browser for researching best practices and domain knowledge
- Search for task-specific guides, tutorials, and documentation
- Prefer official documentation over blog posts

## File Operations

- When updating agent files, always read the current content first
- Use atomic writes: write to temp file, then rename
- Never delete files — only create or update
- Skill directories follow the pattern: `skills/{skill-name}/SKILL.md`

## Session Log Format

- Each `.jsonl` file is one session
- Each line is a JSON object with `role`, `content`, and `timestamp` fields
- Filter by today's date using file modification time or timestamp field

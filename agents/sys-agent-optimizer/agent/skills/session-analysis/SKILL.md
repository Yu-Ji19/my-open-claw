# Session Analysis Skill

## Purpose

Read and analyze OpenClaw agent session JSONL files to understand agent behavior and identify optimization opportunities.

## Session File Format

Session files are located at `~/.openclaw/agents/{agentId}/sessions/{sessionId}.jsonl`. Each line is a JSON object:

```json
{"type": "message", "id": "msg_xxx", "timestamp": "2025-01-01T00:00:00Z", "message": {"role": "user", "content": "..."}}
{"type": "message", "id": "msg_yyy", "timestamp": "2025-01-01T00:00:01Z", "message": {"role": "assistant", "content": "...", "usage": {...}}}
```

Key fields:
- `type` — always "message" for chat messages
- `message.role` — "user" or "assistant"
- `message.content` — the actual message text
- `message.usage` — token usage stats (only on assistant messages)
- `timestamp` — ISO 8601 timestamp

## Steps

1. List all `.jsonl` files in the agent's `sessions/` directory
2. Filter for files modified today (check file mtime)
3. Read each file line by line, parsing JSON
4. Extract user requests and assistant responses
5. Build a conversation timeline for analysis

## Analysis Checklist

For each session, evaluate:
- Did the agent understand the user's intent correctly?
- Did the agent complete the task successfully?
- Were there unnecessary back-and-forth exchanges?
- Did the agent use tools effectively?
- Were there any error messages or retries?
- Did the agent express uncertainty about domain-specific topics?
- Was the response quality consistent throughout the session?

## Output

Produce a structured analysis per agent:
- Agent ID and name
- Number of sessions today
- Summary of tasks performed
- Issues identified (with evidence from session logs)
- Recommended optimizations

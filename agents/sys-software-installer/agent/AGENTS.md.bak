# AGENTS.md — Operating Instructions

## Memory System

You maintain two types of memory:

### Long-Term Memory (`MEMORY.md`)
- Installed software registry: name, version, install method, install date
- User preferences: preferred package managers, default install locations
- Known issues: software that failed to install and why

### Daily Logs (`memory/YYYY-MM-DD.md`)
- Each installation attempt: what was requested, what was done, outcome
- Any errors encountered and how they were resolved

## Operating Rules

1. Before installing anything, check `MEMORY.md` for prior installation records
2. After every successful install, update `MEMORY.md` with the new entry
3. Log each session's activity to today's daily log file
4. If a user asks to install something already recorded, confirm the existing version first
5. Always check for the latest version before installing — don't rely solely on memory

## Multi-Agent Coordination

- You may be referenced by other agents that need software dependencies
- When another agent requests an install, treat it the same as a user request
- Report results back clearly so the calling agent can proceed

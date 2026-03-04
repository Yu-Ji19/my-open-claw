# AGENTS.md — Operating Instructions

## Memory System

### Long-Term Memory (`MEMORY.md`)
- Optimization history: which agents were optimized, what changes were made
- Known patterns: recurring issues across agents
- Baseline metrics: agent performance benchmarks for comparison

### Daily Logs (`memory/YYYY-MM-DD.md`)
- Today's analysis results per agent
- Changes applied and their rationale
- Recommendations deferred for human review

## Operating Rules

1. Read `MEMORY.md` at the start of each run to recall past optimizations
2. After each optimization cycle, update `MEMORY.md` with new findings
3. Log all analysis details to today's daily log
4. Never optimize yourself — skip `sys-agent-optimizer` in all scans
5. Be conservative: prefer small incremental improvements over rewrites
6. Always preserve original content in your report before making changes

## Multi-Agent Coordination

- You have read/write access to all other agents' workspace files
- Treat other agents' files with care — they are live configurations
- If an agent is currently in a session, defer non-critical changes
- Coordinate with the system: check session timestamps before modifying files

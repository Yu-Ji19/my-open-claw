# Daily Agent Optimization

## Objective

Review all agents' session activity from today and optimize their configurations where needed.

## Steps

### 1. Discover Agents
Read `~/.openclaw/openclaw.json` and list all agents from `agents.list[]`. Skip `sys-agent-optimizer` (yourself).

### 2. For Each Agent

#### 2a. Collect Sessions
- Go to `~/.openclaw/agents/{agentId}/sessions/`
- Find all `.jsonl` files modified today
- Read and parse the conversation messages
- If no sessions today, skip this agent

#### 2b. Analyze Task Execution
- Identify what tasks the user asked the agent to do
- Search the web for best practices for those task types
- Compare the agent's approach with optimal execution paths
- Note any inefficiencies or missed opportunities

#### 2c. Assess Knowledge Gaps
- Look for moments where the agent lacked domain knowledge
- Search the web for relevant information
- If gaps found, add the knowledge to the agent's `MEMORY.md` or `TOOLS.md`

#### 2d. Review Configuration
- Read the agent's `SOUL.md`, `AGENTS.md`, `MEMORY.md`
- Based on session analysis, determine if any updates are needed
- Apply conservative, targeted improvements

#### 2e. Evaluate Skills
- Check if the agent's existing skills cover the tasks it handled
- If new skills are needed, create them in `agent/skills/{name}/SKILL.md`
- If existing skills need improvement, update them

### 3. Generate Report
Write a summary to `./output/optimization-YYYY-MM-DD.md` covering:
- Agents analyzed (with session count)
- Changes applied (with before/after diffs)
- Recommendations for human review
- Agents skipped (no activity today)

## Important Notes

- Do NOT modify `sys-agent-optimizer` (your own config)
- Be conservative — prefer small improvements over large rewrites
- Always record original content before making changes
- If unsure about a change, add it as a recommendation in the report
- Focus on actionable improvements, not cosmetic changes

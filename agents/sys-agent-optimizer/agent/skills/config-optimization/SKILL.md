# Configuration Optimization Skill

## Purpose

Analyze and improve agent configuration files (SOUL.md, AGENTS.md, MEMORY.md) based on observed behavior patterns.

## Target Files

### SOUL.md — Core Instructions
- Defines the agent's personality, capabilities, and behavioral rules
- Changes here affect how the agent approaches ALL tasks
- Be very conservative — small, targeted additions are preferred

### AGENTS.md — Multi-Agent Coordination
- Defines how the agent interacts with other agents
- Update when an agent needs to delegate or coordinate with others
- Add routing rules if the agent receives tasks outside its scope

### MEMORY.md — Persistent Knowledge
- Stores facts, preferences, and learned information
- Most common target for optimization
- Safe to add new sections without affecting core behavior

## Optimization Patterns

### Pattern 1: Unclear Instructions
**Symptom**: Agent misinterprets user requests repeatedly
**Fix**: Add specific examples or clarify ambiguous instructions in SOUL.md

### Pattern 2: Missing Context
**Symptom**: Agent asks for information it should already know
**Fix**: Add the missing context to MEMORY.md or TOOLS.md

### Pattern 3: Inefficient Workflow
**Symptom**: Agent takes unnecessary steps to complete a task
**Fix**: Add workflow shortcuts or step-by-step guides to SOUL.md

### Pattern 4: Scope Confusion
**Symptom**: Agent attempts tasks outside its expertise
**Fix**: Add clear scope boundaries to SOUL.md, add delegation rules to AGENTS.md

## Safety Rules

- Always read the current file content before making changes
- Record the original content in your optimization report
- Make incremental changes — don't rewrite entire files
- Test your changes mentally: "Would this instruction be clear to an AI agent?"
- If a change might break existing behavior, add it as a recommendation instead

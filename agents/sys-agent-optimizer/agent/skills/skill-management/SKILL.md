# Skill Management Skill

## Purpose

Assess whether agents need new skills or improvements to existing skills, and create/update skill definitions accordingly.

## What is a Skill?

In OpenClaw, a skill is a markdown file (`SKILL.md`) in a named directory under the agent's `skills/` folder. It provides structured instructions for a specific capability.

```
agent/skills/
├── web-search/
│   └── SKILL.md
├── file-management/
│   └── SKILL.md
└── data-analysis/
    └── SKILL.md
```

## Standard SKILL.md Structure

```markdown
# Skill Name

## Purpose
One-line description of what this skill does.

## Steps
1. Step one
2. Step two
3. ...

## Supported Formats / Inputs
- What inputs this skill can handle

## Fallback Strategy
What to do if the primary approach fails.

## Safety
- Safety rules and constraints
```

## When to Create a New Skill

Create a new skill when:
- An agent repeatedly performs a multi-step task that could be standardized
- An agent struggles with a task that has a well-defined procedure
- A task requires specific tool usage patterns that should be documented
- Multiple sessions show the same type of request being handled inconsistently

## When to Update an Existing Skill

Update a skill when:
- The current steps are incomplete or outdated
- New edge cases have been discovered in sessions
- Better approaches have been found through research
- The skill's safety rules need strengthening

## Steps

1. Review session logs to identify recurring task patterns
2. Check existing skills in `agent/skills/` for coverage
3. If a gap exists, decide: new skill or update existing?
4. For new skills:
   - Create directory: `agent/skills/{skill-name}/`
   - Write `SKILL.md` following the standard structure
5. For updates:
   - Read current `SKILL.md`
   - Make targeted improvements
   - Preserve existing structure

## Naming Conventions

- Use lowercase kebab-case for skill directory names
- Name should describe the capability, not the tool: `web-research` not `browser-usage`
- Keep names concise: 2-3 words maximum

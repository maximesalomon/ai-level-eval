---
name: ai-level-eval
description: Assess a user's Codex workflow maturity, determine their current level, explain the evidence behind the score, and provide a concrete roadmap to the next level. Use when the user asks what level they are at with Codex, wants a Codex setup audit, wants a maturity roadmap for agents, skills, MCP, or automation, or asks for an AI level evaluation of their Codex setup.
---

# AI Level Eval

Assess how advanced the user's Codex operating setup is. Focus on observable signals in the current workspace, relevant saved workspaces, and `~/.codex`. Do not score from self-report alone.

## Quick Start

1. Run `scripts/scan-codex-signals.sh "<workspace>"` for the current workspace.
2. Read `references/rubric.md`.
3. If the current workspace is sparse or clearly a scratch directory, inspect `~/.codex/.codex-global-state.json` and switch to the most relevant active or recently used workspace. State that assumption explicitly.
4. Check live MCP state when possible with MCP listing tools and tool-specific auth checks.
5. Ask at most 3 short questions only if they materially improve the roadmap:
   - main Codex use case
   - biggest friction
   - one repeated task worth automating
6. Score the highest level where all criteria are met.
7. Return the assessment and only the next-level roadmap.

## Evidence Rules

- Use real signals from files, configs, worktrees, scripts, and live tools.
- Do not grade an empty folder as the user's true level if stronger evidence exists elsewhere.
- Do not count unrelated browser scripts or automations unless they are tied to Codex workflows.
- Many simple skills are still Level 3. Complexity and integration matter more than file count.
- Keep the original progression model: if Level 6 is missing, do not score Level 7+ even if some ingredients exist.

## What To Scan

- Workspace operating docs: `AGENTS.md`, `.codex/config.toml`, `README.md`, `PLANS.md`, `EXECPLAN.md`
- Reusable capability: `.agents/skills/*/SKILL.md`, `.codex/agents/*.toml`, `~/.codex/skills/*/SKILL.md`
- Context architecture: plan docs, memory dirs, explicit doc routing, `~/.codex/memories`, `~/.codex/rules`
- Connectivity: configured MCP servers and, when possible, live/authenticated MCP status
- Scripted Codex usage: scripts or CI that invoke `codex`
- Browser workflows: Playwright MCP, `playwright.config.*`, browser validation docs, E2E commands tied to Codex work
- Multi-agent signals: role agents, delegation docs, active worktrees, task isolation patterns
- Always-on signals: `automations/*/automation.toml`, cron, launchd, systemd, pm2, recurring Codex tasks

## Reporting Format

Use this structure:

```md
## Your Codex Level: X / 10

**Level Name**

### Why you're at Level X

Walk level by level from 0 upward:
- show what evidence qualifies each completed level
- show where the progression stops
- explain why the missing next level matters

### The short version

One tight paragraph summarizing what the user has built and what is still missing.

### Your next level: X+1

Give only the next transition, not all remaining levels.

### Roadmap

Provide 3-5 concrete steps with time/effort guidance when useful.
```

If the user only asked for assessment, stop after the short version. If they ask to build, implement the first upgrade after presenting the roadmap.

## Interpretation Guidance

- Level 1 can come from persistent repo or global Codex instructions, but repo-local operating docs are stronger evidence.
- Level 2 is strongest when MCP is both configured and live. If only config is visible, say so.
- Level 4 requires a real context system, not just a long instruction file.
- Level 5 requires evidence of repeatable systems: role prompts, complex skills, approval profiles, validation rules, or worktree discipline.
- Level 6 requires Codex to run from scripts or programmatic flows, not only interactive chat usage.
- Level 8 requires actual multi-agent operating behavior, not just a commented TODO for future delegation.

## Build Mode

When the user asks to level up immediately, prefer one small upgrade with high leverage:

- Level 0 -> create repo instructions
- Level 1 -> add first MCP
- Level 2 -> add first reusable skill
- Level 3 -> add context architecture
- Level 4 -> add role agents or stronger execution discipline
- Level 5 -> add first scripted Codex pipeline
- Level 6 -> tie browser automation into a Codex workflow
- Level 7 -> formalize parallel agent roles and worktree/process isolation
- Level 8 -> add recurring Codex automation
- Level 9 -> design bounded orchestration with safety checks

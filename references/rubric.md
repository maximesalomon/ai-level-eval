# Codex Level Rubric

Use the highest level where all criteria are met.

## Levels

| Level | Name | Required Signals |
| --- | --- | --- |
| 0 | Terminal Tourist | No persistent Codex instructions, no project skill system, no meaningful repo or global setup. |
| 1 | Grounded | Persistent Codex operating instructions exist: `AGENTS.md`, project docs routed by `.codex/config.toml`, or meaningful global rules. |
| 2 | Connected | At least one MCP or equivalent live tool connection is configured. Prefer live verification over config-only evidence. |
| 3 | Skilled | 3+ reusable skills, role prompts, or repeatable Codex task wrappers exist and are clearly intended for reuse. |
| 4 | Context Architect | There is a structured context system: routed docs, memory, plans, patterns, or project knowledge organized for Codex to reuse. |
| 5 | System Builder | Complex skills, role agents, validation matrix, worktree discipline, approval profiles, or documented delegation create a real operating system around Codex. |
| 6 | Pipeline Engineer | Codex is invoked from scripts, CI, or programmatic pipelines. Evidence includes `codex` in shell scripts, automation scripts, scheduled jobs, or structured machine-readable outputs. |
| 7 | Browser Commander | Browser automation is part of Codex workflows: Playwright MCP, browser-driven validation, screenshots, scraping, or PDF flows integrated with Codex work. |
| 8 | Multi-Agent Operator | Parallel specialist roles are actively used: multiple worktrees, task isolation, role-specific prompts, concurrent sessions, remote workers, or documented operating patterns. |
| 9 | Always On | Codex runs on a schedule or as standing infrastructure: automations, cron, launchd, systemd, pm2, or recurring unattended jobs. |
| 10 | Swarm Architect | Agents manage other agents or runs with bounded autonomy, safety checks, orchestration, and rollback thinking. |

## Promotion Rules

- A higher-level ingredient does not skip a missing lower level.
- Lots of short skills still count as Level 3 if they are not integrated into a larger system.
- Generic frontend Playwright tests do not automatically count for Level 7; they should be part of Codex's working environment or validation flow.
- A configured but disabled MCP counts weaker than a live authenticated server.
- Worktree scripts plus role prompts are strong Level 5 evidence. They support Level 8 only when they are clearly used as an active operating model.

## Suggested Questions

Ask only if the scan leaves the roadmap ambiguous:

1. What do you mainly use Codex for?
2. What is your biggest bottleneck right now?
3. What repeated task would you automate first?

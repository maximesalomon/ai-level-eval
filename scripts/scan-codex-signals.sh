#!/usr/bin/env bash
set -euo pipefail

workspace="${1:-$PWD}"
codex_home="${CODEX_HOME:-$HOME/.codex}"

if [[ ! -d "${workspace}" ]]; then
  echo "Workspace not found: ${workspace}" >&2
  exit 1
fi

section() {
  printf '\n[%s]\n' "$1"
}

line_count() {
  local path="$1"
  if [[ -f "${path}" ]]; then
    wc -l < "${path}" | tr -d ' '
  else
    printf '0'
  fi
}

print_if_exists() {
  local path="$1"
  if [[ -e "${path}" ]]; then
    printf '%s\n' "${path}"
  fi
}

section "paths"
printf 'workspace=%s\n' "${workspace}"
printf 'codex_home=%s\n' "${codex_home}"

section "workspace-docs"
for path in \
  "${workspace}/AGENTS.md" \
  "${workspace}/README.md" \
  "${workspace}/PLANS.md" \
  "${workspace}/EXECPLAN.md" \
  "${workspace}/.codex/config.toml"
do
  if [[ -f "${path}" ]]; then
    printf '%s lines=%s\n' "${path}" "$(line_count "${path}")"
  fi
done

section "workspace-skills"
find "${workspace}" -path '*/node_modules/*' -prune -o \
  -path '*/.git/*' -prune -o \
  -path '*/.next/*' -prune -o \
  -path '*/.codex/worktrees/*' -prune -o \
  -type f \( -path '*/.agents/skills/*/SKILL.md' -o -path '*/.codex/agents/*.toml' \) \
  -print | sort

section "global-codex"
print_if_exists "${codex_home}/rules"
print_if_exists "${codex_home}/memories"
print_if_exists "${codex_home}/skills"
print_if_exists "${codex_home}/.codex-global-state.json"

section "global-skills"
find "${codex_home}/skills" -maxdepth 3 -type f -name 'SKILL.md' 2>/dev/null | sort

section "automations"
find "${codex_home}" -maxdepth 4 -type f -name 'automation.toml' 2>/dev/null | sort

section "worktrees"
if git -C "${workspace}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -C "${workspace}" worktree list || true
else
  printf 'not-a-git-repo\n'
fi

section "codex-mentions"
rg -n --hidden \
  --glob '!**/node_modules/**' \
  --glob '!**/.git/**' \
  --glob '!**/.next/**' \
  --glob '!**/.codex/worktrees/**' \
  --glob '!**/dist/**' \
  --glob '!**/build/**' \
  --glob '!**/coverage/**' \
  '\bcodex\b|openai_docs|context7|figma|playwright|automation|worktree|agent' \
  "${workspace}" || true

section "scripted-codex"
rg -n --hidden \
  --glob '!**/node_modules/**' \
  --glob '!**/.git/**' \
  --glob '!**/.next/**' \
  --glob '!**/.codex/worktrees/**' \
  --glob '!**/dist/**' \
  --glob '!**/build/**' \
  --glob '!**/coverage/**' \
  --glob '!**/*.md' \
  '(^|[^[:alnum:]_-])codex([[:space:]]|$)' \
  "${workspace}" || true

section "global-state-snippet"
if [[ -f "${codex_home}/.codex-global-state.json" ]]; then
  rg -n '"active-workspace-roots"|"electron-saved-workspace-roots"' "${codex_home}/.codex-global-state.json" || true
fi

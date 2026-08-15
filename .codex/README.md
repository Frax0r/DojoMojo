# Codex Project Configuration

`AGENTS.md` is the only repository-level Codex instruction file loaded
automatically today. Codex discovers it at the repository root when a run
starts. Files under `.codex/**` are on-demand support material, not an invented
automatic rule system.

## Ownership

- Codex owns `AGENTS.md` and `.codex/**`.
- Claude owns `CLAUDE.md` and `.claude/**`.
- Shared product truth belongs under `docs/**`; do not copy it here.
- Shared collaboration evidence and handoffs belong in `.ai-collaboration/**`.

## Contents

- `context/CONTEXT-INDEX.md` — task-to-source router; read only the relevant row.
- `verification/context-load-check.md` — fresh-run evidence that root guidance
  loads and routing works.

## Growth rule

Do not mirror Claude's rules, agents, hooks, or skills. Add a nested
`AGENTS.md`, Codex skill, or other enforcement only when a decided directory
boundary requires it or an observed failure demonstrates the need.

When shared documents move, update routing here or in the context index, not by
duplicating the moved content.

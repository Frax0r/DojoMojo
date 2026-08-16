# AGENTS.md — Dojo (working title: Dojo Legacy / Dojo Mojo)

CONTEXT CANARY: `DOJO-CODEX-BASELINE-v1`

## Project state

This repository is a pre-production martial-arts RPG and dojo-management game.
Its validated repository foundation contains a Godot 4.7.1 .NET presentation
project, a pure `net10.0` Core, and headless Core tests, but no gameplay code.
The desired Golden Sun GBA / Octopath Traveler aesthetic is firm; its original
rendering, production method, gameplay architecture, content workflow, and
persistence direction and authority are recorded only in the decision register,
linked records, and shared standards.

Canonical status and task routing are not stored in this file. Start with:

1. `.ai-collaboration/STATE.md` for the active gate and write owner.
2. `.codex/context/CONTEXT-INDEX.md` for the smallest relevant document set.
3. The active feature's `workflow-state.json` before changing feature state.

Do not load the full design pack or compiled PRD by default.

## Authority

- The user is product owner, ultimate override, and Git publication owner.
- Codex leads the SDLC, holds gates, coordinates implementation, and records
  integrated rulings.
- Claude is an independent designer, architect, reviewer, and assigned
  implementer. Consider its evidence; do not accept or reject work by role.
- Codex owns `AGENTS.md`, `.codex/**`, `.chatGPT/**`, workflow state, and its
  entries/rulings under `.ai-collaboration/**`.
- Claude owns `CLAUDE.md` and `.claude/**`. Never edit those files unless the
  user explicitly overrides ownership for a bounded correction.
- `.ai-collaboration/CHANNEL.md` is append-only. Never modify an earlier entry.
- Only one agent edits an overlapping implementation surface at a time.

Detailed protocol: `.ai-collaboration/README.md`.

## Source precedence

When sources conflict:

1. Explicit user instruction
2. Accepted decision in the shared register
3. Active Codex workflow state or ruling, for process
4. Neutral shared standard under `docs/standards/**`
5. Design intent
6. Agent-specific guidance
7. Private memory

Process authority does not itself create product truth. Promote material product
rulings into the shared decision register.

## Decision discipline

- A design-document statement is not automatically an Accepted decision.
- Statuses are `Open`, `Exploring`, `Provisional`, `Accepted`, `Deferred`,
  `Rejected`, and `Superseded`.
- Stable decision IDs use `DD-NNN` and never depend on backlog order.
- Only one foundational topic may be `Exploring` at once.
- The user decides product direction; Codex records the status transition.
- Preserve alternatives, assumptions, evidence needs, trade-offs, and revisit
  triggers. Never harden brainstorms or prototypes into requirements silently.
- Automated correctness and player-experience validation are separate gates.

Use `docs/decisions/REGISTER.md` for status and the linked record for rationale.
Label unresolved design intent and assumptions honestly.

## SDLC gates

Determine the active stage from `.ai-collaboration/STATE.md` and the feature's
`workflow-state.json`, then use `.codex/context/CONTEXT-INDEX.md` to load only
the applicable gate contract and feature artifacts. Detailed gate rules are not
duplicated in this always-on file.

The shared lifecycle vocabulary is Intake, Refine, Assess/Route, Plan, Create,
Review, Validate, Evaluate, Integrate, and Learn.
`docs/standards/sdlc/README.md` owns the shared lifecycle and routing model;
load only the current contract under `docs/standards/sdlc/gates/**`. `DD-012`
retains rationale, status, trade-offs, and remaining evidence rather than a
competing operational copy.

Never Create before required Plan approval, skip a gate question, silently
repair failed evidence, or claim completion without the applicable Review,
Validate, Evaluate, and authority outcomes. Keep one locked feature slug and
honest state across every artifact.

Current SDLC artifacts live under `docs/sdlc/features/{slug}/`.

## Canonical engineering standard

For technical design, implementation, refactoring, review, or validation, read
`docs/standards/ENGINEERING-PRINCIPLES.md`. Its KISS, YAGNI, SSOT, DRY, SOLID,
Clean-Architecture, abstraction, and design-pattern rules are accepted project
standards. Apply them proportionately: dependency boundaries and testability
are mandatory, while speculative abstractions and pattern-for-pattern's-sake
are defects.

## Git and change safety

- Do not stage, commit, push, merge, rebase, delete branches, change refs, or
  change GitHub settings unless the user grants that exact authority.
- Existing dirty and untracked work is user-owned unless provenance is recorded.
- Before destructive or recursive file operations, resolve exact absolute
  targets and confirm they remain inside the intended workspace.
- Preserve the user's current design-document move. Do not overwrite it during
  neutral-path migration.
- Never expose or store secrets in documentation, prompts, logs, or memory.

## Context and authoring discipline

- Read the routed set, not every available document.
- Prefer focused design files over `Dojo_Legacy_PRD.md`, which duplicates them.
- Cite `path:line` for repository claims or label them `UNVERIFIED`.
- Shared product, architecture, standards, and playtest truth belongs under
  `docs/**`, not permanently in `.codex/**`, `.claude/**`, or `.chatGPT/**`.
- Agent-specific configuration may contain routing and minimal safety rules,
  but must link to shared truth rather than reproduce it materially.
- No Godot, C#, persistence, content, CI, asset, or test standard is accepted
  merely because an older design document suggests one.

## Collaboration handoff

When participating in the channel, read `.ai-collaboration/README.md`, current
`STATE.md`, the relevant factual brief, and the full channel first. Append one
complete numbered entry with accurate files changed, gate impact, and `NEXT`.

## Verification

Official Codex behavior loads root `AGENTS.md` once per run and layers nearer
directory instructions later. This repository currently uses only the root
file; add nested `AGENTS.md` files only when real directory-specific rules
exist. Fresh-session check: `.codex/verification/context-load-check.md`.

# Collaboration State

- **Updated:** 2026-08-15 18:01 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. No Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `feature/foundational-design-decisions`
- Feature: `repository-foundation`
- Stage: `orchestration`
- Status: `awaiting_plan_approval`
- Branch remains `feature/foundational-design-decisions`; the proposed new
  feature branch has not been created and Git publication remains user-owned.

## Settled collaboration direction

- Codex owns the SDLC workflow, gate transitions, integration, and final
  recorded rulings.
- Claude contributes independent design, architecture, challenges, reviews,
  and specifically assigned implementation.
- Claude owns its agent-specific configuration; Codex owns its own.
- Shared product truth should move to a neutral `docs/**` hierarchy rather than
  remain permanently under either agent's configuration directory.
- Only one agent edits any overlapping implementation surface at a time.

## Current gate

The documentation-foundation checkpoint is **PASS**, including the canonical
engineering-standard amendment and Entry 24 rulings. The user may commit the
current branch, fast-forward `main`, and create `feature/repository-foundation`.
Agents remain unauthorised to mutate Git.

Claude context bootstrap is **complete with qualified probe provenance**. A
clean post-migration run remains useful future assurance but is not
load-bearing for this checkpoint.

Root `AGENTS.md` and the Codex on-demand router are created and structurally
verified. Automatic discovery requires a genuinely fresh Codex run; that check
is recorded but does not block documentation orchestration in this authoring
session.

The foundational-design feature's neutral migration and decision system still
pass their checks. `docs/standards/ENGINEERING-PRINCIPLES.md` now records the
user-accepted KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture standard. The
broader feature remains `implementation / in_progress`; no topic is active.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

No Godot/C# project, dependency restore, substantive domain behaviour, gameplay
code, topic transition, or Git mutation is authorised yet.

## Pending actions

1. User commits the validated checkpoint on
   `feature/foundational-design-decisions`.
2. User fast-forwards `main` and creates `feature/repository-foundation`.
3. Codex verifies the new base and presents the Entry 24-revised plan for
   explicit user approval; no implementation precedes approval.
4. Fresh context probes remain useful future assurance.

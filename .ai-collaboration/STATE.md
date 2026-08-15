# Collaboration State

- **Updated:** 2026-08-15 19:05 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. No Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `feature/repository-foundation`
- Feature: `repository-foundation`
- Stage: `implementation`
- Status: `in_progress`
- `feature/repository-foundation` starts from clean commit `6607353`; local
  `main` remains at `045421f` and `origin/main` at `850ead9`. No push occurred
  and publication remains user-owned.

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

The documentation-foundation checkpoint is **PASS** and integrated locally.
The user explicitly approved the revised repository-foundation plan. Phase 1
implementation passes and the user committed its checkpoint as `d279df3`.
Phase 2 compatibility validation passes and its optional user-owned checkpoint
is offered before Phase 3; gameplay and Git publication remain unauthorised.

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

Repository configuration and the approved foundation skeleton are authorised.
Substantive domain behaviour, gameplay, topic transitions, and Git mutation by
agents remain unauthorised.

## Pending actions

1. User chooses the Phase 2 checkpoint commit or explicitly skips it.
2. After that choice, Phase 3 adds only the four approved foundation contracts.
3. Remote publication remains a separate user choice; nothing is pushed.

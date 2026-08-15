# Collaboration State

- **Updated:** 2026-08-16 00:15 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. Claude's Entry 39 review is
  integrated; no Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-010-platform-input-boundary`
- Feature: `foundational-design-decisions`
- Stage: `implementation` (one-topic design cycle)
- Status: `in_progress`
- The branch starts cleanly from `main` commit `f82a433`, the integrated
  Provisional DD-002 checkpoint. Publication remains user-owned.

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

The repository-foundation feature is **PASS**, committed as `7343f58`, and
integrated into `main`. `DD-001`, `DD-002`, and `DD-010` are Provisional pending
their specified playable or platform evidence. No foundational topic is
currently Exploring. DD-010 defines first-class desktop, mouse/keyboard,
controller, and Steam Deck experience plus a future-portability boundary, but
input implementation and agent Git publication remain unauthorised.

Claude context bootstrap is **complete with qualified probe provenance**. A
clean post-migration run remains useful future assurance but is not
load-bearing for this checkpoint.

Root `AGENTS.md` and the Codex on-demand router are created and structurally
verified. Automatic discovery requires a genuinely fresh Codex run; that check
is recorded but does not block documentation orchestration in this authoring
session.

The foundational-design feature's neutral migration and decision system still
pass their checks. `docs/standards/ENGINEERING-PRINCIPLES.md` records the
user-accepted KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture standard. The
broader feature remains `implementation / in_progress`; `DD-001`, `DD-002`, and
`DD-010` are Provisional pending evidence, and the other eleven topics remain
Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-010 documentation exploration is concluded Provisional. Substantive input
behaviour, gameplay, another topic activation, and agent Git publication remain
unauthorised until their own gates and explicit user direction.

## Pending actions

1. The user reviews and commits this bounded DD-010 documentation checkpoint,
   then integrates it into `main` through the established user-owned workflow.
2. After integration, explicitly select the next foundational topic. `DD-009`
   is the natural design candidate given the paramount visual-quality direction;
   `DD-011` separately owns later technical implementation choices.
3. Use the user's Xbox controller for daily 1280x800 usability evidence, while
   reserving Proton behaviour and Steam Deck performance, readability,
   suspend/resume, keyboard, and handheld evidence for their endorsed layers.
4. Select the physical performance target jointly with `DD-009` and `DD-011`
   before claiming the Deck gate can pass.
5. Keep exact random algorithms, seed/save behavior, progression formulas, and
   production asset scope deferred to their decision topics.
6. Do not activate another topic or implement input/gameplay until this
   checkpoint is integrated and the applicable feature gates explicitly permit
   the next action.
7. Preserve the user's paramount UI, graphics, asset, feel, and ambience quality
   direction as queued input in Open `DD-009`; do not activate or prematurely
   bound its production method during `DD-010`.

Later input architecture must be derived from these accepted player-facing
constraints and the canonical engineering standard. No Strategy, Factory,
Command, or other named pattern is selected by DD-010 alone.

# Collaboration State

- **Updated:** 2026-08-16 00:09 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. Claude's Entry 39 review is
  integrated; no Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-002-prototype-fun-hypothesis-scope`
- Feature: `foundational-design-decisions`
- Stage: `implementation` (one-topic design cycle)
- Status: `in_progress`
- The branch starts cleanly from `main` commit `9069478`, the integrated
  Provisional DD-001 checkpoint. Publication remains user-owned.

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
integrated into `main`. By explicit user approval, `DD-001` and `DD-002` are
Provisional pending their specified playable tests. No foundational topic is
Exploring. The connected prototype hypothesis and scope may guide later design
but are not Accepted. Gameplay implementation and agent Git publication remain
unauthorised.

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
broader feature remains `implementation / in_progress`; `DD-001` and `DD-002`
are Provisional pending playtest and the other twelve topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
The DD-002 documentation direction is concluded Provisional. Substantive domain
behaviour, gameplay, further topic transitions, and agent Git publication remain
unauthorised.

## Pending actions

1. Validate the `DD-002` status transition and complete its user-owned Git
   checkpoint before activating another topic.
2. After the checkpoint is integrated cleanly, ask the user whether to activate
   `DD-010` as the sole Exploring topic, following the approved order.
3. Keep exact random algorithms, seed/save behavior, progression formulas, and
   production asset scope deferred to their decision topics.
4. Do not activate another topic or implement gameplay until the user records
   that activation and the separate prototype feature's downstream gates pass.

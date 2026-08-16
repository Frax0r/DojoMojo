# Collaboration State

- **Updated:** 2026-08-17 00:00 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** None; package is ready for user publication
- **Agent-specific configuration:** Codex and Claude both route the extracted
  shared SDLC standard through machine-readable current-gate state. The user
  waived remaining clean-session probes with their absence recorded explicitly.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-012-game-development-sdlc`
- Feature: `foundational-design-decisions`
- Stage: `Integrate` (READY for user-owned documentation checkpoint)
- Status: `in_progress`
- The branch starts cleanly from published `main` commit `cb57811`, the
  integrated Provisional DD-011 checkpoint. Publication remains user-owned.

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
integrated into `main`. `DD-001`, `DD-002`, `DD-009`, `DD-010`, and `DD-011`
are Provisional pending their specified playable, visual, platform, or
executable-architecture evidence. By explicit user direction, `DD-012` is the
sole Exploring topic. Implementation and agent Git publication remain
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
broader feature remains `implementation / in_progress`; `DD-001`, `DD-002`,
`DD-009`, `DD-010`, and `DD-011` are Provisional pending evidence, `DD-012` is
Exploring, and the other eight topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-010, DD-009, and DD-011 documentation checkpoints are integrated. DD-012
game-development lifecycle exploration is authorised.
Substantive architecture implementation, art/UI implementation, gameplay,
another topic activation, and agent Git publication remain unauthorised until
their own gates and explicit user direction.

By explicit user approval, DD-011 is Provisional. Codex accepted C1 and C3-C5,
and accepted C2's capability/evidence gap while rejecting its premature
mandatory interface shape. The direction is authoritative for future plans but
remains conditional on the executable architecture slice and six failure-path
controls. This transition does not authorise implementation or Git publication.

## Pending actions

1. User reviews, commits, pushes, and merges the DD-012 documentation checkpoint.
2. Codex verifies the actual canonical state and records the Learn disposition.
3. Exercise representative Small Deliver, Bounded Explore, and Protect work
   before any DD-012 status transition; revisit context probes if real routing
   fails or agent configuration changes.
4. Preserve user-owned Git publication and DD-013 ownership of detailed branch,
   commit, CI, release, and asset-versioning policy.
5. Do not implement gameplay or the executable architecture slice until its own
   requirement, assessment, plan, and explicit approval gates are complete.

The validated foundation is evidence, not a frozen final architecture. DD-011
must apply the canonical engineering standard proportionately: inward
dependency and headless policy tests are mandatory; extra layers, abstractions,
patterns, formats, and tools require present justification.

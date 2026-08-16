# Collaboration State

- **Updated:** 2026-08-16 17:00 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. Claude's Entry 51 review is
  integrated with Codex rulings on C1-C5; no Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-011-technical-architecture-content-authoring`
- Feature: `foundational-design-decisions`
- Stage: `implementation` (one-topic design cycle)
- Status: `in_progress`
- The branch starts cleanly from published `main` commit `c97b95f`, the
  integrated Provisional DD-009 checkpoint. Publication remains user-owned.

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
executable-architecture evidence. No foundational topic is currently Exploring.
Implementation and agent Git publication remain unauthorised.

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
`DD-009`, `DD-010`, and `DD-011` are Provisional pending evidence, and the other
nine topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-010 and DD-009 documentation checkpoints are integrated. DD-011 exploration
is concluded Provisional pending its separately scoped executable evidence.
Substantive architecture implementation, art/UI implementation, gameplay,
another topic activation, and agent Git publication remain unauthorised until
their own gates and explicit user direction.

By explicit user approval, DD-011 is Provisional. Codex accepted C1 and C3-C5,
and accepted C2's capability/evidence gap while rejecting its premature
mandatory interface shape. The direction is authoritative for future plans but
remains conditional on the executable architecture slice and six failure-path
controls. This transition does not authorise implementation or Git publication.

## Pending actions

1. User reviews, commits, publishes, and integrates the bounded DD-011
   documentation checkpoint through the established Git workflow.
2. After clean integration, explicitly choose the next action. The approved
   sequence names DD-012 Game-development SDLC and DD-013 Repository and
   version-control workflow before releasing a separately gated prototype.
3. Do not implement gameplay, persistence, broad authoring tools, rendering, or
   the executable architecture slice until its own requirement, assessment,
   plan, and explicit approval gates are complete.

The validated foundation is evidence, not a frozen final architecture. DD-011
must apply the canonical engineering standard proportionately: inward
dependency and headless policy tests are mandatory; extra layers, abstractions,
patterns, formats, and tools require present justification.

# Collaboration State

- **Updated:** 2026-08-16 08:49 Europe/London
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex
- **Agent-specific configuration:** Claude and Codex bootstraps and canonical
  engineering-standard routes are operational. Claude's Entry 39 review is
  integrated; no Claude assignment is active.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-009-presentation-art-production`
- Feature: `foundational-design-decisions`
- Stage: `implementation` (one-topic design cycle)
- Status: `in_progress`
- The branch starts cleanly from published `main` commit `a373c3b`, the
  integrated Provisional DD-010 checkpoint. Publication remains user-owned.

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
their specified playable or platform evidence. By explicit user approval,
`DD-009` is now also Provisional pending its controlled visual feasibility
spike. No foundational topic is Exploring; art/UI implementation, production-
method selection, and agent Git publication remain unauthorised.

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
`DD-009`, and `DD-010` are Provisional pending evidence, and the other ten
topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-010 and DD-009 documentation exploration is concluded Provisional. The
DD-009 branch awaits the user-owned checkpoint commit and integration.
Substantive art/UI implementation, gameplay, another topic activation, and
agent Git publication remain unauthorised until their own gates and explicit
user direction.

## Pending actions

1. The user reviews and commits the bounded DD-009 checkpoint, then integrates
   it into `main` through the established user-owned workflow.
2. After integration, explicitly select the next foundational topic. DD-011 is
   the natural release-gate candidate; this checkpoint does not activate it.
3. Keep high quality non-negotiable while distinguishing it from unlimited
   asset volume; test a sustainable authored-plus-modular production strategy.
4. Preserve DD-010's 1280x800 readability and later physical Deck performance
   gate; select the concrete performance target jointly with DD-011.
5. Do not produce broad final assets, select a rendering pipeline, activate
   another topic, or implement gameplay until the relevant plan is approved.
6. Keep generated characters persistent and visually stable if they become
   students; DD-005 owns their story parity and DD-011 owns stable recipes,
   cross-tier composition, dynamic mutation, and large-sample validation.

Later visual architecture and tooling must be derived from the chosen evidence
target and canonical engineering standard. A shader, camera technique, asset
format, animation system, or named software pattern is not selected merely
because it appears in a reference game.

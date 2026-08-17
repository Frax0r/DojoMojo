# Collaboration State

- **Updated:** 2026-08-17
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** None; DD-013 implementation is integrated and
  only its documentation-only closure awaits user publication
- **Agent-specific configuration:** Codex and Claude both route the extracted
  shared SDLC standard through machine-readable current-gate state. The user
  waived remaining clean-session probes with their absence recorded explicitly.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `main`
- Feature: `foundational-design-decisions`
- Stage: `Learn`
- Status: `complete`
- DD-013 implementation is canonical on local and remote `main` at
  `c441cae6`. Publication and integrated-branch cleanup remain user-owned.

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
integrated into `main`. `DD-001`, `DD-002`, and `DD-009` through `DD-013`
are Provisional pending their specified playable, visual, platform,
architecture, representative-use, or deferred release evidence. No foundational
topic is Exploring. DD-013's first exact-SHA remote Validate exposed a
PowerShell 7 exit-code defect; the bounded correction passed independent user
Review, repeat strict local and remote Validate, user-owned integration, every
post-integration workflow on canonical SHA `c441cae6`, and final strict local
verification. Evaluate was NOT APPLICABLE. Integrate is **INTEGRATED** and Learn
is complete with **PROMOTE**. Agent Git publication remains unauthorised.

Claude context bootstrap is **complete with qualified probe provenance**. A
clean post-migration run remains useful future assurance but is not
load-bearing for this checkpoint.

Root `AGENTS.md` and the Codex on-demand router are created and structurally
verified. Automatic discovery requires a genuinely fresh Codex run; that check
is recorded but does not block documentation orchestration in this authoring
session.

The foundational-design feature's neutral migration and decision system still
pass their checks. `docs/standards/ENGINEERING-PRINCIPLES.md` records the
user-accepted KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture standard. The DD-013
cycle is complete; `DD-001`, `DD-002`, and `DD-009` through `DD-013` are
Provisional pending evidence, and the other seven topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-009 through DD-013 checkpoints are integrated. DD-013's Provisional
repository and version-control workflow is now canonical. Its
short-lived purpose-branch and commit/checkpoint disciplines are user-endorsed.
PRs are optional; the user owns final review and every Git publication action.
Direct-main work requires explicit bounded user permission. The Windows-first
Pulsar-derived CI, binary/LFS controls, Release-fidelity checks, dependency
scanning, and version diagnostics are now authorised for Create under the
approved Protect + Broad plan. CD, Steam, repository settings, secrets, and Git
publication remain excluded. Release and version identity keeps application,
save, content, source, CI, and Steam identifiers distinct.
Substantive architecture implementation, art/UI implementation, gameplay,
another topic activation, and agent Git publication remain unauthorised until
their own gates and explicit user direction.

By explicit user approval, DD-011 is Provisional. Codex accepted C1 and C3-C5,
and accepted C2's capability/evidence gap while rejecting its premature
mandatory interface shape. The direction is authoritative for future plans but
remains conditional on the executable architecture slice and six failure-path
controls. This transition does not authorise implementation or Git publication.

## Pending actions

1. User publishes the documentation-only DD-013 Learn closure on `main`,
   requires its docs workflow, then verifies ancestry and removes the integrated
   local and remote purpose branch.
2. Start the next coding objective as a separately assessed feature intake.
3. Exercise representative Small Deliver, Bounded Explore, and Protect work
   before DD-012 can advance to Accepted; revisit probes if real routing fails
   or agent configuration changes materially.
4. Preserve user-owned Git publication; DD-013 confirms rather than broadens
   agent authority.
5. Do not implement gameplay or the executable architecture slice until its own
   requirement, assessment, plan, and explicit approval gates are complete.

The validated foundation is evidence, not a frozen final architecture. DD-011
must apply the canonical engineering standard proportionately: inward
dependency and headless policy tests are mandatory; extra layers, abstractions,
patterns, formats, and tools require present justification.

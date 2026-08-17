# Collaboration State

- **Updated:** 2026-08-17
- **Collaboration:** Active
- **Lead:** Codex
- **Implementation write owner:** Codex for the user-approved DD-013 repository
  infrastructure scope; no gameplay, release, or asset-content creation is authorised
- **Agent-specific configuration:** Codex and Claude both route the extracted
  shared SDLC standard through machine-readable current-gate state. The user
  waived remaining clean-session probes with their absence recorded explicitly.
- **Git publication owner:** User; no agent staging, commits, pushes, merges, or
  remote mutations currently authorised.

## Current work

- Branch: `design/dd-013-repository-workflow`
- Feature: `foundational-design-decisions`
- Stage: `Integrate`
- Status: `in_progress`
- The branch starts cleanly from published `main` commit `92e5e067`, the
  integrated Provisional DD-012 checkpoint. Publication remains user-owned.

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
executable-architecture evidence. By explicit user direction, `DD-013` is the
sole Exploring topic. Its bounded repository-infrastructure candidate is
implemented and independently approved by the user at Review. Its staged
LFS-pointer and strict local Release evidence passed, but exact-SHA remote
Validate failed in the docs and NuGet workflows because successful negative
controls leaked an expected child exit code under PowerShell 7. The bounded
user-approved six-line correction passed independent user Review, repeat strict
local Validate, and every required remote job on exact SHA `cfa4fe8`. Evaluate
is NOT APPLICABLE because this infrastructure has no player-facing consequence.
Integrate is READY for the user-owned main handoff. Agent Git publication
remains unauthorised.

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
`DD-009`, `DD-010`, `DD-011`, and `DD-012` are Provisional pending evidence,
`DD-013` is Exploring, and the other seven topics remain Open.

The repository-foundation requirement is Approved. Assessment classified it
Complex at 12/18. Synthesis and plan recommend Godot 4.7.1 stable .NET x86_64,
.NET SDK/target 10 LTS with an early compatibility smoke gate, MSTest.Sdk 4.1.0,
and no architecture-test package.

Claude's Entry 24 routing changes pass. Codex accepted C2-C4 and partially
accepted C1: `SaveEnvelope<TPayload>` remains with a current boundary
justification; `IDomainEvent` is deferred until a real interaction exists.

Repository configuration and the approved foundation skeleton are authorised.
DD-009 through DD-012 documentation checkpoints are integrated. DD-013
repository and version-control workflow exploration is authorised. Its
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

1. User runs the exact fail-closed final-evidence and fast-forward-main handoff,
   including remote workflow checks before and after canonical integration.
2. Codex verifies actual `main`, remote SHA, clean state, and post-integration
   jobs before recording INTEGRATED and Learn.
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

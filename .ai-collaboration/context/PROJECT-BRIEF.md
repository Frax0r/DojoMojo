# Dojo Project — Shared Factual Brief

## Identity and stage

- **Working titles:** Dojo Legacy / Dojo Mojo; no final title decision.
- **Repository:** `C:\code\DojoMojo`
- **Current branch:** `feature/foundational-design-decisions`
- **Stage:** Pre-production design and development-process setup.
- **Implementation state:** No Godot project or gameplay code exists yet.
- **Commercial direction:** Premium standalone game; no gacha, energy timers,
  or monetised waiting.

## Current product intent

The game is a martial-arts RPG and dojo-management simulation about building
people, inventing a school style, making time-constrained choices, competing in
tournaments, responding to community events, and creating a lineage that
outlives its founder.

Current design pillars include persistent students, relationships and memories,
finite time, an evolving technique graph, institutional dojo progression,
tournament stories, philosophy expressed through action, and generational
succession.

## Firm user direction captured so far

- Codex is the development/SDLC lead and holds workflow gates and final
  integrated decision records. Claude collaborates independently under Codex
  coordination. The user remains the ultimate product owner and override.
- Desired aesthetic: the warmth, colour, detail, and readable adventure-world
  character of **Golden Sun on Game Boy Advance**, combined with the depth,
  atmosphere, lighting, and dimensional presentation associated with
  **Octopath Traveler**.
- The aesthetic target is firm. Exact rendering, camera, shader, pixel scale,
  and asset-production techniques remain undecided.
- Canonical game documentation should be agent-neutral rather than owned by
  `.chatGPT/` or `.claude/`.

## Existing documents

The user first moved the original design pack out of the repository root. The
approved neutral migration then preserved all 22 files and their SHA-256 hashes
at `docs/design/`, which is now canonical.

Start with:

1. `docs/design/README.md`
2. `docs/design/00_PRODUCT_VISION.md`
3. `docs/design/01_CORE_GAME_LOOP.md`
4. Relevant focused design documents
5. `docs/design/12_DATA_MODEL.md`
6. `docs/design/14_TECHNICAL_ARCHITECTURE.md`
7. `docs/design/15_MVP_ROADMAP.md`
8. `docs/design/18_AI_IMPLEMENTATION_GUIDE.md`

The compiled Markdown specification is
`docs/design/Dojo_Legacy_PRD.md`.

## Foundational design feature

- **Slug:** `foundational-design-decisions`
- **Requirement:** Approved
- **Complexity:** Complex, 15/18
- **Workflow stage:** Implementation
- **Workflow status:** `in_progress`
- **Next action:** Integrate the passing documentation checkpoint into `main`,
  then continue repository foundation on its own branch. The one-topic design
  cycle remains part of this still-open feature.

Artifacts:

- `docs/sdlc/features/foundational-design-decisions/requirement.md`
- `docs/sdlc/features/foundational-design-decisions/assessment.md`
- `docs/sdlc/features/foundational-design-decisions/synthesis.md`
- `docs/sdlc/features/foundational-design-decisions/plan.md`
- `docs/sdlc/features/foundational-design-decisions/workflow-state.json`
- `docs/sdlc/features/foundational-design-decisions/checkpoint-validation.md`

The feature contains fourteen one-at-a-time decision topics. Tournament bout
experience is currently proposed first because it constrains techniques, AI,
input, animation, UI, pacing, and prototype scope.

The neutral migration now preserves the 22-file design pack at `docs/design/**`.
`docs/decisions/REGISTER.md` links fourteen records, all Open with zero
Exploring, and the dependency-free structural validator passes.

## Active SDLC gate

- **Slug:** `repository-foundation`
- **Requirement:** Approved 2026-08-15
- **Complexity:** Complex, 12/18
- **Workflow stage:** Orchestration
- **Workflow status:** `awaiting_plan_approval`
- **Requirement artifact:** `docs/sdlc/features/repository-foundation/requirement.md`
- **Plan:** `docs/sdlc/features/repository-foundation/plan.md`
- **Next action:** The documentation checkpoint passes. The user commits and
  fast-forwards it into `main`, creates `feature/repository-foundation`, and
  then considers the Entry 24-revised plan for explicit approval. No repository
  code is authorised before that approval.

## Current technical direction, not yet a frozen toolchain

The cross-technology engineering standard at
`docs/standards/ENGINEERING-PRINCIPLES.md` is **Accepted**. It makes KISS,
YAGNI, SSOT, DRY, SOLID, Clean-Architecture dependency direction, justified
abstractions, and evidence-led design-pattern use canonical across technical
design, implementation, review, and validation. It does not freeze the
technology choices below.

- Godot 4.x
- C# and the .NET version supported by the selected Godot release
- 2D rendering with an elevated/pseudo-isometric or dimensional pixel-art feel
- PC/Steam and Steam Deck/controller first
- Pure/testable simulation separated from Godot presentation
- Injected/seeded randomness and stable persisted IDs
- Data-driven authored content

Exact engine, .NET, test framework, content format, CI, save versioning, asset
pipeline, and Git LFS decisions remain open and must be verified before setup.
The approved foundation-first ordering permits a separate repository feature to
establish only decision-neutral structure and seams before gameplay behaviour.

## Root uncertainties

1. What the player sees, decides, and controls during a tournament bout.
2. The smallest playable cycle that proves the game's fun hypothesis.
3. Time compression sufficient for meaningful individuals and multiple
   generations.
4. How physical exploration and founder time coexist with management.
5. A sustainable original rendering and asset pipeline for the firm aesthetic.
6. Game-specific SDLC, playtest gates, validation, and Git authority.

## Collaboration status

The shared channel was established on 2026-08-15. Claude's context bootstrap is
complete with explicitly qualified probe provenance. Root `AGENTS.md` and a
separate Codex on-demand router are established; neither agent imports the
other's instruction file. Shared standards remain targeted for neutral
`docs/**` locations.

The user approved the foundation-first plan on 2026-08-15. The feature is now in
implementation for neutral documentation and the decision system. Repository
code remains subject to the independent `repository-foundation` requirement and
plan gates; gameplay behaviour remains behind its six-topic decision gate.

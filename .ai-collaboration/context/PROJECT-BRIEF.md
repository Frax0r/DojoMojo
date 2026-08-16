# Dojo Project — Shared Factual Brief

## Identity and stage

- **Working titles:** Dojo Legacy / Dojo Mojo; no final title decision.
- **Repository:** `C:\code\DojoMojo`
- **Current branch:** `design/dd-009-presentation-art-production`
- **Stage:** Pre-production design and development-process setup.
- **Implementation state:** Repository foundation is validated, committed, and
  integrated into `main`; `DD-001`, `DD-002`, `DD-009`, and `DD-010` are
  Provisional pending their specified evidence, and no topic is Exploring.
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
- DD-009's leading hypothesis is original 2D pixel art composed in a shallow
  depth-aware 3D environment, pursuing Octopath-like dimensional atmosphere
  with Golden-Sun-like warmth and readability. Traditional 2D is the first
  same-scene feasibility control; no production method is yet selected.
- UI/UX, interaction feel, graphical quality, and ambience are paramount product
  qualities rather than end-stage polish. Each must still be expressed through
  observable design and validation criteria in its owning decision.
- Final presentation and assets should not be rushed or weakened merely to
  increase volume. The aim is an outstanding cohesive authored result; exact
  sustainable scope and pipeline remain evidence-led under Provisional DD-009.
- DD-009 now endorses coordinated world, larger tournament, and expressive
  portrait tiers linked by a modular appearance recipe. Dynamically generated
  persistent students are a candidate, with story parity queued in Open DD-005.
- Character appearance must scale to thousands of curated combinations and
  dynamic cross-tier changes. DD-009 owns visual coherence; Open DD-011 is
  queued to own stable recipe, validation, composition, and persistence design.
- Once a student or recurring townsperson becomes recognisable, body, signature
  hair, core clothing silhouette, and identifying colours are identity-locked;
  ageing, injury, rank, institution, and condition layer readable change onto
  that core.
- `docs/design/concepts/dd-009-modular-character-reference-v1.png` is the first
  user-endorsed visual north star. Its direction is "spot on"; it is a flattened
  exploratory reference, not final or animation-ready source art.
- DD-009 builds production capability incrementally: compare hand-pixel and
  rig-assisted baked-to-pixel work, retain editable sources, and promote only
  visually and technically proven components into reusable libraries.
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
- **Next action:** The user-approved DD-009 checkpoint is ready for the
  user-owned commit and integration; then explicitly select the next topic.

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
`docs/decisions/REGISTER.md` links fourteen records: `DD-001`, `DD-002`, and
`DD-009` and `DD-010` are Provisional pending evidence, and the other ten are
Open.

## Active SDLC gate

- **Slug:** `foundational-design-decisions`
- **Requirement:** Approved
- **Complexity:** Complex, 15/18
- **Workflow stage:** Implementation, one-topic design cycle
- **Workflow status:** `in_progress`
- **Active topic:** None; `DD-009` is Provisional pending its controlled visual
  feasibility spike.
- **Branch:** `design/dd-009-presentation-art-production` from `a373c3b`
- **Next action:** User-owned DD-009 checkpoint commit and integration, then an
  explicit next-topic choice; DD-011 is the natural release-gate candidate.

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

The repository foundation passed and is integrated on `main`. The user made
`DD-001` Provisional pending its playable test on 2026-08-15, made `DD-002`
Provisional pending its connected playable test on 2026-08-16, and made
`DD-010` Provisional pending desktop, usability, Proton, and physical Steam Deck
evidence on 2026-08-16. The user also made `DD-009` Provisional pending its
controlled visual feasibility spike on 2026-08-16. The published checkpoint is
still `a373c3b`; the DD-009 documentation branch now awaits the user-owned
commit and integration. Visual and gameplay implementation remain behind the
one-topic decision cycle and later implementation feature gates.

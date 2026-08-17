# Dojo Project — Shared Factual Brief

## Identity and stage

- **Working titles:** Dojo Legacy / Dojo Mojo; no final title decision.
- **Repository:** `C:\code\DojoMojo`
- **Current branch:** `main`
- **Stage:** Pre-production; development-process setup is complete and the next
  coding feature awaits Intake.
- **Implementation state:** Repository foundation is validated, committed, and
  integrated into `main`; `DD-001`, `DD-002`, and `DD-009` through
  `DD-013` are Provisional pending their specified evidence. No foundational
  topic is currently Exploring.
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
  dynamic cross-tier changes. DD-009 owns visual coherence; Provisional DD-011
  owns stable recipe, validation, composition, and persistence design.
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
- DD-011 now endorses pure Core ownership of durable policy and campaign state,
  Godot ownership of presentation and interaction, logical use-case
  orchestration without an automatic extra project, and distinct authored,
  runtime, persisted, presentation, and rebuildable derived state.
- DD-011's bounded hybrid uses typed C# schemas and validators, strict JSON as
  the reversible initial gameplay-definition and balance source, Godot
  Resources or manifests for presentation references, and stable-ID joins.
  Balance snapshots are immutable per resolution, reload only at safe
  development boundaries, and support seeded comparisons and explainable traces.
- DD-011 distinguishes typed GUIDs for runtime entities from durable namespaced
  string IDs for authored content. It separately versions save schema, content
  catalog, and application build, and requires explicit deprecation or migration
  rather than silently dropping missing gameplay definitions.
- DD-011 persists versioned Core snapshots at safe boundaries with multiple
  manual slots, rotating autosave/recovery generations, atomic replacement,
  copy-first sequential migration, and scoped random commitments that prevent
  immediate reload-to-reroll without imposing default Ironman. A one-timeline
  Ironman policy with non-selectable recovery copies remains a candidate.
- DD-011's NPC hybrid combines authored schedules, concrete agendas, small
  activity lifecycle state machines, bounded contextual utility choice, coarse
  off-screen cadence, persisted logical activity, and Godot-only performance
  state. DD-003/DD-004/DD-005 retain ownership of behavioural semantics.
- DD-011 uses explicit synchronous Core use cases for mandatory deterministic
  consequences and returns typed domain facts for genuine downstream consumers.
  Presentation notification occurs after commit; no global event bus is
  approved, and any bounded dispatcher must be justified by repeated routing.
- DD-011 retains `DojoMojo.Core`, `DojoMojo.Game`, and
  `DojoMojo.Core.Tests`. Responsibilities are logical boundaries first; another
  assembly requires concrete dependency, tooling, testing, deployment, build,
  or ownership pressure.
- DD-011 applies pragmatic Clean/Onion inward dependencies: live campaign state
  and policy are central, persistence is an outer snapshot/storage mechanism,
  and SOLID/DRY/KISS/YAGNI are evidence-led rather than ceremonial.
- DD-011 validation layers deterministic Core and seeded batch tests,
  representative content and save fixtures, Godot integration, controller/UI
  flows, human visual/playtest gates, and evidence-based performance budgets.
- DD-011 uses one single-writer live campaign session. Core commands commit
  atomically; asynchronous saves use immutable ordered snapshots; candidate
  loads replace state only after success; parallel simulations use independent
  copies and cannot mutate the campaign directly.
- DD-012 uses one common lifecycle scaled through Explore, Deliver, and Protect
  lanes. Lane follows uncertainty, reversibility, persisted-data/player impact,
  coupling, external dependencies, and release proximity rather than code/art/
  content discipline; evidence remains discipline-appropriate.
- DD-012 independently scales work as Small, Bounded, or Broad according to
  investigation, coordination, planning, and evidence needs. A small Protect
  change retains Protect controls; a complex disposable experiment remains
  Explore rather than becoming production by technical complexity alone.
- DD-012 adapts Pulsar's role separation under a shared lifecycle of Intake,
  Refine, Assess/Route, Plan, Create, Review, Validate, Evaluate, Integrate, and
  Learn. Validate proves objective correctness; Evaluate addresses player
  experience; Learn records promote/iterate/narrow/discard/revisit disposition.
- Codex remains the main-loop gatekeeper, Claude remains an independent
  collaborator, and the user owns product override and Git publication. New
  Dojo skills or agents require the corresponding manual workflow to succeed at
  least twice before being encoded.
- DD-012 treats Intake and Refine as distinct responsibilities through one
  lightweight front door. Codex owns canonical identity and duplicate routing;
  refinement records testable outcome, scope, invariants, concerns, and open
  questions without selecting implementation.
- User refinement approval is mandatory for new product/design direction,
  significant visual direction, material scope/budget, Broad work, and Protect
  work. Codex may advance visible bounded corrections within existing direction
  and tightly time-boxed disposable Small experiments for approved objectives.
- DD-012 Assess/Route assigns Lane first and Scale independently using recorded
  risk, uncertainty, reversibility, fan-out, and player/persistence/platform
  evidence rather than a numeric average or file count. One material Protect
  trigger is sufficient; greater risk discovered later forces reassessment.
- Claude review is optional. Codex performs the default proportionate final code
  review before integration; Protect requires an actor-independent challenge and
  cannot rely only on its implementer. Non-code work uses its relevant review
  equivalent.
- DD-012 Plan is an executable evidence contract, scaled by Lane and Scale. It
  maps outcomes to work and proof, plans rollback/disposal/recovery, and gives
  player-facing experiments enough fidelity to answer their actual hypothesis.
  Broad and Protect plans remain user-approved; material deviations pause and
  return through amendment and reassessment.
- DD-012 Create executes only approved scope through explicit non-overlapping
  write ownership, inspectable increments, honest self-checks, and material-stop
  rules. It cannot self-approve or authorise Git/external publication.
- The process is collaborative and iterative: failed evidence and material
  concerns return to the owning gate until resolved, accepted as authorised
  risk, deferred, rejected, or discarded. This requires neither agent unanimity
  nor endless polishing; the user retains final product/fun judgement.
- DD-012 Review is a read-only final inspection before Validate/integration.
  Codex is default reviewer, Claude optional, and Protect independently reviewed.
  Findings use Blocker/Material/Minor/Observation, followed by simplification.
- DD-012 operational rules are extracted without a competing copy into a compact
  shared index and gate-specific files under `docs/standards/sdlc/**`. Codex
  routing now targets the current gate; Claude-owned routing and fresh probes
  remain required.
- DD-012 Validate executes objective, risk-proportionate evidence after Review.
  Outcomes are only PASS, FAIL, or BLOCKED; flakiness, skipped required checks,
  missing environments, and unrelated baseline failures remain visible. Validate
  cannot prove fun or visual quality and cannot repair its own failures.
- DD-012 grows unit, real-boundary integration, representative end-to-end, and
  seeded/scripted automated-playtest coverage from the first vertical slice.
  Applicable layers are risk-routed and may not be silently skipped; automation
  detects regressions, exploits, and suspect distributions but cannot prove fun.
- DD-012 Evaluate is the user-owned experiential gate for fun, clarity,
  usability, visual/audio coherence, emotion, and hypothesis support. Evidence is
  scoped and privacy-aware; outcomes are PASS, ITERATE, FAIL, BLOCKED, or
  justified NOT APPLICABLE, and no outcome grants publication authority.
- DD-012 Integrate separates a complete evidence-backed READY package from
  user-authorised INTEGRATED canonical state. Explore integrates learning rather
  than production, Protect adds recovery/compatibility/independent evidence, and
  integrated-state checks are rerun proportionately. DD-013 owns exact Git, CI,
  LFS, release, and asset-version mechanics.
- DD-012 Learn compares intended and actual evidence, distinguishes fact from
  inference, and requires PROMOTE, ITERATE, NARROW, DISCARD, or REVISIT. Durable
  consequences route to their owning decision, standard, test, or separate
  intake; learning cannot promote an experiment or expand scope by itself.
- DD-013 uses stable `main` plus short-lived purpose branches. It rejects a
  permanent `develop` branch and unauthorised routine direct-to-main work;
  explicit bounded user permission may authorise a direct-main change. Integrated
  branches are deleted after ancestry and publication are verified. Commits are
  coherent reversible checkpoints using typed imperative messages, exact staged
  scope, relevant validation, and a clean final branch. PRs are optional; the
  user performs final repository review and all Git publication. CI mirrors one
  local verifier through parallel responsibility jobs and one aggregate gate,
  beginning on Windows; cheap docs and scheduled dependency checks are separate.
  CD remains explicitly user-triggered and cannot publish to Steam implicitly.
  Git LFS owns authored/runtime binary assets while mergeable text remains in
  Git; editable masters and approved runtime exports are separately versioned,
  generated imports/builds are excluded, and history is not rewritten merely to
  convert the existing reference PNG. Application SemVer remains distinct from
  save schema, content catalog, Git SHA, CI build, and Steam IDs; tagged releases
  come from validated `main`, and CD/Steam publication is explicitly
  user-triggered. Exact-SHA CI evidence, post-integration checks, no normal
  history rewriting, and user-exclusive default Git authority complete the
  candidate policy.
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
- **Workflow stage:** Learn
- **Workflow status:** `complete`
- **Next action:** Start the next coding objective as a separately assessed
  feature at Intake.

Artifacts:

- `docs/sdlc/features/foundational-design-decisions/requirement.md`
- `docs/sdlc/features/foundational-design-decisions/assessment.md`
- `docs/sdlc/features/foundational-design-decisions/synthesis.md`
- `docs/sdlc/features/foundational-design-decisions/plan.md`
- `docs/sdlc/features/foundational-design-decisions/workflow-state.json`
- `docs/sdlc/features/foundational-design-decisions/checkpoint-validation.md`

The feature contains fourteen one-at-a-time decision topics. DD-013's cycle is
complete; every Provisional topic retains its individual evidence gate.

The neutral migration now preserves the 22-file design pack at `docs/design/**`.
`docs/decisions/REGISTER.md` links fourteen records: `DD-001`, `DD-002`,
`DD-009` through `DD-013` are Provisional pending evidence, and the other
seven are Open.

## Completed SDLC cycle and next intake

- **Slug:** `foundational-design-decisions`
- **Requirement:** Approved
- **Complexity:** Complex, 15/18
- **Workflow stage:** Learn, completed one-topic design cycle
- **Workflow status:** `complete`; no feature is active
- **Active topic:** None
- **Branch:** `main`; the integrated DD-013 purpose branch has been removed
- **Next action:** Route the next coding objective through a new feature Intake.

## Validated foundation and Provisional technical direction

The cross-technology engineering standard at
`docs/standards/ENGINEERING-PRINCIPLES.md` is **Accepted**. It makes KISS,
YAGNI, SSOT, DRY, SOLID, Clean-Architecture dependency direction, justified
abstractions, and evidence-led design-pattern use canonical across technical
design, implementation, review, and validation. The repository foundation has
additionally validated the narrow baseline below; Provisional DD-011 now owns
the wider gameplay and content architecture pending executable evidence.

- Godot 4.7.1 .NET presentation project
- C# projects targeting `net10.0`
- Pure Core plus headless MSTest 4.1 tests
- 2D or depth-aware dimensional pixel-art presentation remains evidence-led
- PC/Steam and Steam Deck/controller first
- Pure/testable simulation separated from Godot presentation
- Injected/seeded randomness and stable persisted IDs
- Data-driven authored content

The validated baseline does not choose the final gameplay project layering,
content format, serialization or storage, save migrations, event model,
composition/caching approach, rendering pipeline, or art-production pipeline.
DD-011 must derive gameplay architecture from the prototype and presentation
requirements rather than treating design sketches as frozen. DD-013 separately
owns the implemented Provisional GitHub CI and Git LFS policy.

## Root uncertainties

1. What the player sees, decides, and controls during a tournament bout.
2. The smallest playable cycle that proves the game's fun hypothesis.
3. Time compression sufficient for meaningful individuals and multiple
   generations.
4. How physical exploration and founder time coexist with management.
5. A sustainable original rendering and asset pipeline for the firm aesthetic.
6. A minimal scalable gameplay, content-authoring, and persistence architecture.
7. Representative real-work evidence for the Provisional SDLC and repository
   workflow before either can become Accepted.

## Collaboration status

The shared channel was established on 2026-08-15. Claude's context bootstrap is
complete with explicitly qualified probe provenance. Root `AGENTS.md` and a
separate Codex on-demand router are established; neither agent imports the
other's instruction file. Shared standards live in neutral `docs/**` locations.

The repository foundation passed and is integrated on `main`. The user made
`DD-001` Provisional pending its playable test on 2026-08-15, made `DD-002`
Provisional pending its connected playable test on 2026-08-16, and made
`DD-010` Provisional pending desktop, usability, Proton, and physical Steam Deck
evidence on 2026-08-16. The user also made `DD-009` Provisional pending its
controlled visual feasibility spike on 2026-08-16. Published `main` now contains
that checkpoint at `c97b95f`; the user then explicitly activated DD-011 on a
bounded branch from that commit and approved it Provisional pending executable
architecture evidence on 2026-08-16. The DD-011 checkpoint is published on
`main` at `cb57811`; the user then explicitly activated DD-012 from that clean
base. DD-012 was integrated at `92e5e067` and promoted to Provisional with
representative-use evidence pending. The user then activated DD-013 on a clean
short-lived branch from that checkpoint. DD-013 passed its full Protect cycle,
was integrated on `main` at `c441cae6`, and is Provisional with representative
use and deferred platform/release evidence pending. Visual, architecture, and
gameplay implementation remain behind their later feature gates.

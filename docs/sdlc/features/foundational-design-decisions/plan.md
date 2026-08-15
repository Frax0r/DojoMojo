# Plan — Foundational Design Decisions

## Metadata

- **Feature slug:** `foundational-design-decisions`
- **Classification:** Complex
- **Status:** Approved - foundation-first revision
- **Approved:** 2026-08-15 by the user's direction to update Claude and move
  forward with the proposed repository foundation
- **Implementation type:** Documentation, decision governance, and repository
  organisation; no game code
- **Write owner:** Codex unless a bounded channel assignment says otherwise

## Goal

Create an agent-neutral, durable decision system; preserve the user's design
move; discuss one topic at a time; and reach an explicit release gate for a
small Godot gameplay prototype without resolving unrelated topics prematurely.

## In scope

- Neutral design, decision, and SDLC document paths.
- Stable `DD-001` through `DD-014` identifiers.
- A concise status register and complete per-topic record template.
- One-topic activation, discussion, conclusion, validation, and follow-up flow.
- The six-topic minimum decision gate for a separate gameplay prototype.
- A separately gated repository-foundation feature before gameplay decisions,
  limited to decision-neutral Godot/.NET structure and development seams.
- Link, status, schema, and routing validation.

## Out of scope

- Creating `project.godot`, C# projects, scenes, gameplay, or production assets.
- Selecting final versions, libraries, content formats, shaders, or CI before
  their topics are discussed.
- Completing all fourteen topic discussions automatically.
- Staging, committing, pushing, opening a PR, or changing GitHub settings.
- Treating a passing automated check as evidence that the game is fun.

## Phase 1 — Neutralise shared documentation

1. Verify the absolute source `.chatGPT/project/design/` exists and
   `docs/design/` does not contain conflicting files.
2. Move the user's design-pack contents once to `docs/design/`; preserve every
   file and verify counts/hashes before and after.
3. Repair the known `design/...` relative links and stale compiled-document
   reference at the destination.
4. Create:

   ```text
   docs/decisions/README.md
   docs/decisions/REGISTER.md
   docs/decisions/records/
   docs/sdlc/features/foundational-design-decisions/
   docs/standards/
   docs/playtests/
   ```

   Empty future areas receive a short README explaining that no standard or
   playtest result exists yet; they must not imply decisions.
5. Move the active requirement, assessment, synthesis, plan, and workflow state
   into the neutral SDLC feature folder. Update artifact paths atomically.
6. Update `PROJECT-BRIEF.md`, `AGENTS.md`, the Codex router, and Claude's interim
   design index/routed globs through a bounded Claude assignment where ownership
   requires it.
7. Validate that no live repository reference still treats the old
   `.chatGPT/project/design/**` path as canonical.

**Gate:** file counts, content hashes, links, routes, and workflow paths pass.
No topic status changes in this phase.

## Phase 2 — Build the decision system

1. Write `docs/decisions/README.md` with authority, statuses, lifecycle, and the
   zero-or-one `Exploring` invariant.
2. Seed `REGISTER.md` with `DD-001` through `DD-014`, all `Open`, affected
   domains, evidence state, and record links.
3. Create one record for every topic using these required fields:

   - ID, title, status, and status date
   - question and context
   - desired outcome
   - alternatives and combinations
   - evidence and assumptions
   - decision and rationale
   - consequences and trade-offs
   - validation/playtest needed
   - revisit trigger
   - affected documents and downstream features

4. Initial records carry the approved questions and known context only. They
   must not fabricate alternatives, conclusions, or evidence.
5. Add a lightweight repository validator for IDs, allowed status values,
   required headings, record links, and no more than one `Exploring` topic. The
   implementation language is chosen only from already available tooling; do
   not add a production dependency for documentation validation.

**Gate:** all fourteen records are readable, linked, structurally valid, and
Open; none is accidentally active.

## Phase 3 — Open the repository-foundation feature

1. Create a separate SDLC feature named `repository-foundation`.
2. Bound it to the Godot/.NET skeleton, pure core and headless test projects,
   build/format/ignore rules, architecture checks, typed IDs, deterministic
   time/random interfaces, a versioned save envelope, and event contracts.
3. Explicitly exclude substantive domain entities and behaviour, final save
   schema, content pipeline decisions, gameplay, scenes, and production assets.
4. Require its own requirement approval, assessment, plan, and plan approval
   before repository code is written.

**Gate:** the new feature is independently approved; this plan does not itself
authorise its code or technology/version choices.

## Phase 4 — Run the one-topic cycle

1. Ask the user to activate `DD-001`.
2. Codex changes only `DD-001` to `Exploring` in the register and record.
3. Brainstorm the bout experience using the approved protocol and focused
   tournament, technique, training, balancing, and data documents.
4. Claude may provide an independent proposal or adversarial review when Codex
   assigns a bounded artifact; Claude does not set status.
5. Codex presents alternatives and discriminating prototypes to the user.
6. Record the user's outcome and affected downstream work.
7. Validate the register/record pair before activating the next topic.

Repeat for `DD-002`, then use the explicitly recorded prototype-enabling order:
`DD-010`, `DD-011`, `DD-012`, `DD-013`. Other topics remain Open unless the user
explicitly changes the order.

**Per-topic gate:** the user states the conclusion or chooses to remain Open;
Codex records it; structural validation passes; only then may another topic
become Exploring.

## Phase 5 — Release a separate prototype feature

When all six prototype-enabling decisions are Provisional or Accepted:

1. Summarise the falsifiable fun hypothesis, intentionally omitted systems,
   disposable assumptions, controller boundary, minimal architecture, automated
   checks, playtest method, and repository workflow.
2. Create a new SDLC feature for the smallest playable Godot prototype.
3. Require its own requirement, assessment, plan, and explicit approval.
4. Keep visual-pipeline feasibility (`DD-009`) as a separate spike unless the
   gameplay prototype genuinely requires it.

No game code is created by this plan itself.

## Phase 6 — Feature validation and handoff

Validate:

- stable unique IDs and valid status values;
- zero or one Exploring topic;
- complete required fields for every discussed record;
- explicit user provenance for Accepted decisions;
- valid internal links and neutral canonical paths;
- no contradictory status claims in design, context, or workflow documents;
- prototype-dependent decisions include a discriminating test and revisit
  trigger;
- Git working tree contents are fully explained and nothing is staged by an
  agent; and
- no Godot or gameplay implementation entered this feature.

Write `validation.md`. PASS completes this feature; FAIL returns to the relevant
phase without bypass.

## Reversibility

- Document moves are performed only after source/target verification and
  before a user-owned commit, so the user can review the entire relocation.
- Decision records preserve rejected and superseded alternatives instead of
  deleting history.
- Provisional decisions include revisit triggers and may be changed without
  pretending earlier evidence never existed.
- The future gameplay prototype is separately scoped and may be discarded
  without invalidating the decision register.

## Approval gate

Approval authorises Phase 1 and Phase 2 implementation and creation of the
separately gated repository-foundation feature before the user-led `DD-001`
cycle. It does **not** pre-approve dependency or engine versions, substantive
domain behaviour, a final save schema, any topic status transition, game code,
Git mutation, or a later gameplay-prototype plan.

# Validate Gate

Canonical operational contract extracted from DD-012. Load this file only when Validate is the current gate.

## Contract

Validate executes objective checks against the reviewed candidate. It proves
what can be measured—build/load/behaviour, boundaries, compatibility, positive/
negative/edge/failure cases, and reproducibility—but does not decide beauty,
satisfaction, or fun.

Codex owns and records the gate; Codex or an assigned validator runs it, with
Claude optional. Creator self-checks are inputs, not final validation. A formal
validator does not repair while validating: fixes return through Create and
affected Review/Validate work. Protect's critical compatibility, rollback, and
failure evidence must be reproducible or independently witnessed/reviewed by
someone other than its implementer.

Entry requires Review PASS, an unchanged reviewed candidate, exact changed
artifacts and affected responsibilities, identified checks/success criteria,
available tool/runtime versions, fixtures, seeds and environments, protected
unrelated changes, and declared external-authority limitations. Any post-review
edit invalidates affected review and evidence.

Applicable dimensions are considered explicitly:

- **Build/structure:** build, compilation, static/format checks, architecture
  boundaries, scene/Resource/asset import-load, and required tracked sources.
- **Domain/gameplay:** unit/policy tests, seeded scenarios, invariants, bounded
  randomness properties, representative batch simulation, and outcome traces.
- **Integration/Godot:** Core boundary, headless scene/resource behaviour,
  input/controller paths, signal/use-case integration, lifecycle, pause, reload,
  and state replacement.
- **Content/assets:** schemas, required fields, stable IDs/references, missing/
  deprecated handling, import/export consistency, source presence, and invalid
  fixtures proving rejection.
- **Persistence:** round trip, schema/catalog versions, migration success and
  failure, missing/corrupt content, atomic recovery, persisted randomness, and
  non-replacement of live state after failed loads.
- **UI/accessibility:** automatable focus reachability, action coverage, labels,
  states, navigation contracts, and reliable layout bounds; human readability
  remains Evaluate.
- **Performance/dependencies/distribution:** representative repeated comparison
  when risk/budget requires it, dependency/licence checks, packaging/export,
  platform automation, and isolation from secrets or test/mock artifacts.

#### Layered automated-test and playtest portfolio

The project grows a layered portfolio from the first vertical slice rather than
retrofitting testability after systems become coupled:

- **Unit tests** exercise pure Core rules, policies, invariants, bounded
  randomness, and failure cases quickly and deterministically.
- **Integration tests** exercise real boundaries such as Core-to-Godot use cases,
  persistence and migrations, content/schema loading, scenes/resources, input,
  lifecycle, and state replacement.
- **End-to-end tests** cover a small, stable set of representative complete flows
  from launch/load through gameplay, controller navigation, and save/reload where
  the available runtime permits it. Prefer semantic actions and observable state
  over brittle pixel-coordinate scripting.
- **Automated playtests and simulations** use seeded scripted actors, policies or
  heuristics, replayable traces, property/fuzz cases, and representative batches
  of bouts or campaign decisions. They seek crashes, invariant violations,
  exploits, degenerate strategies, unreachable content, and suspicious outcome
  distributions. Scripted Godot smoke journeys supplement pure simulations when
  feasible.
- **Visual regression evidence** may identify unintended rendering or layout
  changes, but it cannot establish beauty, readability in motion, atmosphere, or
  fun.

Not every feature requires every layer. Assess/Route and Plan select applicable
layers from the changed responsibilities, failure modes, and player risk, and
Validate records that selection. "Where feasible" is not a silent exemption: an
applicable automation layer that cannot run is BLOCKED unless its scope is
explicitly changed through the earlier gate with a reason and credible alternate
evidence. Automated playtests support Validate and post-integration smoke proof;
they never replace the user-owned Evaluate verdict.

One favourable seed or timing sample is not evidence for a probabilistic or
performance claim.

Selection is risk-proportionate: Small runs focused checks plus the smallest
broader integration guard; Bounded runs complete affected suites/boundaries;
Broad runs full relevant discipline/project and cross-system checks; Protect
adds positive, negative, failure, rollback/recovery, compatibility,
repeatability, and applicable complete suites. Risk rather than file count
governs breadth, and no arbitrary coverage percentage replaces evidence tied to
criteria, invariants, and failure modes.

The validation record states candidate/changed artifacts, date, environment and
versions, exact command/procedure, fixture/seed/scenario/configuration, real exit
status and counts, expected/observed behaviour, load-bearing negative controls,
skips and reasons, warnings/limitations/environment constraints, retained
evidence links, and final outcome. Claims cannot exceed executed evidence.

A new test or guard claiming a material boundary is demonstrated failing
against a safe synthetic violation where practical; a control that has only
ever been green may be vacuous.

Failure semantics are strict:

- any required failing check produces **FAIL**;
- unavailable required tooling, platform, authority, environment, or credible
  conclusion produces **BLOCKED**, never PASS;
- required skips remain unresolved;
- rerunning until green does not erase flakiness or earlier failures—attempts
  and condition changes remain recorded;
- pre-existing failures need baseline/control provenance and are neither
  silently blamed on the feature nor ignored; and
- focused checks may pass while an unavailable/broken required repository gate
  leaves the overall outcome BLOCKED. Fixing unrelated baseline failures needs
  separately authorised scope.

The user may change or waive a requirement only through its earlier gate; a
failed objective check is not renamed PASS.

Outcomes are **PASS** (all required checks succeed with reproducible, honestly
scoped evidence), **FAIL** (candidate violates a requirement/invariant/boundary/
behaviour and returns to the owning earlier gate), or **BLOCKED** (required
evidence, environment, authority, or safe execution is unavailable). No
ambiguous mostly-passed outcome advances.

Validation does not mutate production/external state without exact authority,
use real secrets unnecessarily, destroy user data, leave generated artifacts in
the candidate, start shared services or alter machine-global state without
coordination, or publish/stage/commit/push/merge. Temporary data is isolated and
cleaned safely.

Validate exits to Evaluate only when Review remains valid, every required check
has a result, required negative/failure controls pass, no FAIL/BLOCKED remains,
evidence is reproducible/inspectable, temporary state is accounted for,
limitations are explicit, and the handoff identifies remaining human/player
judgement.

Work with no meaningful player-facing consequence still records a justified
Evaluate-not-applicable outcome rather than silently dropping the lifecycle
question.


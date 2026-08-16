# Review Gate

Canonical operational contract extracted from DD-012. Load this file only when Review is the current gate.

## Contract

Review is deliberate inspection of the completed candidate after Create and
before Validate or integration. It checks approved scope, decisions, standards,
architecture, maintainability, simplicity, hidden risk, and readiness for later
evidence; it does not prove tests pass or that the game is fun.

Codex performs the default final review. Claude may provide an optional first or
second review. Protect requires a reviewer independent of its implementer.
Earlier informal reviews may reduce rework, but every completed code feature has
a formal final review before integration/merge. Non-code work uses the relevant
discipline equivalent.

Formal review is read-only and inspects the actual diff, scenes, assets,
content, configuration, tests, and evidence rather than only a creator summary.
Corrections return to Create under an explicit write owner and are re-reviewed.

Entry requires the approved plan/route, complete or honestly incomplete
candidate, exact changed-artifact inventory, creator self-checks, disclosed
deviations/limitations, relevant decisions/standards, known unrelated working
changes, and required source assets/supporting records. Mixed or uninspectable
scope returns to Create or split.

Applicable review dimensions include plan/scope compliance; engineering
correctness, failure handling, dependency direction, justified abstraction,
determinism, tests, performance, dependencies/licences/privacy/security;
gameplay edge cases, exploits, tuning and explainability; UI/controller/focus/
accessibility/feedback; visual cohesion, readability, palette/motif/silhouette,
animation and source/export integrity; and content/persistence identity,
references, compatibility, missing/deprecated behaviour, data safety, and tone.

Explore review additionally checks that the experiment tests its actual
hypothesis, comparisons are credible, evidence is uncontaminated, results are
reproducible enough for Learn, and production polish is not demanded unless the
hypothesis depends on it.

Findings are evidence-backed and consequence-bearing:

- **Blocker:** unsafe, incorrect, incompatible, outside approved scope, or
  incapable of credible validation/evaluation; cannot pass Review.
- **Material:** significant maintainability, quality, player, visual, content,
  or production concern; fix or obtain authorised risk acceptance.
- **Minor:** bounded improvement; fix when proportionate or record without
  automatically blocking.
- **Observation:** future consideration/question, not a defect or licence for
  scope growth.

A finding is fixed/re-reviewed, rejected with evidence, accepted as risk by the
authorised owner, deferred to a linked intake with reason, or returned to the
owning earlier gate. A Blocker cannot be silently downgraded or accepted by
Codex merely to advance; it is fixed or made obsolete through explicitly
reapproved requirements/plan.

After correctness, Review performs a distinct simplification pass: remove dead
or duplicated work, needless wrappers/layers/flags/abstractions, and temporary
experiment scaffolding from production candidates while preserving meaningful
boundaries, explicit domain language, testability, compatibility, readability,
and authored quality. Simplification edits return briefly through Create, rerun
affected checks, and are re-reviewed.

Depth is proportionate: Small uses focused inspection; Bounded covers affected
responsibilities/integration edges; Broad coordinates relevant discipline
reviews; Protect mandates actor-independent adversarial inspection of
invariants, failure paths, rollback, compatibility, and negative controls.
Several reviewers produce one Codex-integrated gate outcome, not competing
approval authorities.

Review records **PASS** (ready for Validate), **RETURN** (corrections at Create
or another earlier gate), or **BLOCKED** (authority, evidence, or safe resolution
unavailable). PASS requires applicable surfaces inspected, no Blocker, Material
findings resolved or validly accepted, simplification complete, changed areas
rechecked, deviations/residual risks visible, explicit Validate/Evaluate
handoffs, and no unrelated work.

Product or visual risk acceptance remains with the user. Codex may pass
technical Review within established direction but cannot convert a material
product disagreement into technical PASS.


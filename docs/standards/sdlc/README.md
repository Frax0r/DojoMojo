# Game-Development SDLC

- **Status:** Provisional operational standard; representative real-work evidence pending
- **Authority:** `docs/decisions/records/DD-012.md`
- **Scope:** Game design, code, art, content, tools, tests, experiments, and release preparation

Use the smallest current-gate file required by workflow state. This index owns
the shared lifecycle, routing axes, authority model, and cross-gate invariants;
gate files own their detailed entry, evidence, outcome, and exit contracts.

| Gate | Canonical contract |
| --- | --- |
| Intake and Refine | [intake-refine.md](gates/intake-refine.md) |
| Assess/Route | [assess-route.md](gates/assess-route.md) |
| Plan | [plan.md](gates/plan.md) |
| Create | [create.md](gates/create.md) |
| Review | [review.md](gates/review.md) |
| Validate | [validate.md](gates/validate.md) |
| Evaluate | [evaluate.md](gates/evaluate.md) |
| Integrate | [integrate.md](gates/integrate.md) |
| Learn | [learn.md](gates/learn.md) |

Always determine current feature state and Lane/Scale before loading a gate
contract. Technical correctness and player-experience judgement remain separate.
The user retains product override and Git publication. DD-013 will own detailed
Git, CI, LFS, release, and asset-version mechanics.

The active feature's `workflow-state.json` records at least its locked identity,
`lane`, `scale`, `current_gate`, `gate_status`, and `next_action`.
Candidate identity is added when Create produces one. Narrative state may
explain these values but cannot substitute for the machine-readable current gate
used by agent routing.

Legacy `stage` and `status` fields may remain temporarily for compatibility
as coarse feature-level metadata; they are not gate-routing fields.
`current_gate` and `gate_status` are the sole routing authority, identified
by `routing_authority: "current_gate"`. New automation must consume those
fields rather than infer a gate from legacy values or prose.

## Shared lifecycle with three proportional lanes

The project uses one common lifecycle vocabulary and quality principle set,
scaled through three lanes rather than separate code, art, design, content, and
tooling bureaucracies:

1. **Explore:** time-bounded concepts, research, technical or visual spikes,
   and deliberately disposable prototypes. Entry requires a clear question or
   hypothesis, scope boundary, time or effort box, and intended evidence. The
   output is learning and an explicit disposition; exploratory material does
   not become production merely because it appears successful.
2. **Deliver:** ordinary production features, code, art, content, balance,
   tools, refactors, and defects. Work has clear intent and acceptance evidence,
   a proportionate plan, implementation or authoring, relevant review, and
   validation appropriate to the discipline and player impact.
3. **Protect:** changes that are expensive to reverse or can materially damage
   saves, architecture, dependencies, releases, platform behaviour, persistent
   content identity, or broad player experience. These require explicit failure
   and rollback thinking, independent challenge, negative controls where a
   boundary is claimed, and stronger evidence before publication or release.

The lane describes process risk, not professional discipline or perceived
importance. Code may be Explore; a palette change may be Deliver; an asset-ID
migration may be Protect. Art uses visual and production review, gameplay uses
playtests and simulation evidence, content uses schema/reference validation,
and code uses automated and architectural checks, but each follows the same
underlying lifecycle and gate semantics.

Classification considers uncertainty, reversibility, persisted-data impact,
player impact, scope and coupling, external/platform dependencies, and release
proximity. Work may escalate when evidence reveals greater risk. A mixed change
uses the strongest applicable lane or is split at a real responsibility
boundary; it is not downgraded to avoid a gate. Urgency may compress elapsed
time but does not erase correctness, recovery, or publication authority.

Explore is not automatically a stage every production change must pass. A
well-understood change may enter Deliver directly; a high-risk known change may
enter Protect directly. Conversely, a promising spike must re-enter Deliver or
Protect with production standards before reusable output becomes canonical.

## Responsibility model and two-axis routing

Pulsar's proven separation of refinement, investigation, planning, creation,
review, simplification, validation, and user-owned publication is the starting
operating model. Dojo does not copy Pulsar's web-specific scoring, accumulated
worktree machinery, agent inventory, or Claude-owned canonical standards.
Shared requirements, decisions, plans, standards, validation, and playtest
evidence remain neutral project truth under `docs/**`.

Routing uses two independent axes:

| Axis | Values | Question answered |
| --- | --- | --- |
| **Lane** | Explore, Deliver, Protect | What is the work's purpose, risk, and reversibility? |
| **Scale** | Small, Bounded, Broad | How much investigation, coordination, planning, and recorded evidence is proportionate? |

**Small** work is local, understood, and low-fan-out. **Bounded** work spans a
limited set of known responsibilities or contains a focused uncertainty.
**Broad** work crosses several systems or disciplines, has substantial fan-out,
or needs synthesis before a safe plan can be formed. Scale does not weaken lane
requirements: a one-file save-compatibility change may be Protect + Small,
while a complicated disposable rendering experiment may be Explore + Bounded.

The shared lifecycle vocabulary is:

`Intake -> Refine -> Assess/Route -> Plan -> Create -> Review -> Validate -> Evaluate -> Integrate -> Learn`

Not every lane needs a separate document or heavyweight ceremony at every
step, but none may silently omit the question owned by a step. In particular:

- **Validate** establishes technical, structural, content, asset, or other
  objective correctness with discipline-appropriate evidence.
- **Evaluate** establishes whether player-facing work is readable, usable,
  visually coherent, emotionally effective, and fun enough for its hypothesis.
- **Learn** records a disposition such as promote, iterate, narrow, discard, or
  revisit, preventing exploratory output from becoming production by accident.

Pulsar's roles transfer as responsibilities rather than a requirement to create
one permanent agent file per role: product ownership supports Intake/Refine;
read-only exploration supports Assess/Route; planning and architecture support
Plan; bounded implementers or authors support Create; independent critics and
reviewers support Review; validators support Validate; and playtest, visual,
balance, controller/accessibility, or other relevant reviewers support
Evaluate. Codex remains the main-loop SDLC lead and records gate outcomes,
Claude remains an independent collaborator, and the user retains product
override and Git-publication authority.

Dojo-specific skills and agents are added only after the corresponding manual
workflow has run successfully at least twice and demonstrated a repeated need.
Until then, responsibilities are assigned explicitly for each work item. This
keeps agent configuration evidence-led and avoids importing controls that do
not yet protect a real workflow.

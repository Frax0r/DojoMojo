# Assess/Route Gate

Canonical operational contract extracted from DD-012. Load this file only when Assess/Route is the current gate.

## Contract

Assess/Route decides how approved refined work proceeds; it does not select the
implementation. Codex owns and records the assessment. Claude or another
specialist may provide optional read-only investigation or challenge, but no
routine Claude checkpoint is required.

Entry requires the stable identity, intended behaviour or learning hypothesis,
observable success/failure, scope and exclusions, invariants, provenance, open
questions, and any required refinement approval. Read-only investigation is
permitted; implementation is not.

The assessment first assigns **Lane**:

- **Explore** when learning is the primary output and the work has an explicit
  evidence question, time/effort box, disposal boundary, and no assumed
  production promotion.
- **Deliver** for production features, defects, content, art, balance, tools,
  tests, and refactors whose risks and rollback are understood and contained.
- **Protect** when failure can materially affect save compatibility or campaign
  state, stable content/entity identity, architecture or dependency direction,
  engine/SDK/toolchain/platform compatibility, release/store/packaging
  behaviour, destructive asset/content transformation, core controls or
  accessibility, broad player behaviour, large-scale content correctness, or
  any change with uncertain or disproportionately expensive rollback.

One material Protect trigger is sufficient; risks are not averaged down through
a numeric score. Expected production reuse also prevents work being routed as
Explore merely because it is experimental.

The assessment independently assigns **Scale**:

- **Small:** one clear responsibility, a known pattern, local effects, focused
  evidence, and little unresolved uncertainty.
- **Bounded:** several connected responsibilities or disciplines with limited,
  understood fan-out and focused uncertainties addressable through targeted
  investigation.
- **Broad:** several interacting systems/disciplines, substantial fan-out or
  coordination, multiple material assumptions, or a need for synthesis before
  a credible plan.

File count is supporting evidence, never the deciding factor, and work cannot
be made Small by distributing one behavioural responsibility across files.

The assessment record states the Lane and Scale, supporting evidence, triggered
criteria, affected responsibilities and canonical sources, material unknowns,
the strongest argument against the classification, required artifacts and
specialist input, required review/validation/evaluation evidence, approval
owner, exact next stage, and reassessment triggers.

Normal routing is:

| Classification | Route |
| --- | --- |
| Explore + Small | Concise experiment plan with time box and intended evidence |
| Explore + Bounded/Broad | Investigation or experiment plan; Broad normally adds synthesis |
| Deliver + Small | Concise plan, creation, review, and proportionate validation |
| Deliver + Bounded | Durable plan with targeted investigation and review |
| Deliver + Broad | Synthesis, full plan, user approval, and coordinated creation/review |
| Protect + any scale | Explicit plan, actor-independent challenge, failure/rollback evidence, applicable negative controls, and user approval |
| Protect + Broad | Full synthesis and architecture/compatibility review before approval |

Every lifecycle question is answered even when one concise record carries
several answers. Codex may classify and route Small or Bounded Explore/Deliver
work within established direction. The user approves every Broad route, every
Protect route, and any route involving new product direction or material
budget. Genuine uncertainty between classifications uses the stronger route
until evidence resolves it.

Assessment returns to Refine for unclear outcomes/scope, to the user or decision
process for product or canonical conflict, to a separately bounded Explore item
when executable/visual evidence is needed, to Refine-and-split for independently
owned outcomes, or to Defer/Reject when value, timing, authority, or evidence is
insufficient.

Later discovery of greater persistence impact, fan-out, irreversibility, player
impact, or uncertainty pauses work for reassessment. Escalation is immediate.
Downgrading requires new evidence and recorded rationale; urgency and sunk work
do not justify bypassing the stronger route.

#### Review timing and reviewer independence

Claude review is optional throughout. Codex performs the default proportionate
final code review after feature creation and before integration/merge; Claude
may be requested as a second reviewer before or after implementation when its
perspective is useful. Normal Deliver work has no mandatory pre-implementation
Claude gate.

Protect still requires independent challenge, but the responsibility is
actor-neutral and may be satisfied by Claude, the user, an authorised separate
reviewer/agent, or another suitably independent specialist. The implementer
cannot be the only reviewer of Protect work. Art, content, balance, UI, and
other non-code work use their discipline-appropriate review equivalents.
Findings must be resolved, explicitly accepted as risk by the authorised owner,
or returned to an earlier gate before integration.


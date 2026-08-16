# Intake and Refine Gate

Canonical operational contract extracted from DD-012. Load this file only when Intake and Refine is the current gate.

## Contract

Intake and Refine are distinct responsibilities presented through one
lightweight front door. Their purpose is to prevent work beginning from an
unrecorded assumption without forcing every small correction to produce a large
requirements document.

**Intake** captures why the work exists before proposing how to solve it:

- Work may originate from the user, Codex, Claude, another assigned specialist,
  a test or build failure, playtest evidence, or an operational observation.
- Codex owns the canonical intake record, duplicate/overlap check, and one
  stable work identity or slug.
- The minimum input is the trigger or observed opportunity, intended player or
  project outcome, why it matters now, known scope boundary, available evidence
  or provenance, and explicitly stated unknowns.
- Intake may suggest a lane and scale but cannot settle them; final routing
  belongs to Assess/Route.
- Intake authorises neither a preferred solution nor implementation. Duplicate,
  overlapping, and decision-owned work is merged or routed instead of creating
  competing records.

Intake exits to Refine when the purpose, provenance, scope boundary, and stable
identity are clear enough to discuss success. Otherwise it returns for missing
context, merges with existing work, or routes to the owning decision.

**Refine** makes the work assessable and testable without prematurely choosing
its implementation. It establishes:

- desired behaviour or, for exploration, the learning hypothesis;
- observable success and failure;
- explicit in-scope and out-of-scope boundaries;
- invariants that must remain true;
- known player-experience, visual, technical, content, compatibility, and
  accessibility concerns; and
- open questions that Assess/Route must resolve or use in classification.

Refine may conclude Ready for Assess/Route, return for clarification, merge with
existing work, split work whose outcomes have genuinely separate ownership,
defer or reject it, or route it into the decision process when it changes
unsettled product direction.

Artifact weight follows current evidence rather than ceremony:

- **Small:** intake and refined acceptance may share one concise work record.
- **Bounded:** a durable requirement is normally expected.
- **Broad:** a structured requirement with explicit scope and competing
  concerns is required.
- **Protect:** durable requirements, invariants, compatibility concerns, and
  failure/rollback expectations are mandatory regardless of scale.

Approval authority is proportionate but explicit:

- User approval is mandatory for new or changed product behaviour or design
  direction, significant visual direction, material scope or budget, all Broad
  work, and all Protect work.
- Codex may advance clearly bounded defects, refactors, maintenance, tooling,
  and implementation corrections only when they faithfully execute existing
  direction and introduce no new product choice.
- Codex may authorise a Small experiment only when it is disposable, tightly
  time-boxed, and serves an already approved objective.
- Claude and other specialist agents provide evidence and challenge but do not
  approve the gate.
- Every Codex-approved item remains visible in its canonical record and eventual
  Git handoff; delegated authority must not become invisible scope growth.

If refinement exposes ambiguous product intent, a canonical conflict, or
greater risk, it returns to the user or owning decision before implementation.


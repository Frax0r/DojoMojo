# Engineering and Technical Design Principles

## Authority and scope

- **Status:** Accepted
- **Accepted:** 2026-08-15 by explicit user direction
- **Applies to:** technical design, implementation plans, documentation and
  configuration, production code, tests, refactoring, review, and validation
- **Does not decide:** gameplay mechanics, the final Godot/.NET architecture,
  content format, persistence technology, CI provider, or other Open `DD-NNN`
  topics

This is the canonical cross-technology engineering standard for the project.
Agent-specific rules route here; they must not maintain competing copies.
Technology-specific standards may extend it later but may not silently weaken
its MUST rules.

The standard adapts the useful cross-cutting principles from Pulsar while
discarding its web, backend, Flutter, vendor, security, and deployment details.

## Rule tiers

- **MUST** — violation is a defect and blocks approval.
- **SHOULD** — the default; deviation requires a written, evidence-based reason.
- **PREFER** — a tie-breaker when more than one sound approach remains.

When principles pull in different directions, protect correctness and clear
dependency boundaries first, then prefer the simpler design. SOLID and DRY do
not justify speculative generalisation.

## Core principles

### KISS and YAGNI

- **MUST** implement the simplest design that satisfies the approved
  requirement and validation needs.
- **MUST NOT** add flexibility, configuration, layers, extension points, or
  frameworks solely for imagined future requirements.
- **SHOULD** prefer explicit, readable code over clever or highly generic code.
- **SHOULD** keep changes small enough that their behaviour and rollback are
  easy to reason about.

### SSOT and DRY

- **MUST** give each rule, invariant, schema, configuration value, and decision
  one canonical source; other locations link to or consume it.
- **MUST** consolidate duplicated behaviour when the copies represent the same
  knowledge and can drift.
- **MUST NOT** merge code merely because it looks similar when its behaviour,
  ownership, or reasons to change are different.
- **SHOULD** wait for a demonstrated repeated pattern before extracting a
  shared abstraction. Two occurrences invite review; three are strong evidence,
  but a real architectural boundary or test seam can justify earlier action.

### SOLID

- **SRP — MUST:** a unit has one cohesive responsibility and one primary reason
  to change. Split mixed engine, domain, persistence, input, and presentation
  concerns at their real boundaries.
- **OCP — SHOULD:** provide extension points only where accepted requirements or
  demonstrated variation need them. A switch can be clearer than a premature
  strategy hierarchy.
- **LSP — MUST:** implementations and subtypes preserve the behavioural,
  nullability, error, and lifetime contracts of the abstraction they satisfy.
- **ISP — MUST:** clients depend only on focused capabilities they use. Avoid
  broad manager, service, utility, or repository interfaces.
- **DIP — MUST:** high-level domain policy does not depend on Godot, storage,
  operating-system, clock, random, or vendor details. Dependencies point toward
  stable policy, and replaceable edge details are supplied at composition
  boundaries.

DIP does not mean one interface per class. Introduce an abstraction only when
it protects a dependency boundary, permits a required substitute in tests, or
supports proven current variation.

### Clean Architecture

Clean Architecture means dependency direction and separation of policy from
details, not a mandatory number of projects or layers.

- **MUST** keep simulation/domain policy independent of Godot nodes, scenes,
  resources, input APIs, rendering, filesystem, serialization libraries, and
  platform services.
- **MUST** keep framework and infrastructure details at the edges and compose
  them into the core.
- **MUST** test core behaviour headlessly wherever the engine is not part of
  the behaviour being tested.
- **SHOULD** add a layer only when it owns a distinct responsibility or
  dependency boundary; pass-through layers and ceremony are defects.
- **PREFER** composition over inheritance.

Concrete project topology and dependency graphs belong in the active feature's
approved artifacts. This standard owns the inward-dependency rule, not a copy
of any feature-specific graph.

### Design patterns and abstractions

- **MUST** choose a pattern because it resolves a named force or recurring
  problem, not because the pattern is familiar.
- **MUST** document the purpose and ownership boundary of a non-obvious pattern
  or abstraction in the plan, code, or decision record closest to it.
- **MUST NOT** introduce generic frameworks, deep inheritance, global service
  locators, god objects, or catch-all utility modules.
- **SHOULD** state the simpler alternative considered when introducing a
  material abstraction and why it was insufficient.
- **SHOULD** remove an abstraction when its justification no longer exists.

Patterns are vocabulary, not targets. Strategy, factory, observer, state,
command, repository, event bus, ECS, and similar patterns remain
context-dependent until a concrete requirement justifies each use.

## Application to design and development

### Product and game-design documents

- Use KISS to express the smallest testable player promise.
- Use SSOT/DRY by linking canonical decisions and focused design documents
  rather than copying conclusions.
- Preserve alternatives and uncertainty; a tidy document is not permission to
  turn an Open topic into an accepted mechanic.
- SOLID and software design patterns do not govern creative content directly.
  They apply when a game-design choice creates a software responsibility,
  boundary, or dependency.

### Requirements and plans

Every implementation plan **MUST**:

1. identify affected responsibilities and dependency direction;
2. name every new material abstraction or pattern and its present justification;
3. prefer existing canonical rules and seams over duplicate definitions;
4. include tests at the lowest practical boundary;
5. include a simplification/reuse review; and
6. define validation that proves both behaviour and important architectural
   controls are actually reached.

### Implementation and review

- Implement the approved behaviour before generalising it.
- Keep domain policy deterministic and side-effect-free where practical;
  inject unavoidable time, randomness, persistence, and platform effects at
  boundaries.
- Review explicitly for KISS, YAGNI, SSOT, DRY, all applicable SOLID
  principles, dependency direction, pattern fit, and testability.
- A review may conclude that duplication is intentional or that no abstraction
  is justified; record the reason.
- After review or simplification changes anything, rerun the affected full
  validation gate. A reviewer report is not execution evidence.

## Definition of done

A code-bearing feature cannot pass validation unless:

- its approved behaviour and architecture gates pass;
- no unjustified abstraction, dependency inversion, or duplicated source of
  truth remains;
- the review records the KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture pass;
- any deviation from a SHOULD rule is explicit and evidence-backed; and
- validation was rerun after the final code-changing simplification.

A documentation- or configuration-only feature or checkpoint cannot pass
validation unless:

- its approved scope and acceptance criteria pass;
- canonical ownership, authority, and status are explicit;
- links and context routes resolve without duplicating shared truth;
- unresolved evidence and deferred verification are labelled honestly; and
- structural validation is rerun after the final change.

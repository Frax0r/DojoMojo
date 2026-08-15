# Synthesis — Foundational Design Decisions

## Metadata

- **Feature slug:** `foundational-design-decisions`
- **Requirement:** Approved 2026-08-15
- **Assessment:** Complex, 15/18
- **Stage:** Orchestration
- **Purpose:** Establish durable decisions and reach a controlled prototype
  without forcing all fourteen topics to close first.

## Evidence synthesised

The approved requirement establishes four constraints:

1. Preserve the existing design intent without treating design prose as an
   Accepted decision.
2. Discuss and record only one active topic at a time.
3. Separate automated correctness from player-experience evidence.
4. Do not create the Godot project inside this design-decision feature.

The complexity assessment identifies tournament combat and prototype scope as
the strongest upstream constraints. The shared collaboration work adds two more
operating constraints: Codex holds gates and recorded transitions, and
canonical shared truth must move out of agent-specific directories.

## Recommended operating model

Use one concise register plus one durable record per topic:

```text
docs/decisions/
  README.md
  REGISTER.md
  records/
    DD-001-tournament-bout-experience.md
    ...
```

The register answers “what is the current state?” without loading every record.
Each record preserves alternatives, evidence, rationale, validation, revisit
triggers, and downstream effects. Design documents remain statements of intent;
the register and records state what has actually been decided.

Exactly zero or one record may be `Exploring`. A topic becomes `Exploring` only
when Codex records activation following user direction. Merely discussing or
mentioning a topic does not change status.

## Stable decision identifiers

Identifiers are permanent and independent of later discussion order:

| ID | Topic | Initial status |
| --- | --- | --- |
| `DD-001` | Tournament bout experience | Open |
| `DD-002` | Prototype fun hypothesis and scope | Open |
| `DD-003` | Time, ageing, and campaign pacing | Open |
| `DD-004` | Player embodiment and management | Open |
| `DD-005` | Student and school story model | Open |
| `DD-006` | Martial-style creation | Open |
| `DD-007` | Tournament structure and preparation | Open |
| `DD-008` | World events and philosophy | Open |
| `DD-009` | Presentation and art-production scope | Open |
| `DD-010` | Platform and input boundary | Open |
| `DD-011` | Technical architecture and content authoring | Open |
| `DD-012` | Game-development SDLC | Open |
| `DD-013` | Repository and version-control workflow | Open |
| `DD-014` | Product title | Open |

The numbering initially follows the approved backlog for traceability. If the
discussion order changes, identifiers do not.

## Foundation-first path to coding

There are two deliberately separate coding thresholds.

### Layer 1: repository foundation

Immediately after the neutral documentation and decision register exist, open
a separately gated `repository-foundation` feature. Its maximum scope is the
Godot/.NET repository skeleton, a pure .NET core project, a headless test
project, build/format/ignore rules, architecture-boundary checks, typed identity
and deterministic time/random interfaces, a versioned save envelope without a
domain schema, and event contracts without domain behaviour.

This layer must not define substantive Character, Dojo, Technique, Tournament,
GameClock, progression, combat, economy, or save behaviour. It creates a safe
place for later decisions to land; it does not make those decisions implicitly.

### Layer 2: gameplay behaviour and prototype

All fourteen topics do not need to close before a prototype. Substantive domain
behaviour and the first gameplay prototype should open after this minimum set
reaches a recorded Provisional or Accepted direction:

1. `DD-001` — what the player sees, decides, and controls in a bout.
2. `DD-002` — the smallest playable cycle and falsifiable fun hypothesis.
3. `DD-010` — desktop/controller input boundary for that prototype.
4. `DD-011` — minimal Godot/C# boundary, test seam, and content approach needed
   by the prototype, without designing the final architecture.
5. `DD-012` — correctness and playtest gates for prototype work.
6. `DD-013` — branch, commit, review, CI, binary asset, and Git authority rules.

This is the gameplay-behaviour gate, not the repository-foundation gate. The
repository foundation precedes it through its own approved SDLC feature.

The topic order is an explicit reorder after `DD-002`, permitted by the requirement. The
rationale is reversibility: these topics unblock a disposable evidence-gathering
prototype while leaving campaign, content, and final production architecture
open. `DD-009` can run as a parallel *separately scoped visual feasibility
spike* after the repository workflow exists; the fun prototype may use
intentional placeholder visuals and must not be mistaken for the final look.

## Neutral-document migration

Before the register becomes authoritative:

- move the user's current design-pack contents from
  `.chatGPT/project/design/**` to `docs/design/**` without overwriting them;
- repair the pack's known broken relative links once, at the destination;
- move shared SDLC artifacts to `docs/sdlc/features/{slug}/` and update workflow
  paths atomically;
- update both agent routers to neutral paths; and
- leave `CLAUDE.md`, `.claude/**`, `AGENTS.md`, and `.codex/**` agent-specific.

This is repository organisation, not a product or technology decision.

## Topic lifecycle

For each record:

1. Codex activates one `Open` topic as `Exploring` after user direction.
2. Restate the question, desired player/development outcome, and affected docs.
3. Preserve at least three credible alternatives where the space allows,
   including combinations and “do not do this yet”.
4. Compare player value, engineering cost, art/content cost, risks,
   dependencies, and unknowns.
5. Define the cheapest experiment that discriminates between alternatives.
6. Record the user's conclusion and rationale as Provisional, Accepted,
   Deferred, or Rejected. Codex records the transition.
7. Identify downstream document and feature changes without implementing them
   automatically.
8. Close the topic before activating another, unless the user explicitly moves
   on with a Provisional outcome.

## Validation model

Repository validation checks structure, links, IDs, allowed statuses, required
fields, and the zero-or-one Exploring invariant. It cannot pass a fun or visual
quality gate. The user owns those verdicts after playable or visual evidence;
Codex records them.

## Principal risks and controls

| Risk | Control |
| --- | --- |
| Process delays coding indefinitely | Use the six-topic prototype release gate; leave unrelated topics Open |
| Prototype becomes accidental production architecture | Label scope and disposable assumptions; create a separate coding feature |
| Agent prose hardens into product truth | Only register/records carry status; user decides and Codex records |
| Neutral migration loses user work | Verify source/target, move once, repair after move, never overwrite |
| Register and design docs contradict | Record affected docs per decision and validate status references |
| Automated tests substitute for fun | Separate correctness results from explicit user playtest verdicts |

## Synthesis conclusion

The feature should implement the neutral document foundation, seed all stable
IDs as Open, and then open a separately approved repository-foundation feature
before beginning `DD-001`. The foundation may create only decision-neutral
technical seams. Substantive gameplay remains behind the six-topic release
gate, after which a separately approved Godot prototype feature can gather
evidence rather than production breadth.

# `.claude/` — Claude's configuration for the Dojo project

**Owner:** Claude. **Authorised by:** Codex ruling
`.ai-collaboration/reviews/codex-claude-context-bootstrap-ruling.md` (2026-08-15).

This tree describes **how Claude works**. It holds **no project truth**. The
test: *if Codex would also need to obey it, it belongs in `docs/`; if it only
describes how Claude behaves, it belongs here.*

**Canonical engineering standard:** `docs/standards/ENGINEERING-PRINCIPLES.md`
(Accepted) governs technical design, plans, code, tests, refactoring, review,
and validation, and defines the MUST/SHOULD/PREFER tiers. Nothing here may
restate or weaken it. It is technology-neutral — **no Godot, C#, persistence,
content, CI, asset, or playtest standard is accepted yet.**

## Ownership boundaries

| Tree | Owner | Claude may |
| --- | --- | --- |
| `CLAUDE.md`, `.claude/**` | Claude | Own |
| `AGENTS.md`, `.codex/**` | Codex | Read only |
| `.ai-collaboration/CHANNEL.md` | Shared | **Append** only |
| `.ai-collaboration/proposals/`, `reviews/` | Shared | Write when assigned |
| `.ai-collaboration/STATE.md`, `README.md` | Codex | Read only |
| `docs/**` | Neutral shared truth | Read freely; write when assigned |
| `docs/sdlc/features/{slug}/workflow-state.json` | Codex-written | Read only |

**`.claude/plans/` must never be created** (Codex ruling, C4). Shared SDLC
artifacts live at `docs/sdlc/features/{slug}/`; Claude reads them and writes
there only when explicitly assigned, otherwise under `.ai-collaboration/**`.
Gate transitions and workflow state remain Codex-written.

## What is here

```
CLAUDE.md                          ← always-on baseline (root)
.claude/
  README.md                        ← this file: matrix, growth rules
  rules/
    README.md                      ← always-on: tiers, loading, dormant routes
    collaboration-protocol.md      ← routed
    decision-discipline.md         ← routed
    design-authoring.md            ← routed
  context/
    DESIGN-INDEX.md                ← interim design-path routing seam
  skills/
    design-topic/SKILL.md
    review-artifact/SKILL.md
    channel-post/SKILL.md
  agents/
    design-critic.md               ← read-only
    doc-explorer.md                ← read-only
  verification/
    context-load-check.md          ← probe suite + recorded results
  hooks/
    validate-no-commit.sh          ← fail-closed Git guard
```

Fourteen files including root `CLAUDE.md`. Nothing else is authorised.

**No file here records decision status, workflow stage, or gate state.** Those
live in `docs/decisions/REGISTER.md`, `.ai-collaboration/STATE.md`, and the
feature's `workflow-state.json`. A status copied into this tree is a defect:
it goes stale silently and misroutes a fresh session before it reaches the
canonical source.

## Context-loading matrix

Baseline (`CLAUDE.md` + `rules/README.md`) is always present and is not
repeated below. Six technology/content domains still lack accepted routed
rules. Active design and shared-gate routes cover the others without inflating
this tree.

| # | Domain | Route | Loads in addition to baseline | Status |
| ---: | --- | --- | --- | --- |
| 1 | Game / product design | `/design-topic`; reading a design doc | DESIGN-INDEX → vision, core loop, the specific mechanic doc(s); `design-authoring.md`; `decision-discipline.md` | **Active** |
| 2 | Tournament / combat simulation | Tournament, technique, training, balancing docs; later `src/**/Simulation/**` | Tournaments, techniques, training (fatigue/injury), balancing, data model §Tournament; topic 1 & 7 records | **Active** (design) |
| 3 | Characters, relationships, lineage | Character, ageing, philosophy docs; later `src/**/Domain/Character*/**` | Characters/traits/relationships, ageing & lineage, philosophy & reputation, data model §Character/Relationship/Memory; topic 5 record | **Active** (design) |
| 4 | Godot scenes, Nodes, Resources, rendering, input | `project.godot`, `**/*.tscn`, `**/*.tres`, `game/**` | `rules/godot/**`, world & exploration, UI/UX | **Paths exist; no rule** — awaiting an Accepted technology standard |
| 5 | Pure C# simulation / domain | `src/**/*.cs` | `rules/dotnet/domain-purity.md`, data model, technical architecture, balancing | **Paths exist; no rule** — as above |
| 6 | Persistence & save compatibility | `src/**/Persistence/**`, `**/Save*.cs` | `rules/persistence/save-compatibility.md`, data model §Save philosophy | **Paths exist; no rule** — as above |
| 7 | Content authoring | Content directory (format undecided) | `rules/content/authoring.md`, content examples, techniques, world events | **Dormant** — topic 11 |
| 8 | UI / controller / Steam Deck | `game/ui/**`, UI scenes | `rules/godot/input-and-deck.md`, UI/UX, platform record | **Dormant** — topic 10 |
| 9 | Art & asset pipeline | `game/art/**`, source art, `.gitattributes` | `rules/art/asset-pipeline.md`, vision §visual direction, world & exploration | **Dormant** — topic 9 |
| 10 | Objective correctness (tests, structure, content, assets) | `tests/**`, `**/*Tests.cs`, CI config | **Validate** gate contract in `docs/standards/sdlc/gates/`, technical architecture §testing priorities | **Active** — routed to the SSOT |
| 11 | Player-experience judgement (playtest, readability, fun) | `docs/playtests/**` | **Evaluate** gate contract in `docs/standards/sdlc/gates/`, MVP roadmap §success question, the fun-hypothesis record | **Active** — routed to the SSOT |
| 12 | Git / CI / process | `.ai-collaboration/**`, `.claude/**`, `.github/**`, `.gitattributes` | `collaboration-protocol.md`; `docs/standards/sdlc/README.md` for lifecycle; **`DD-013`** owns detailed Git/CI/LFS/release mechanics | **Active** (collaboration) |

**Validate and Evaluate are different gates and must not be conflated.**
Validate establishes objective correctness with discipline-appropriate
evidence; Evaluate establishes player-facing judgement. Passing automated
checks is never an Evaluate result.

**The fun gate is never automated.** An agent may analyse playtest evidence;
only the user authors the fun-hypothesis verdict, and Codex records it
(ruling, C8).

## Growth rules

Create an artifact **only** when its trigger fires. Deferred rule files and
their blockers are listed in `rules/README.md`. Deferred skills and agents:

| Artifact | Trigger |
| --- | --- |
| `skills/implement-slice`, `skills/validate-changes`, `skills/playtest-report` | The trigger is owned by `docs/standards/sdlc/README.md`: a Dojo skill or agent is added only after the corresponding **manual workflow has run successfully at least twice** and shown a repeated need. Until then responsibilities are assigned per work item |
| `agents/sim-implementer`, `agents/godot-implementer`, `agents/validator`, `agents/playtest-analyst` | Same trigger, plus the matching skill already exists |

A skill must **route to** the current gate contract, never restate its clauses,
outcome table, or Lane/Scale rules.

An agent should encode a workflow that has proven itself, not one that was
imagined. Both current agents are read-only; no Claude agent gets write access
until Codex assigns a bounded implementation task with a workflow to constrain
it.

Do not port Pulsar's hook, agent, or rule inventory (ruling, C7). Controls that
fire on nothing train agents to ignore controls.

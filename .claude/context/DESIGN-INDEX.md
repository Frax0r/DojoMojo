# Design Index — Claude task routing

> **Post-migration thin pointer (2026-08-15).** Shared truth now lives under
> `docs/**` (Codex Entry 16). The **canonical document index is
> [`docs/design/README.md`](../../docs/design/README.md)** — this file no longer
> lists the design pack, because duplicating it here would drift.
>
> What remains below is **Claude-specific task routing**: which document *set* a
> given kind of task needs. That is behaviour, not project truth, so it belongs
> in `.claude/`.

## Canonical sources

| What | Where |
| --- | --- |
| Design document index | `docs/design/README.md` |
| Design pack | `docs/design/` |
| Decision register (`DD-001`–`DD-014`) | `docs/decisions/REGISTER.md` |
| Individual decision records | `docs/decisions/records/DD-NNN.md` |
| Shared engineering standards | `docs/standards/` |
| Game-development SDLC (lifecycle, routing, authority) | `docs/standards/sdlc/README.md` |
| Gate contracts — load **only the current one** | `docs/standards/sdlc/gates/{gate}.md` |
| Playtest evidence | `docs/playtests/` |
| SDLC feature artifacts | `docs/sdlc/features/{slug}/` |
| Workflow state — **Codex-written, read only** | `docs/sdlc/features/{slug}/workflow-state.json` |
| Codex rulings | `.ai-collaboration/reviews/` |
| Claude proposals | `.ai-collaboration/proposals/` |

`docs/design/DECISIONS.md` is a compatibility pointer to the register, not a
second source of status. Do not record status there.

## Task → document set

Read the routed set, not the pack. The pack is ~2450 lines across 22 files;
`Dojo_Legacy_PRD.md` is a compiled superset of the focused documents, so prefer
the focused files and do not load both.

| Task | Read |
| --- | --- |
| Tournament bout / combat experience | `07`, `05`, `06`, `17`, `12` §Tournament · `DD-001`, `DD-007` |
| Fatigue or injury carrying between bouts | `06`, `07`, `17`, `12` |
| Character model, relationships, memories | `03`, `12` §Character/Relationship/Memory · `DD-005` |
| Ageing, succession, lineage | `10`, `03`, `02` §Ageing pace · `DD-003` |
| Technique discovery or style evolution | `05`, `06`, `16` · `DD-006` |
| A new facility or dojo upgrade | `04`, `16` |
| Event design or consequences | `08`, `09`, `03` §Memories · `DD-008` |
| Screen, HUD, or controller navigation | `13`, `11` · `DD-010` |
| Scope: what belongs in the prototype | `15`, `01` · `DD-002` |
| Architecture, persistence, testing seams | `14`, `12` · `DD-011` |
| Presentation, rendering, art pipeline | `11`, `00` §Visual direction · `DD-009` |
| Process, lifecycle, gates, validation | `docs/standards/sdlc/README.md`, then only the current gate file · rationale in `DD-012` |
| Detailed Git, CI, LFS, release mechanics | `DD-013` owns these (not yet decided) |

Numbers are the `docs/design/NN_*.md` prefixes; `docs/design/README.md` maps
each to its full filename.

## Reading discipline

Nothing in the design pack is an Accepted decision by virtue of being written
there. Check `docs/decisions/REGISTER.md` for status. See
`.claude/rules/decision-discipline.md`.

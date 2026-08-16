# Codex Context Index — Task → Source

This is an interim on-demand router. It does not load automatically and contains
no product decisions. Use the smallest row that covers the task.

The canonical design pack is under `docs/design/**`. Use the explicit routes
below and load only the smallest focused set needed for the task.

| Task | Read first |
| --- | --- |
| Project identity and firm user direction | `.ai-collaboration/context/PROJECT-BRIEF.md` |
| Current gate, write owner, or next action | `.ai-collaboration/STATE.md`, then the active `workflow-state.json` |
| Claude/Codex proposal, challenge, ruling, or handoff | `.ai-collaboration/README.md`, then full `CHANNEL.md` |
| Foundational decision process | `docs/sdlc/features/foundational-design-decisions/{requirement,assessment,workflow-state}.md` or `.json` as applicable |
| Decision status | `docs/decisions/REGISTER.md`, then the linked record |
| Engineering design, coding, refactoring, or code review | `docs/standards/ENGINEERING-PRINCIPLES.md` |
| Any game-development work entering or changing a gate | `docs/standards/sdlc/README.md`, then only the current file under `docs/standards/sdlc/gates/**` and the active feature artifacts |
| Product pillars, fantasy, tone | `docs/design/00_PRODUCT_VISION.md` |
| Core loop or prototype promise | `01_CORE_GAME_LOOP.md`, `15_MVP_ROADMAP.md` |
| Tournament bout experience | `07_TOURNAMENTS.md`, `05_MARTIAL_ART_STYLE_TECHNIQUES.md`, `06_TRAINING_PROGRESSION.md`, `17_BALANCING_AND_SIMULATION.md`, `12_DATA_MODEL.md` |
| Time, ageing, succession | `02_TIME_CALENDAR.md`, `10_AGING_LINEAGE.md`, `03_CHARACTERS_TRAITS_RELATIONSHIPS.md` |
| Dojo facilities and resources | `04_DOJO_MANAGEMENT.md`, `16_CONTENT_EXAMPLES.md` |
| Events, philosophy, reputation | `08_WORLD_EVENTS.md`, `09_PHILOSOPHY_REPUTATION.md`, `03_CHARACTERS_TRAITS_RELATIONSHIPS.md` |
| World presentation or exploration | `11_WORLD_EXPLORATION.md`, `13_UI_UX.md` |
| Data, persistence, architecture, tests | `12_DATA_MODEL.md`, `14_TECHNICAL_ARCHITECTURE.md` |
| Art target or production scope | `00_PRODUCT_VISION.md`, `11_WORLD_EXPLORATION.md`, `13_UI_UX.md`, decision topic 9 |
| Platform and input | `13_UI_UX.md`, decision topic 10 |
| Repository, CI, Git, or LFS | Engineering principles plus decision topic 13; no technology-specific repository/CI standard exists yet |
| SDLC rationale, status, or proposed process change | Decision topic 12; the shared SDLC standard remains the operational source |
| Playtest or player-experience evaluation | Shared SDLC index, `docs/standards/sdlc/gates/evaluate.md`, then relevant feature and design documents |

For relative design filenames, prepend `docs/design/`. Do not also load
`Dojo_Legacy_PRD.md` unless the
task specifically requires the compiled superset.

## Neutral destinations

- Design: `docs/design/**`
- Decisions: `docs/decisions/**`
- Standards: `docs/standards/**`
- Playtests: `docs/playtests/**`
- SDLC: `docs/sdlc/features/{slug}/**`

These destinations express agreed document ownership, not accepted technology
or implementation choices.

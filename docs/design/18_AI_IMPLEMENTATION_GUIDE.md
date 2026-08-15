# AI Implementation Guide (Codex / Claude)

## Read order for agents
1. `README.md`
2. `design/00_PRODUCT_VISION.md`
3. Relevant mechanic spec(s)
4. `design/12_DATA_MODEL.md`
5. `design/14_TECHNICAL_ARCHITECTURE.md`
6. `design/15_MVP_ROADMAP.md`

## Rules
- Do not silently invent major mechanics that contradict the design docs.
- Prefer small vertical implementations over broad scaffolding.
- Keep simulation logic testable outside Godot nodes where practical.
- Godot Nodes should not become the sole owners of durable simulation state.
- Use stable IDs for persisted content/entities.
- Make RNG injectable/seedable in simulation services.
- Put balance values/content in data when feasible.
- Add tests for deterministic domain logic.
- Preserve save compatibility deliberately; version saved state once persistence exists.
- Document any intentional deviation from the PRD in `design/DECISIONS.md` (create when first needed).

## Suggested repository structure
```
/game
  /scenes
  /ui
  /art
  /audio
/src
  /Domain
  /Simulation
  /Application
  /GodotAdapters
/tests
  /Domain.Tests
  /Simulation.Tests
/design
/docs
```

Exact structure can be adapted to Godot C# conventions, but keep presentation and domain separation obvious.

## First implementation target
Build a headless/domain prototype before polished world art:
- GameClock
- Character + traits
- Training resolver
- Dojo
- 10 techniques
- Simple style graph
- Tournament squad + bracket
- Persistent fatigue
- Event resolver

Then bind it to one playable dojo scene.

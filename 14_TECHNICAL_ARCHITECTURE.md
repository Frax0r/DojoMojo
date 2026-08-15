# Technical Architecture

## Stack
- Godot 4.x
- C# / .NET supported by target Godot version
- 2D rendering
- Git
- Data authored in Godot Resources, JSON/YAML-like content pipeline, or strongly typed C# definitions; choose one primary content workflow during prototype and avoid duplicated truth.

## Architecture principle
Separate simulation/domain state from presentation.

Godot responsibilities:
- Scenes/maps
- Rendering/sprites/animation
- Input
- Camera
- Audio
- UI
- World interaction adapters

C# domain responsibilities:
- Characters
- Dojos
- Techniques/styles
- Calendar
- Training
- Events
- Tournament state
- Relationships
- Reputation
- Lineage
- Saveable simulation

## Simulation cadence
Do not update every off-screen entity every rendered frame. Use scheduled simulation ticks/events:
- Minute/hour for immediate local activity.
- End-of-block for training resolution.
- Daily tick for recovery, maintenance and broader AI.
- Event-driven tournament and relationship updates.

## Determinism
Where practical, simulation resolvers should accept an injected RNG interface/seed to make tests and bug reproduction possible.

## Testing priorities
Unit-test:
- training calculations
- event eligibility
- relationship changes
- philosophy integrity
- tournament bracket rules
- persistent fatigue/injury
- technique prerequisite/discovery logic
- ageing/succession
- save/load round trips

## Content over code
Events, facilities, techniques, tournament definitions and most balance numbers should be data-driven. Avoid adding a bespoke C# class for every piece of content.

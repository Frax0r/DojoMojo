# Foundational Design Decisions

## Metadata

- **Feature slug:** `foundational-design-decisions`
- **Status:** Approved
- **Created:** 2026-08-15
- **Approved:** 2026-08-15 by explicit user approval
- **Base branch:** `main`
- **Base commit:** `850ead90c8b22af72de5bfc56dbb0ea37b7b86cc`
- **Working branch:** `feature/foundational-design-decisions`

## Purpose

Create a deliberate, one-topic-at-a-time process for exploring and recording
the foundational product, gameplay, technical, and development-process
decisions for the working-title game **Dojo Legacy / Dojo Mojo**.

The existing design pack provides a strong vision, but it contains open
questions and prototype assumptions that should be discussed before they harden
into implementation constraints. This feature will preserve ideas without
mistaking them for decisions and will make accepted decisions discoverable to
both humans and coding agents.

## Existing design intent to preserve during discussion

These are the current documented baselines. They may be challenged during a
dedicated topic, but they are not silently discarded:

- The central fantasy is creating a martial school with recognisable people,
  techniques, values, rivalries, history, and succession.
- Students are persistent characters rather than disposable units.
- Time, fatigue, injury, money, relationships, and deadlines create meaningful
  opportunity costs.
- The player's martial art emerges through learned, taught, modified, and
  discovered techniques.
- Tournaments convert preparation and selection choices into consequential
  stories.
- The town tests the school's stated philosophy through contextual events.
- Characters age and leadership eventually passes to a successor.
- The current target is a premium PC/Steam game with Steam Deck/controller
  support, using Godot 4 and C#; phone UI is not currently an initial constraint.
- The desired look and feel is explicitly inspired by **Golden Sun on Game Boy
  Advance** and **Octopath Traveler**: a charming, richly detailed pixel-art
  world with readable characters, a strong sense of place, depth, atmosphere,
  lighting, and warmth. This aesthetic target is firm; the exact rendering and
  asset-production technique remains open for its dedicated decision topic.
- Simulation state should remain separate from Godot presentation state,
  deterministic where practical, testable, serialisable, and data-driven.

## Review observations to capture

The initial documentation review identified the following strengths and risks:

### Strong identity

- The combination of persistent students, an evolving school style, finite
  time, tournament pressure, and generational succession is distinctive.
- The emotional promise is stronger than a conventional stat-maximisation
  loop: the player should leave behind an institution with history.
- The design documents are mutually coherent and already share a useful domain
  vocabulary.

### Foundational uncertainty

- Tournament combat is central but does not yet define what the player actually
  does during a bout.
- The proposed pace of roughly 8–12 real hours per in-game year may conflict
  with a campaign intended to span multiple generations.
- Physical exploration and founder embodiment may conflict with time-sensitive
  management if routine movement becomes a tax.
- The documented prototype includes enough interacting systems to become a
  large first build before its fun hypothesis has been proven.
- Pseudo-isometric pixel presentation has meaningful art, animation, mapping,
  lighting, camera, shader, and content-production costs. The discussion is not
  whether to abandon the Golden Sun / Octopath Traveler look and feel, but how
  to achieve its important qualities with a sustainable production pipeline.
- The primary authored-content workflow remains deliberately undecided.
- Automated correctness cannot establish whether training, selection, combat,
  and consequence loops are enjoyable; playtest evidence needs its own gate.

### Repository and process starting point

- The repository started this feature from one design commit and has no Godot
  project or engineering baseline yet.
- During this feature's refinement, the user intentionally moved the existing
  design pack from the repository root into `.chatGPT/project/design/`. This is
  user-owned repository reorganisation and must be preserved.
- The moved `README.md` links currently target `design/...`, which does not
  match its new location relative to `.chatGPT/project/design/`; link and
  documentation-layout reconciliation remains an explicit later decision.
- The moved `README.md` mentions a compiled DOCX that is not currently tracked;
  the tracked compiled specification is `Dojo_Legacy_PRD.md`.
- The `.chatGPT/` planning area had no tracked workflow artifacts before this
  feature.
- Pulsar's approval gates, durable artifacts, review, validation, and
  user-controlled Git handoff are useful foundations, but its web/security
  specialisation should be replaced with game-specific checks.

## Decision backlog

Only one topic may be **Active** at a time. The proposed order prioritises the
questions that constrain the largest number of later decisions.

| Order | Topic | Central question | Initial status |
| ---: | --- | --- | --- |
| 1 | Tournament bout experience | What does the player actually do while a student is fighting? | Open |
| 2 | Prototype fun hypothesis and scope | What is the smallest playable cycle that can prove the game's central promise? | Open |
| 3 | Time, ageing, and campaign pacing | How can individual lives feel meaningful while a campaign spans generations? | Open |
| 4 | Player embodiment and management | How should walking, direct activity, scheduling, delegation, and time advancement coexist? | Open |
| 5 | Student and school story model | Which memories, relationships, personality changes, and institutional history must be systemic in the first versions? | Open |
| 6 | Martial-style creation | How much technique discovery and style evolution is authored, simulated, hidden, or player-directed? | Open |
| 7 | Tournament structure and preparation | Which roster, scouting, matchup, fatigue, and between-round decisions create the intended pressure? | Open |
| 8 | World events and philosophy | How are values expressed through action without becoming a simple morality meter? | Open |
| 9 | Presentation and art-production scope | How should the game translate the Golden Sun / Octopath Traveler aesthetic target into its own perspective, rendering approach, fidelity, and sustainable asset pipeline? | Open |
| 10 | Platform and input boundary | What must be first-class for desktop and Steam Deck, and what future portability is worth preserving now? | Open |
| 11 | Technical architecture and content authoring | Which Godot/C# boundaries, data formats, save strategy, and testing seams support the chosen game? | Open |
| 12 | Game-development SDLC | How should requirements, fun hypotheses, implementation, review, automated validation, and playtests be gated? | Open |
| 13 | Repository and version-control workflow | What branch, commit, PR, CI, asset, Git LFS, and Claude/Codex collaboration rules should govern development? | Open |
| 14 | Product title | Does `Dojo Legacy`, `Dojo Mojo`, or another title best express the settled tone and player experience? | Open |

The order may be changed explicitly. A later topic may collect ideas while an
earlier topic is active, but it cannot be marked accepted out of sequence
without recording why the order changed.

## Discussion and decision protocol

For each topic:

1. Restate the question and identify which existing documents it affects.
2. Record the desired player experience or development outcome.
3. Capture alternatives, including credible combinations rather than forcing a
   false binary choice.
4. Record advantages, costs, risks, dependencies, and unknowns for each serious
   alternative.
5. Identify any cheap prototype or discriminating playtest that could replace
   opinion with evidence.
6. Record the user's conclusion with one of these states:
   - **Open** — captured but not yet discussed.
   - **Exploring** — currently being discussed.
   - **Provisional** — preferred direction that still needs prototype or
     playtest evidence.
   - **Accepted** — authoritative until deliberately superseded.
   - **Deferred** — intentionally postponed with a trigger for revisiting it.
   - **Rejected** — considered and declined, with rationale.
   - **Superseded** — replaced by a later decision that links back to it.
7. Record downstream documentation, architecture, prototype, or process changes
   without implementing unrelated work automatically.
8. Close the topic before activating the next one, unless the user explicitly
   chooses to leave it provisional and move on.

## Decision record content

Every discussed topic must retain:

- stable decision ID and title;
- current state and date;
- question and context;
- desired player/development outcome;
- ideas and alternatives considered;
- evidence or assumptions;
- decision and rationale, if one exists;
- consequences and trade-offs;
- validation or playtest needed;
- revisit trigger;
- affected design documents and future implementation areas.

Brainstormed ideas must remain visible even when rejected, but must be clearly
labelled so agents cannot treat them as approved requirements.

## Scope

### In scope

- Capturing the initial review and complete foundational decision backlog.
- Discussing one backlog topic at a time with the user.
- Maintaining durable decision records and a concise status register.
- Recording provisional hypotheses and the evidence required to resolve them.
- Identifying downstream documentation and implementation work.
- Adapting the useful parts of Pulsar's SDLC to game design and Godot
  development after the relevant process topics are reached.

### Out of scope

- Creating the Godot project before the relevant product and technical
  decisions are approved.
- Implementing gameplay systems as part of brainstorming.
- Treating the current topic order, suggested prototype scope, architecture,
  title analysis, or workflow recommendations as accepted decisions.
- Rewriting all existing design documents during each discussion.
- Installing tools, changing GitHub settings, committing, pushing, or opening
  pull requests without separate authority.
- Allowing automated test success to substitute for player-experience
  validation.

## Acceptance criteria

- [ ] A durable register contains every topic in the foundational backlog and
  shows exactly one active topic or none.
- [ ] Each discussed topic has a stable record using the states and fields
  defined above.
- [ ] Ideas, provisional hypotheses, accepted decisions, and rejected options
  are unambiguous.
- [ ] Each accepted or provisional decision identifies affected documents and
  downstream work.
- [ ] Prototype-dependent decisions include a concrete validation or playtest
  method and revisit trigger.
- [ ] The presentation decision identifies the specific visual qualities to
  preserve from the Golden Sun / Octopath Traveler references and proves a
  feasible original rendering and asset-production approach.
- [ ] No design topic is silently resolved merely because it appeared in the
  initial review or an older design document.
- [ ] The final register provides a clear handoff into scoped design-document,
  repository, Godot, and SDLC implementation features.
- [ ] Repository validation confirms all records are readable, consistently
  linked, and contain no contradictory status.

## Proposed first topic

**Tournament bout experience:** When one of the player's students enters the
ring, what does the player see, decide, and control before, during, and after
the fight?

This is first because its answer constrains the technique model, attributes,
AI, animation needs, tournament pacing, UI, testing strategy, and overall genre
positioning.

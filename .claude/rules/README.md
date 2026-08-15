# Claude Rules — Index

<!-- MAINTAINER NOTE (stripped from context): This file has NO `paths:`
     frontmatter, so it loads unconditionally at launch alongside CLAUDE.md.
     Keep it short. The full routing matrix lives in .claude/README.md — do not
     duplicate it here (Codex ruling, required modification 2). -->

This file and root `CLAUDE.md` are the **only** unconditional startup context.
Everything else loads on demand.

## How loading works

Verified against Anthropic documentation (`code.claude.com/docs/en/memory`,
retrieved 2026-08-15):

- A rule file **with** `paths:` YAML frontmatter loads only when Claude **reads**
  a file matching one of its globs.
- A rule file **without** `paths:` loads at launch, unconditionally. **Only
  `README.md` (this file) may omit it.** Adding a rule without frontmatter
  silently enlarges the startup baseline.
- Nested `CLAUDE.md` files load on demand when Claude reads files in their
  directory.
- **After `/compact`, root `CLAUDE.md` is re-injected but path-scoped rules and
  nested `CLAUDE.md` are not.** They reload on the next matching read. If a rule
  seems to have vanished mid-session, re-read a file it scopes to.

Frontmatter format:

```yaml
---
paths:
  - "path/glob/**/*.md"
---
```

## Rule tiers — canonical elsewhere

**MUST / SHOULD / PREFER** are defined canonically in
`docs/standards/ENGINEERING-PRINCIPLES.md`. That standard is Accepted and
forbids competing copies, so the definitions previously duplicated here have
been removed rather than maintained in two places.

## Current rules

| Rule | Loads when reading |
| --- | --- |
| `README.md` (this file) | Always |
| `collaboration-protocol.md` | `.ai-collaboration/**`, `.claude/**/*.md`, `CLAUDE.md` |
| `decision-discipline.md` | Plan, decision, register, proposal and review artifacts |
| `design-authoring.md` | The design pack |

## Dormant routes — not yet written

These are **deliberately absent**, not missing. Each is blocked on an accepted
decision or on the directory existing. When asked about one, say no standard
exists yet and name the blocker — do not invent one.

| Future rule | Blocked on |
| --- | --- |
| `dotnet/domain-purity.md`, `dotnet/testing.md` | Topic 11 architecture Accepted; `src/**` exists |
| `godot/scenes-nodes-resources.md`, `godot/input-and-deck.md` | `project.godot` exists |
| `persistence/save-compatibility.md` | A persisted save format exists |
| `content/authoring.md` | Content workflow Accepted (topic 11) |
| `art/asset-pipeline.md` | Presentation decision Accepted (topic 9) |
| `shared/git-and-assets.md` | Repository workflow Accepted (topic 13) |
| `validation/criteria.md` | Validation gate defined (topic 12) |

A rule is written **only** when its trigger has fired. **`docs/standards/`
exists and is canonical** — standards content lives there and `.claude/rules/**`
routes to it rather than restating it. `ENGINEERING-PRINCIPLES.md` is Accepted
and applies to every technology; the rows above await *technology-specific*
standards, none of which is accepted yet.

## Authoring rules

- **MUST** give every new rule `paths:` frontmatter.
- **MUST** point globs at paths that exist. A glob matching nothing is a dead
  route that looks like governance and provides none.
- **MUST** link to shared truth rather than copying it. A `.claude/` file that
  restates a shared standard is a defect — it will drift.
- **SHOULD** keep one topic per file.

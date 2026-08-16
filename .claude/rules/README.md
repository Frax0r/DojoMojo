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

Deliberately absent, not missing. **Writing one requires BOTH — MUST:**

1. a present path, workflow, or need it would govern; **and**
2. an **Accepted** canonical decision or shared standard in `docs/**` whose
   content the rule merely *routes to*.

**Path existence alone is never a trigger** — nor is a Provisional direction or
a row in this table. Without (2) the file would be an agent-owned standard with
nothing to route to: the competing copy `ENGINEERING-PRINCIPLES.md` forbids.
When (1) holds and (2) does not, report *"the paths exist; no Accepted standard
yet"* and name the owner. **Never invent the rule.**

**(2) is currently missing for every row below.** Owners, per
`docs/decisions/REGISTER.md` (read it for live status):

| Future rule | (1) | Owner of (2) |
| --- | --- | --- |
| `dotnet/domain-purity.md`, `dotnet/testing.md` | met | `DD-011` |
| `godot/scenes-nodes-resources.md`, `godot/input-and-deck.md` | met | `DD-011`, `DD-010` |
| `persistence/save-compatibility.md` | met | `DD-011` |
| `content/authoring.md` | not met | `DD-011` |
| `art/asset-pipeline.md` | not met | `DD-009` |
| `shared/git-and-assets.md` | not met | **`DD-013`** owns Git, CI, LFS, release, and asset-version mechanics — do not pre-empt it |

**`validation/criteria.md` is withdrawn, not dormant.** Gate entry, evidence,
outcome, and exit contracts are owned canonically by
`docs/standards/sdlc/gates/**`. A Claude rule restating them would be a
competing copy. Route to the current gate file instead.

A rule is written **only** when **both** conditions above hold. **`docs/standards/`
is canonical** — standards content lives there and `.claude/rules/**` routes to
it rather than restating it. `ENGINEERING-PRINCIPLES.md` is Accepted and applies
to every technology; the rows above await *technology-specific* standards.

## Authoring rules

- **MUST** give every new rule `paths:` frontmatter.
- **MUST** point globs at paths that exist. A glob matching nothing is a dead
  route that looks like governance and provides none.
- **MUST NOT** create a technology or content rule on path existence alone —
  both dormant-route conditions apply, including an Accepted canonical source.
- **MUST** link to shared truth rather than copying it. A `.claude/` file that
  restates a shared standard is a defect — it will drift.
- **SHOULD** keep one topic per file.

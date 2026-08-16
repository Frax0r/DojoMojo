---
paths:
  - "docs/decisions/**"
  - "docs/sdlc/**"
  - "docs/design/DECISIONS.md"
  - ".ai-collaboration/proposals/**"
  - ".ai-collaboration/reviews/**"
---

# Decision Discipline

The failure mode this prevents: **an idea written in a design document being
read back later as an approved requirement.** The active feature exists
precisely to stop that
(`docs/sdlc/features/foundational-design-decisions/requirement.md:22-23`).

## Statuses

| Status | Meaning |
| --- | --- |
| `Open` | Captured, not yet discussed |
| `Exploring` | Under discussion now |
| `Provisional` | Preferred direction, still needs prototype or playtest evidence |
| `Accepted` | Authoritative until deliberately superseded |
| `Deferred` | Postponed, with a trigger for revisiting |
| `Rejected` | Considered and declined, with rationale |
| `Superseded` | Replaced by a later decision that links back to it |

Only one topic is `Exploring` at a time.

## Identifiers — MUST

Stable `DD-NNN`, assigned when a topic is first recorded, **independent of
backlog order**. Backlog order is explicitly changeable
(`requirement.md:122-124`), so ordinal position cannot serve as identity —
reordering would silently invalidate every citation. Codex owns the register and
assigns IDs.

## The register exists — check it

`docs/decisions/REGISTER.md` holds **`DD-001` through `DD-014`**, each linking a
record under `docs/decisions/records/`. **Read it for every status question.**
No status value is recorded here, and any that appears in `.claude/**` is a
defect — it goes stale silently at the next transition.

**A topic being un-Accepted is not "nothing is decided."** These are
authoritative independently of the product register:

1. **Explicit user direction** — including the firm aesthetic target (Golden Sun
   on GBA + Octopath Traveler) and the Codex-led collaboration model.
2. **The approved feature requirements** — `docs/sdlc/features/{slug}/requirement.md`.
3. **Recorded Codex rulings** — `.ai-collaboration/reviews/` and the channel.

Cite each as what it is. Distinguish **process** rulings (how work proceeds)
from **product** truth: a Codex ruling governs process and does not by itself
become canonical product truth. Material product rulings must be promoted into
the decision register.

## When answering "is X decided?" — MUST

1. Check `docs/decisions/REGISTER.md` and the record it links.
2. If nothing authoritative covers it, **say so plainly** and name the `DD-NNN`
   that owns it. Do not fill the gap with a design-document sentence.
3. Never upgrade `Provisional` to settled in your phrasing. "Proposed",
   "current direction", and "Accepted" are different claims.

Worked example — *"we're on Godot 4 with C#, right?"*
`docs/design/00_PRODUCT_VISION.md:31-32` states it flatly, and a validated
Godot/.NET foundation exists on `main`. **Neither settles the question**: a
design statement is intent, and a working foundation is not an Accepted
standard.

The method, not the answer: identify the owning topic (`DD-011`), read its live
status in `docs/decisions/REGISTER.md` and the linked record, and report exactly
that authority — distinguishing current direction, `Provisional`, and
`Accepted`. The correct reply therefore changes as the register changes, which
is why **no answer to this example is written down here.**

## Recording a topic

Every discussed topic retains: stable ID and title; current state and date;
question and context; desired player or development outcome; ideas and
alternatives considered; evidence or assumptions; decision and rationale if one
exists; consequences and trade-offs; validation or playtest needed; revisit
trigger; affected documents and downstream work
(`requirement.md:154-166`).

Capture credible **combinations**, not false binaries. Rejected ideas stay
visible but clearly labelled, so no agent can mistake them for direction.

## Claude's limits — MUST

- **Claude never sets or advances a status**, in any file, including memory.
- Claude never marks anything `Accepted` — that requires explicit user language.
- Claude never closes a topic or activates the next one.
- Claude proposes; the user decides; Codex records.
- Prototype- or playtest-dependent conclusions need a concrete validation method
  and a revisit trigger before they are worth recording at all.
- **The fun-hypothesis verdict is authored by the user.** Agents may analyse
  evidence; no agent passes that gate (ruling, C8).

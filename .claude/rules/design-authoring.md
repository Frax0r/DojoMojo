---
paths:
  - "docs/design/**"
---

# Design Document Authoring

Applies when writing or amending a design document. **Only edit one when
explicitly assigned** — the design pack is shared truth, and
`.ai-collaboration/STATE.md` records the current write owner.

## MUST

- **Preserve open questions as open.** Do not resolve one by writing a
  confident sentence. If a topic is undecided, the document says so and names
  the `DD-NNN` that owns it (`docs/decisions/REGISTER.md`).
- **Keep rejected ideas visible and labelled.** They stay in the record so the
  reasoning survives, marked clearly enough that no agent reads them as
  direction (`requirement.md:169-171`).
- **Do not invent mechanics that contradict the pack**
  (`18_AI_IMPLEMENTATION_GUIDE.md:12`). Contradictions get reported, not
  silently reconciled.
- **Mark status explicitly** where a statement could be mistaken for a decision.
  Prefer "current direction" or "proposed" over a bare assertion.
- **Update the whole affected set.** These documents cross-reference heavily —
  a change to fatigue touches training, tournaments, and the data model.

## SHOULD

- Match the existing voice: British spelling, present tense, short sections,
  bullet lists over prose, concrete worked examples (`Haru`, `Mei`, `Iron
  Mountain School`).
- Reuse the established domain vocabulary rather than coining synonyms —
  *technique*, *mastery*, *aptitude*, *memory*, *style*, *lineage*, *prestige*,
  *integrity* all have specific meanings here.
- Keep implementation detail in the data-model and architecture documents; keep
  mechanic documents about player experience.
- Give balance numbers as illustrative, not authoritative — they belong in data
  once a content workflow is decided.

## Links are repaired — keep them that way

The pack's internal links were broken before the relocation and **were repaired
once at the destination** (Codex Entry 16): `docs/design/README.md` now resolves
every Markdown target and points to the tracked `Dojo_Legacy_PRD.md` rather than
an untracked `.docx`. Treat the pack's own links as trustworthy again.

`docs/design/README.md` is the canonical document index. `docs/design/DECISIONS.md`
is a compatibility pointer to `docs/decisions/REGISTER.md` — **never record
status in the design pack.**

When adding or renaming a document, update `README.md` in the same change, and
use paths relative to `docs/design/`.

## The compiled PRD

`Dojo_Legacy_PRD.md` is a compiled superset of the focused documents (headings
verified identical, 2026-08-15). **Prefer the focused files** — loading both
duplicates content. If a change lands in a focused file, the PRD is stale until
recompiled; note that rather than editing both.

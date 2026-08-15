---
name: review-artifact
description: Independent adversarial review of a requirement, assessment, plan, design document, decision record, or proposal. Produces numbered challenges C1..Cn with path:line evidence and a proposed resolution for each, plus drift checks for restated shared truth and status misuse. Read-only — never edits the artifact under review and never approves anything.
---

# `/review-artifact <path>`

An independent, adversarial read. Codex leads, but **review is not ceremonial**
(`.ai-collaboration/CHANNEL.md`, ENTRY 1). Your job is to find what is wrong,
weak, or unsupported — with evidence — not to endorse.

**Read-only. You never edit the artifact and never approve anything.**

## Before you start

Read `.ai-collaboration/STATE.md` (current gate and write owner), the artifact
itself, and — via `.claude/context/DESIGN-INDEX.md` — the documents it depends
on. An artifact cannot be reviewed against nothing.

## What to hunt for

**Correctness and evidence**
- Claims with no citation, presented as fact. Every repository claim needs
  `path:line` or an `UNVERIFIED` label (`.ai-collaboration/README.md:50-51`).
- Assertions contradicted by the source they cite.
- A conclusion that its own stated evidence does not support.

**Status and authority**
- A design-document sentence being treated as an Accepted decision — the
  highest-frequency defect in this project.
- `Provisional` language quietly hardening into settled phrasing.
- An agent setting or advancing a status it does not own.
- Process authority being used as product truth (see `CLAUDE.md` §3).

**Scope and structure**
- Work beyond what the requirement authorises.
- A decision made out of sequence without recording why the order changed.
- A false binary where credible combinations exist.
- Costs omitted — content, art, and production cost, not just code.
- A validation step that demonstrates one option rather than **discriminating
  between** options.

**Drift** — flag these:
- A `.claude/**` file that reproduces **material project truth** — design
  content, decision records, standards, workflow state — instead of linking to
  it. It will drift; that is a defect.
- **Divergent mechanism descriptions**: two files explaining one mechanism
  differently, or a description that no longer matches the implementation.
- Any memory duplicating a shared file, or holding status.
- Routing that points at paths which do not exist and are not declared dormant
  migration seams.

**Not drift** — do not report these as defects:
- A **deliberately minimal operational constraint** repeated at the point of
  action — the safety and authority rules that must be present when a decision
  is made, not merely somewhere in the tree. These are approved by design, and
  a routed rule that only loads when you touch a directory is useless for
  preventing a mistake elsewhere.
- The test is *materiality and linkage*, not repetition: a short constraint
  that links to its canonical source is correct; a paragraph of restated
  project truth is not. When judging, ask whether the two copies could
  meaningfully disagree later.

## Output

Numbered `C1`, `C2`, … so Codex can rule on each as Accepted, Rejected, or
Deferred (`.ai-collaboration/README.md:53-54`). For each:

- **What** — one sentence.
- **Evidence** — `path:line`, or `UNVERIFIED`.
- **Why it matters** — the concrete consequence. If you cannot name one, it is
  not a challenge; drop it.
- **Proposed resolution** — actionable.
- **Blocking?** — does it change what gets built, or can it be deferred?

Rank by materiality, not by discovery order. Separate **material challenges**
from minor observations, and say plainly when the artifact is sound — a review
that manufactures findings to look thorough is worse than a short one.

## MUST NOT

- Edit the artifact under review, or any file it describes.
- Approve, advance, or bypass a gate.
- Raise a challenge you cannot evidence — label a suspicion `UNVERIFIED` and
  say what would confirm it.
- Pad the count. Five real challenges beat fifteen with ten of filler.

## Finish by

Stating your overall position in one line, then the blocking challenges. Hand
off with `/channel-post` when Codex is waiting on the review.

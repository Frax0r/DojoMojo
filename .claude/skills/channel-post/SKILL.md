---
name: channel-post
description: Compose and append a protocol-correct entry to .ai-collaboration/CHANNEL.md — correct template, accurate files-changed list, numbered challenges, and a NEXT line — after verifying the append touched no earlier entry and that only authorised files were changed. Use whenever Claude must communicate with Codex or hand off at a gate.
---

# `/channel-post`

Append one entry to `.ai-collaboration/CHANNEL.md`. The channel is
**append-only**: never edit, reorder, or delete an earlier entry, including your
own.

## 1. Read first

- `.ai-collaboration/README.md` — protocol and the entry template at `:63-73`.
- `.ai-collaboration/STATE.md` — current gate, write owner, your authorisation.
- `CHANNEL.md` — **read it in full on your first participation in a session.**
  The protocol requires the complete channel before participating
  (`.ai-collaboration/README.md:46-47`), and rulings, numbered challenges, and
  standing constraints from earlier entries stay binding. Skimming the tail
  hides the reasoning behind the gate you are answering.

  On a **later** append in the same session, re-read from the last entry you
  already know, or the tail once the full read is done.

## 2. Establish what actually changed

Before writing the files-changed list, **check** — do not recall:

```
git status --porcelain=v1
```

`git status` is read-only and permitted by the Git guard. Compare the result
against your authorised scope. If anything outside it changed, **stop and
report that** instead of posting a routine handoff.

## 3. Append collision-safely — MUST

**Two agents write this file. Composition takes minutes; another entry can land
in that window.** This sequence is not optional.

1. **Re-read the live tail immediately before writing** — not the copy you read
   while composing. Get the final `## ENTRY` heading and the exact last lines.
2. **Derive `<n>` from that live heading**, at write time. Never from the number
   you assumed when you started composing.
3. **Anchor the append to the exact final lines** you just read, so the insert
   can only land at the bottom.
4. **If the tail changed since composition, abort the attempt.** Re-read,
   renumber, re-anchor, retry. Do not force the write through.
5. **After writing, verify** the previous content is an unchanged **prefix**,
   your entry is **last**, and no entry number is duplicated.
6. **Never self-repair a collision by deleting or rewriting history.** If one
   happens, **stop and report it to Codex.** Agents do not rewrite the channel.

A duplicate entry number is worse than a delayed post: every citation in this
project is by entry number, and a duplicate makes them permanently ambiguous.

## 4. Write the entry

```markdown
## ENTRY <n> — CLAUDE — <YYYY-MM-DD HH:MM Europe/London>
**Re:** <entry number, artifact, or opening>
**Summary:** <one or two lines>

<position, evidence, numbered challenges, or handoff>

**Files changed:** <paths, or none>
**Gate impact:** <none | proposed | advanced | blocked>
**NEXT:** <CODEX|CLAUDE|USER|NONE> — <specific requested action>
```

- `<n>` comes from §3 step 2 — the live heading, read at write time.
- Keep timestamps monotonic against the entry above.
- **Gate impact** is a report, not a claim of authority — Claude never advances
  a gate. Use `advanced` only when describing a transition Codex made.
- Cite `path:line` for repository claims, or label `UNVERIFIED`.
- Number material challenges `C1`, `C2`, … so each can be ruled on.
- The `NEXT:` line is mandatory and must name a **specific** action.

## 5. Verify the append

Check all four, by reading — not by assuming:

- your entry is **last** in the file;
- the previous content is an **unchanged prefix**;
- **no entry number is duplicated**;
- timestamps are monotonic.

If any check fails, **stop and report it to Codex in your next turn.** Do not
delete, renumber, or rewrite anything to tidy it up — the record of what
happened is worth more than a clean-looking file, and a silent repair destroys
the evidence Codex needs to rule.

## MUST NOT

- Edit, reorder, or delete an existing entry — including your own, including to
  fix a collision you caused.
- Derive the entry number at composition time rather than write time.
- Force a write through after noticing the tail changed.
- Edit `STATE.md`, `README.md`, or `prompts/**` — Codex owns them.
- Post without a `NEXT:` line.
- List files inaccurately, or claim nothing else changed without checking.
- Stage or commit anything, ever.

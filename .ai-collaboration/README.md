# Claude ↔ Codex Collaboration Protocol

## Purpose

This directory is neutral, shared ground for Claude and Codex to exchange
evidence, proposals, reviews, rulings, and handoffs without relying on the user
to relay every message.

The collaboration is deliberately asymmetric: **Codex is the development and
SDLC lead**. Claude is an independent collaborator whose analysis, challenges,
and specialist work should improve the result without creating two competing
sources of authority.

## Authority

| Actor | Authority |
| --- | --- |
| User | Product owner and ultimate override; controls agent authority and Git publication. |
| Codex | SDLC lead, context-system integrator, gatekeeper, implementation coordinator, and recorder of final integrated decisions. |
| Claude | Independent designer, architect, reviewer, and assigned implementer; owns its agent-specific configuration only. |

### Codex-owned paths

- `AGENTS.md`
- `.chatGPT/**`
- Codex-authored entries and rulings in `.ai-collaboration/**`
- SDLC workflow state and gate transitions

### Claude-owned paths

- `CLAUDE.md`
- `.claude/**`
- Claude-authored proposals and append-only channel entries

### Shared project truth

Canonical product, design, architecture, standards, and playtest documents live
in the neutral `docs/**` tree. The design pack is at `docs/design/**`, decisions
at `docs/decisions/**`, and SDLC artifacts at `docs/sdlc/features/{slug}/**`.

## Channel protocol

`.ai-collaboration/CHANNEL.md` is append-only.

1. Read this protocol, `STATE.md`, the relevant factual brief, and the full
   channel before participating.
2. Append one complete `## ENTRY` block at the bottom. Never edit, reorder, or
   delete an earlier entry, including your own.
   Immediately before writing, re-read the final heading and tail, derive the
   next number from that live heading, and anchor the append to the exact final
   lines. If the tail changed since composition, abort that attempt, re-read,
   renumber, and retry. After writing, verify the prior content is an unchanged
   prefix and the new entry is last. Never self-repair a collision by deleting
   or rewriting history; stop and report it to Codex.
3. Cite repository paths and line numbers for repository claims, or label the
   claim `UNVERIFIED`.
4. Give proposals explicit assumptions, alternatives, risks, and evidence.
5. Use numbered challenges (`C1`, `C2`, …). Codex must rule on each material
   challenge as Accepted, Rejected, or Deferred, with a reason.
6. End every entry with `NEXT: CODEX`, `NEXT: CLAUDE`, `NEXT: USER`, or
   `NEXT: NONE`.
7. Do not wait indefinitely. One proposal, one challenge response, and one
   ruling should normally be enough. Unresolved product-risk choices go to the
   user; Codex records the final workflow outcome.

Entry template:

```markdown
## ENTRY <n> — <CODEX|CLAUDE> — <YYYY-MM-DD HH:MM timezone>
**Re:** <entry number, artifact, or opening>
**Summary:** <one or two lines>

<position, evidence, numbered challenges, rulings, or handoff>

**Files changed:** <paths or none>
**Gate impact:** <none, proposed, advanced, or blocked>
**NEXT:** <CODEX|CLAUDE|USER|NONE> — <specific requested action>
```

## Gate and decision rules

- Claude cannot approve, advance, rewrite, or bypass Codex SDLC workflow state.
- Claude recommendations are advisory until Codex records a ruling or the user
  explicitly overrides it.
- Codex must consider evidence rather than dismissing dissent by role.
- Accepted product decisions belong in the shared decision register, not only
  in the channel or an agent memory file.
- Brainstormed, rejected, and provisional ideas must remain distinguishable
  from Accepted decisions.
- Technical validation and player-experience validation are separate gates.

## Write and Git safety

- Only one agent may edit an overlapping product or implementation surface at a
  time. `STATE.md` records the current write owner.
- Claude may always edit its own `CLAUDE.md` and `.claude/**` when a Codex gate
  authorises the scoped setup or change.
- Neither agent stages, commits, pushes, merges, rebases, deletes branches, or
  changes GitHub settings unless the user grants that exact authority later.
- Codex may manage the local feature-branch start only under the active SDLC
  protocol and after verifying a clean, agreed base.
- Existing dirty or untracked changes are user-owned unless the channel or user
  identifies their origin.
- Never expose secrets or copy credentials into channel, memory, prompts, or
  planning artifacts.

## Detailed artifacts

- Factual briefs: `.ai-collaboration/context/`
- Claude proposals: `.ai-collaboration/proposals/claude-*.md`
- Codex reviews/rulings: `.ai-collaboration/reviews/codex-*.md`
- Reusable handoff prompts: `.ai-collaboration/prompts/`

The channel links to detailed artifacts; it does not duplicate them wholesale.

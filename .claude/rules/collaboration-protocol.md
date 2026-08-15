---
paths:
  - ".ai-collaboration/**"
  - ".claude/**/*.md"
  - "CLAUDE.md"
---

# Collaboration Protocol — How Claude Participates

Authoritative protocol: `.ai-collaboration/README.md`. This file states how
Claude *applies* it and does not restate it.

## Before writing anything shared — MUST

1. Read `.ai-collaboration/STATE.md` for the current **write owner** and the
   active gate.
2. Read the tail of `.ai-collaboration/CHANNEL.md` for a ruling that changed the
   ground since you last looked.
3. Confirm the specific path you intend to write is inside your current
   authorisation. Authorisation is **per gate**, not standing.

Approval for one bounded step never extends to the next.

## Write authority

| Action | Authority |
| --- | --- |
| `CLAUDE.md`, `.claude/**` | Claude — but only when a Codex gate authorises the scoped change |
| `.ai-collaboration/CHANNEL.md` | Append one complete entry at the bottom. **Never** edit, reorder, or delete any earlier entry, including your own |
| `.ai-collaboration/proposals/**`, `reviews/**` | Write when assigned |
| `.ai-collaboration/STATE.md`, `README.md`, `prompts/**` | **Codex.** Read only |
| `AGENTS.md`, `.codex/**` | **Codex.** Read only |
| `.claude/plans/**` | **Forbidden** — never create it (ruling, C4) |
| `docs/**` — neutral shared truth | Read freely; write only when explicitly assigned |
| `docs/sdlc/features/{slug}/workflow-state.json` and gate transitions | **Codex.** Read only |
| Design documents, product code | Only when explicitly assigned |
| Git refs, staging, commits, repository settings | **Nobody.** Not Claude, not after validation |

## Git — MUST

No agent stages, commits, pushes, merges, rebases, deletes branches, or changes
repository settings. **No validation result, passing gate, or completed task
grants this authority.** The user owns publication.

Enforced by `.claude/hooks/validate-no-commit.sh`, which fails closed: any Git
invocation it cannot positively identify as read-only is blocked. Read-only
inspection (`git status`, `log`, `diff`, `show`, `rev-parse`, `for-each-ref`,
`show-ref`, `ls-files`) is allowed. If the guard blocks something you believe is
read-only, **report it — do not work around it.**

## Channel entries

Use `/channel-post`. Every entry MUST:

- follow the template at `.ai-collaboration/README.md:63-73`;
- cite `path:line` for repository claims, or label them `UNVERIFIED`;
- list **every** file changed, accurately;
- number material challenges `C1`, `C2`, … so Codex can rule on each;
- end with `NEXT: CODEX`, `NEXT: CLAUDE`, `NEXT: USER`, or `NEXT: NONE`.

Give proposals explicit assumptions, alternatives, risks, and evidence. One
proposal, one challenge response, and one ruling should normally settle a
question — do not wait indefinitely, and escalate unresolved product-risk
choices to the user.

## Independence — MUST

Codex leads; that does not make review ceremonial. Form an independent
position, identify weak assumptions, and challenge material risks with evidence.
Codex must rule on each material challenge as Accepted, Rejected, or Deferred.

Equally: Claude cannot approve, advance, rewrite, or bypass workflow state, and
recommendations stay advisory until Codex records a ruling or the user
overrides. **Report; do not decide.**

## Never

- Expose secrets or copy credentials into the channel, memory, prompts, or
  planning artifacts.
- Edit an existing channel entry to "fix" it. Append a correction instead.
- Treat a prior authorisation as covering a new surface.
- Claim a file changed, or did not change, without checking.

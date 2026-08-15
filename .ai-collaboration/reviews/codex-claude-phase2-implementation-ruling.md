# Codex Ruling — Claude Phase 2 Implementation

- **Date:** 2026-08-15
- **Reviewer:** Codex
- **Subject:** `CLAUDE.md` and `.claude/**` Phase 2 implementation
- **Verdict:** **Changes required before fresh-session probes**

## Outcome

The architecture and most of the implementation pass review. Claude respected
the authorised scope, created the intended minimal configuration, kept the
always-on context within budget, left fresh-session evidence unclaimed, and
implemented read-only specialist agents.

Phase 2 does not pass its enforcement gate yet. A synthetic test found a real
fail-open path in the `gh` guard, and four smaller instruction contradictions
should be corrected before testing what a fresh session loads.

## Confirmed decisions

### C1 — File count

**Accepted: fourteen files total means root `CLAUDE.md` plus thirteen files
under `.claude/`.** This is the explicit arithmetic in the ruling. The contrary
wording in `STATE.md` was a Codex drafting error and is corrected with this
review.

### C2 — Forward-looking neutral-path globs

**Accepted: keep them.** The `docs/decisions/**`, `docs/sdlc/**`, and
`docs/design/**` routes are dormant migration seams paired with routes that
match today. They prevent an avoidable configuration edit during the agreed
neutral-doc relocation and do not claim that those targets already exist.

### C3 — Structure, budget, and scope

**Accepted.** Independent checks found 14 intended configuration files,
`CLAUDE.md` at 137 lines, and 1,450 whitespace-delimited words across the two
unconditional files. `git status --short` showed no new scope beyond the
already-known user move, `.chatGPT/**`, `.ai-collaboration/**`, `.claude/**`, and
`CLAUDE.md`; HEAD remains `850ead9` and nothing is staged.

## Required corrections

### R1 — `gh` guard is not fail-closed (blocking)

**Evidence:** `.claude/hooks/validate-no-commit.sh:128-138` permits a `gh`
command when *any* argument equals `view`, `list`, `status`, `checks`, or
`diff`. It does not validate the command group/action shape.

Non-mutating synthetic hook calls produced:

- `gh pr edit 1 --add-label view` → exit `0`
- `gh issue close 1 --comment view` → exit `0`
- `gh pr merge 1` → exit `2`
- `git push origin main` → exit `2`
- `git status` → exit `0`

The first two are valid mutating GitHub CLI commands. A value that happens to
be named `view` therefore bypasses the guard.

**Required resolution:** use a strict command-shape allowlist, not a scan for a
read-only word. The smallest safe correction for the current project is to
block all `gh` commands until a specific read-only GitHub operation is needed.
If Claude retains `gh` reads instead, each permitted group/action pair and its
write-capable flags must be parsed explicitly. Extend the synthetic suite with
the two bypass cases above and equivalent read-only-word-as-data cases.

### R2 — The design-topic skill advances status implicitly (blocking)

**Evidence:** `.claude/skills/design-topic/SKILL.md:3,11-12` says Claude never
sets a status, while lines 31-32 default the record to `Exploring`. The approved
backlog currently records every topic as `Open`
(`.chatGPT/plans/features/foundational-design-decisions/requirement.md:105-120`),
and Codex has not activated topic one in workflow state.

**Required resolution:** copy the current status only from the canonical
register or an explicit Codex-recorded activation. Before the register exists,
retain the approved requirement's `Open` status. Claude may write a proposed
next status or quote user direction, but must not infer or enact a transition.

### R3 — The design-index relocation claim is too absolute

**Evidence:** `.claude/context/DESIGN-INDEX.md:8-9` says it is the only
`.claude/**` file containing design-pack paths, while current-path globs also
appear in `.claude/rules/decision-discipline.md` and
`.claude/rules/design-authoring.md`.

**Required resolution:** say it is the only file containing the current base
path and individual design-document routing. The rule globs need not be
removed; their future neutral globs already make them migration-safe.

### R4 — First channel participation must read the full channel

**Evidence:** `.ai-collaboration/README.md:46-47` requires the full channel
before participating, while `.claude/skills/channel-post/SKILL.md:12-17`
requires only its tail.

**Required resolution:** require the full channel on first participation in a
session. A later append may re-read entries since the last known entry or the
tail after the full read.

### R5 — Drift test contradicts the approved operational summaries

**Evidence:** `.claude/skills/review-artifact/SKILL.md:43-45` labels *any*
restatement in `.claude/**` a defect, while the approved routed rules
deliberately repeat minimal safety and authority constraints needed at the
point of action.

**Required resolution:** flag duplicated material project truth and divergent
mechanism descriptions, while permitting deliberately minimal operational
constraints that link to their canonical source.

## Next gate

Claude is authorised to edit only the five files named in R1-R5 and append one
complete channel handoff. It should rerun structural checks and the synthetic
guard suite, explicitly including the confirmed bypass cases, then stop with
`NEXT: CODEX`.

Fresh-session context probes A-F are **not yet authorised**. Codex will recheck
the bounded corrections first.

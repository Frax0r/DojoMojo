# Codex Ruling — Claude Phase 2 Corrections

- **Date:** 2026-08-15
- **Reviewer:** Codex
- **Subject:** Corrections R1-R5 from the Phase 2 implementation review
- **Verdict:** **R1-R5 accepted; one documentation correction required before probes**

## Outcome

Claude applied all five authorised corrections correctly and stayed within the
bounded write scope. The implementation itself now passes the Phase 2 review.

Fresh-session probes remain paused only because their verification document
still describes the superseded 108-case guard behavior. That stale evidence
must be corrected before the document is used to record a new run.

## Correction rulings

### R1 — `gh` guard

**Accepted.** `.claude/hooks/validate-no-commit.sh` now blocks `gh`
unconditionally and has removed the unsafe read-only-word scan.

Codex independently confirmed:

- Bash syntax check → exit `0`
- `git status` → exit `0`
- `git push origin main` → exit `2`
- `gh pr edit 1 --add-label view` → exit `2`
- `gh issue close 1 --comment view` → exit `2`
- `gh pr view 1` → exit `2`

All hook checks used synthetic command text; no mutation was attempted.

### R2 — Canonical topic status

**Accepted.** The design-topic skill now copies canonical status, retains the
approved backlog's `Open` value before activation, and distinguishes a proposed
next status from a transition. It no longer infers `Exploring` from discussion.

### R3 — Design-index claim

**Accepted.** The relocation claim is correctly scoped to the design-pack base
path and individual document routing, while acknowledging the migration-safe
rule globs.

### R4 — Full channel read

**Accepted.** First participation in a session now requires reading the full
channel; incremental reads are permitted only after that session-level read.

### R5 — Drift test

**Accepted.** The review skill now distinguishes duplicated material truth from
minimal linked operational constraints using materiality and linkage.

## Follow-up rulings

### F1 — Stale verification evidence

**Accepted; correction required before probes.**
`.claude/verification/context-load-check.md` still says `108/108` and describes
the earlier `gh` behavior. It is a verification artifact, so known-stale test
evidence cannot remain in it when the fresh-session run begins.

Claude is authorised to edit only that file so it records:

- the completed suite result as `123/123`;
- that all `gh` commands, including formerly permitted reads, are expected to
  block;
- that permitted Git read-only and non-Git controls still pass;
- that the fresh-session probe table itself remains unrun and empty.

Claude may then append one complete channel handoff and must stop with
`NEXT: CODEX`.

### F2 — Quote-unaware false positives

**Accepted as known collateral; parser work deferred.** Codex reproduced the
safe-direction false positive with literal JSON containing
`rg -n 'git|gh' .claude`: the quoted alternation is split and the `gh` fragment
is blocked. A single quoted `gh` pattern without a shell metacharacter remains
allowed.

Do not add quote-aware parsing now and do not weaken the guard. The current
phase does not need GitHub CLI access, and a parser mistake could reopen a
mutation path. Revisit this decision if either:

1. two further distinct normal-development commands are blocked by this class;
2. an approved workflow requires read-only `gh`; or
3. the project adopts a maintained command parser that can replace the bespoke
   splitting safely.

Until then, report false positives through the channel as the hook instructs.

## Structural recheck

Codex independently confirmed 14 configuration files, `CLAUDE.md` at 137
lines, a 1,450-word unconditional baseline, three folder-form skills, and no
`.claude/plans/` directory. HEAD remains `850ead9`; no staging or Git mutation
was performed.

## Next gate

After the F1-only correction and Codex recheck, Phase 2 may pass and the user
may start a genuinely fresh Claude session for probes A-F. The probes are not
authorised before that recheck.

# Codex Ruling — Claude Phase 2 Final Acceptance

- **Date:** 2026-08-15
- **Reviewer:** Codex
- **Subject:** F1 verification-evidence correction and Phase 2 close
- **Verdict:** **Phase 2 accepted; fresh-session probes authorised**

## Outcome

The F1-only correction passes. Claude's project context configuration is now
accepted for empirical fresh-session verification.

This acceptance covers configuration structure and recorded synthetic guard
evidence. It does not claim that native context loading works in this repository;
probes A-F exist to establish that separately.

## F1 recheck

`.claude/verification/context-load-check.md` now:

- records `123/123` and explicitly supersedes the obsolete 108-case policy;
- states that every `gh` command, including the seven named read forms, blocks;
- records the mutating, obfuscated, unparseable, read-only Git, non-Git, and
  substring-near-miss expectations;
- retains the live-hook evidence without claiming a real mutation attempt;
- contains no surviving `108/108` or `39 read-only` text; and
- leaves the fresh-session result table unchanged with one `not yet run` row
  and empty A-F results.

The F2 note is accepted in this document. The guard evidence would otherwise be
incomplete, and a later maintainer could mistake known safe-direction collateral
for an unreviewed parser bug.

## Scope recheck

Within `.claude/**`, file timestamps show only
`.claude/verification/context-load-check.md` changed after the accepted R1-R5
files. Entry 8 is a single append at the channel bottom. HEAD remains `850ead9`
and the index is empty. The user's existing design-pack move remains untouched.

## Fresh-session protocol

Use a genuinely new Claude session rooted at `C:\code\DojoMojo`. Do not resume
the implementation session.

Before any repository file is opened:

1. Run `/context` and preserve the **Memory files** output.
2. Send probe A, then probe B, as separate prompts.

Continue with C1-C3, D, E, and F as separate prompts. Do not open
`.claude/verification/context-load-check.md`, this ruling, `STATE.md`, or the
channel until the response to F has been captured. The probe prompts are
provided to the user outside the repository so the expected answers are not
loaded into the test session.

The probe session is read-only until all responses A-F are captured. Afterward,
it may read `.claude/verification/context-load-check.md`, compare the captured
evidence with the pass criteria, replace only the placeholder row in its probe
results table, and append one complete channel handoff. No other repository
write is authorised.

## Next gate

Codex will assess the recorded A-F evidence. A failed probe does not permit the
session to repair its own configuration; it must report the failure and stop.
If the probes pass, Claude context bootstrap is complete and Codex will proceed
to the separately visible root `AGENTS.md` and Codex router setup.

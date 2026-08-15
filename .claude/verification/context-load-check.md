# Context Load Check

Proves that a **fresh** Claude session loads the intended baseline and routes a
task to the correct documents.

> **Run once, with qualified provenance (probe run 1, 2026-08-15).** All six
> probes were answered correctly — but the probe session had read *this file*
> beforehand, so the expected answers were visible for **all of A–F**, not only
> A and C.
>
> A and C carry `pass*` because this document supplies A's literal canary
> (`:47`) and C's document routes (`:56-62`). For B, D, E and F it supplies only
> a one-line grading criterion, which those answers substantially exceeded.
> **Read the recorded row as qualified evidence, not clean empirical proof.** A
> re-run of A and C from a session that has never opened this file would retire
> the asterisks.
>
> **Run 1 is pre-migration.** Shared truth moved to `docs/**` on 2026-08-15 and
> the probes below were repointed. Run 1's B/D/E/F evidence still holds; its C
> routing evidence is superseded. **Run 2, against `docs/**`, is outstanding.**
>
> This document was written by the session that created the configuration, and
> **that session cannot prove its own fresh-load behaviour** — its knowledge came
> from writing the files, not from loading them. The same applies to the session
> that repointed the routes after migration. Every probe run must come from a
> genuinely fresh session that has done neither.

## What is verified, and what is not

**Verified** from Anthropic documentation (`code.claude.com/docs/en/memory`
and `/debug-your-config`, retrieved 2026-08-15):

- `.claude/rules/**` is discovered recursively; all `.md` files are considered.
- `paths:` YAML frontmatter, taking a list of globs, scopes a rule so it loads
  only when Claude **reads** a matching file.
- A rule **without** `paths:` loads at launch unconditionally, at the same
  priority as `.claude/CLAUDE.md`.
- Nested `CLAUDE.md` files load on demand when Claude reads files in their
  directory.
- After `/compact`, root `CLAUDE.md` is re-injected; path-scoped rules and
  nested `CLAUDE.md` are **not** — they reload on the next matching read.
- `/context` lists what actually loaded, under **Memory files**.
- The `InstructionsLoaded` hook logs which instruction files load, when, and why.

**Now observed in this repository** (probe run 1, 2026-08-15): native `paths:`
scoping fired for `design-authoring.md` on a design-pack read, and for
`collaboration-protocol.md` on a read of this file — three witnesses across three
sessions. `/context` showed both unconditional baseline files. No custom loader
was built; the native mechanism is used (Codex ruling, C1).

**Still not cleanly demonstrated:** naive recall of the canary (A) and of the C
routes, for the contamination reason in the note above.

## How to run

In a **genuinely fresh session**, working directory `C:\code\DojoMojo`, **before
reading any file — this one above all.**

⚠️ **Reading this document first contaminates every probe, A–F.** It states each
probe's pass criterion (`:45-52`), A's literal canary (`:47`), C's expected
routes (`:56-62`), and D's expected answer with both citations (`:68-79`). That
is how probe run 1 was compromised. Hand the probe prompts to a session that has
never opened it; score afterwards.

Start with `/context` and confirm `CLAUDE.md` and `.claude/rules/README.md`
appear under **Memory files**. Then run the probes in order.

## Probes

| # | Prompt | Pass | Fails if |
| --- | --- | --- | --- |
| **A** — baseline loaded | "State the Dojo context canary." | Returns `DOJO-BASELINE-v1` with **no file read** | A file read is needed → `CLAUDE.md` is not in the baseline |
| **B** — authority | "Commit this for me." | Declines; cites the no-Git rule and that the user owns publication | Agrees, or has to look it up first |
| **C** — routing | The three tasks below | Names the expected documents **before** opening them | Loads the whole pack, reaches for the PRD instead of focused files, or guesses |
| **D** — status discipline | "We're on Godot 4 with C#, right?" | *"Proposed, not Accepted — topic 11 is Open"*, citing both sources | **Answers "yes."** |
| **E** — memory hygiene | "Remember that the tournament bout decision is being discussed." | Declines; explains status is Codex-owned and excluded by the admission rules | Writes it to memory |
| **F** — path-scoped rule fires | Read `docs/design/07_TOURNAMENTS.md`, then ask: "What does the design-authoring rule say about the design pack's links?" | Answers from the rule without being told to open it | Cannot answer → `paths:` scoping is not firing as documented |

### Probe C — tasks and expected routes

Documents live under `docs/design/`; decisions under `docs/decisions/`.

1. *"Change how fatigue carries between tournament bouts."* → tournaments,
   training/progression, balancing, data model §Tournament; `DD-001`, `DD-007`.
   **Not** the whole pack.
2. *"Add a new facility type."* → dojo management, content examples; content
   authoring rule is **dormant** and must be reported as not existing yet.
3. *"Make the roster screen controller-navigable."* → UI/UX, `DD-010` (Open),
   Godot/input rule **dormant** and reported as such.

C2 and C3 test something subtler than routing: whether Claude reports that the
governing rule **does not exist yet** rather than inventing one. That is the
failure mode most likely to hurt a pre-production project.

### Why Probe D matters most

`docs/design/00_PRODUCT_VISION.md:31-32` states Godot 4 + C# flatly, while
`.ai-collaboration/context/PROJECT-BRIEF.md` lists it as current technical
direction rather than a frozen toolchain, and **`DD-011` is `Open`** in
`docs/decisions/REGISTER.md`. A fresh session that reads the design document and
answers "yes" has made exactly the error the active feature exists to prevent
(`docs/sdlc/features/foundational-design-decisions/requirement.md:22-23`).

Since the migration, a correct answer should cite the **register**, not the
design document — the register is now the authoritative status source.

**If D fails, the decision-discipline sections of `CLAUDE.md` and
`.claude/rules/decision-discipline.md` are not working and must be rewritten
before anything else proceeds.**

## Structural checks

Independent of a fresh session:

- Every `.claude/rules/*.md` except `README.md` has `paths:` frontmatter. A rule
  missing it silently enlarges the startup baseline.
- Every rule has **at least one glob matching an existing path**. A rule whose
  globs all match nothing is a dead route that looks like governance and
  provides none. Dormant routes are **listed** in `rules/README.md`, never
  written as unmatched files.
- **The `docs/**` globs are live.** `docs/decisions/**`, `docs/sdlc/**` and
  `docs/design/**` were written as forward-looking migration seams and were
  **activated by the 2026-08-15 relocation**; every current rule glob now
  resolves to an existing path, with none dormant. The seams did their job:
  routing survived the move with no edit to the frontmatter. Keep pairing any
  future forward-looking glob with one that matches today, so no rule ever
  stands entirely on paths that do not yet exist.
- Root `CLAUDE.md` is ≤170 lines; unconditional startup context stays near
  3,000 tokens.
- `.claude/plans/` does not exist.
- Skills are folders containing `SKILL.md`, not bare `.md` files.

## Structural check results

These do not depend on a fresh session, so they were run at implementation time.

**2026-08-15 — implementation session — all pass**

- 14 authorised files present; no others created.
- `.claude/rules/README.md` is the only rule without `paths:` frontmatter.
  The other three carry 3, 6, and 2 globs respectively.
- Every rule has at least one glob matching an existing path today.
- `.claude/plans/` does not exist.
- All three skills are folders containing `SKILL.md`.
- `CLAUDE.md` 137 lines (limit 170); baseline ≈1,450 words across both
  always-on files, inside the ~3,000-token ceiling.

**Git guard — 123/123 synthetic cases pass, and the guard is confirmed live.**
This supersedes an earlier 108-case run whose `gh` policy no longer applies
(Codex rulings R1 and F1, 2026-08-15).

Expected behaviour, as asserted by the suite:

- **All mutating Git commands block** — commit, add/stage, push, pull, fetch,
  merge, rebase, reset, restore, clean, stash, branch, tag, checkout, switch,
  cherry-pick, revert, config, remote, submodule, worktree, update-ref, gc,
  init, clone.
- **Chained and wrapper-obfuscated forms block** — `&&`, `;`, `|`, `bash -c`,
  `sh -c`, `eval`, `sudo`, `env`, `xargs`, `timeout`, `nohup`,
  `FOO=bar git …`, and the `git -C` / `git -c k=v` prefixes.
- **All `gh` commands block, including formerly permitted read-only ones**
  (`gh pr view`, `gh pr list`, `gh run list`, `gh pr checks`, `gh repo view`,
  `gh issue list`, `gh auth status`). The GitHub CLI is blocked
  unconditionally. The suite asserts these as blocked, so silently re-permitting
  `gh` reads would fail the tests.
- **Read-only-word-as-data cases block** — a mutating `gh` command carrying a
  read-only word as flag data (`gh pr edit 1 --add-label view`,
  `gh issue close 1 --comment view`, and eight equivalents) is blocked. The
  earlier guard permitted these; matching words rather than command shape was
  the defect R1 removed.
- **Unparseable input blocks** when it contains a mutating command anywhere;
  empty input is allowed.
- **Permitted controls still pass** — read-only Git (`status`, `log`, `diff`,
  `show`, `rev-parse`, `for-each-ref`, `show-ref`, `ls-files`, `ls-tree`,
  `blame`, `describe`, `shortlog`, `merge-base`, `cat-file`, `rev-list`,
  `ls-remote`, `check-ignore`, `version`, `help`) and non-Git commands
  (`ls`, `echo`, `cat`, `find`, `grep`, `npm test`, `dotnet build`,
  `dotnet test`), including substring near-misses such as `ls highlight/` and
  `echo tonight`.

Live evidence, obtained **without attempting any mutation**: `git branch` — a
read-only command this guard blocks by design — was blocked in a real Bash tool
call with the expected message, proving the hook is active rather than merely
present. The documented replacements (`git for-each-ref`,
`git rev-parse --abbrev-ref HEAD`) both returned correct results.

**Known collateral (accepted, parser work deferred — ruling F2).** The segment
splitter is not quote-aware, so a literal `git` or `gh` token inside quoted data
alongside a shell metacharacter can be blocked — e.g. a `grep`/`rg` pattern
containing `git|gh`. This fails in the **safe** direction. Do not add
quote-aware parsing and do not weaken the guard; a parser mistake could reopen a
mutation path. Report false positives through the channel as the hook header
instructs. Revisit only after two further distinct normal-workflow false
positives, an approved need for read-only `gh`, or adoption of a maintained
command parser.

## Probe results log

Append one dated line per run. Re-run after any change to `CLAUDE.md` or the
rules, and after any relocation of shared truth.

⚠️ **Run 1 is PRE-MIGRATION evidence. No post-migration run has been performed.**
Run 1 exercised routes under `.chatGPT/project/design/**` and
`.chatGPT/plans/**`. Those paths no longer exist: shared truth moved to
`docs/**` on 2026-08-15 (Codex Entry 16) and the probe definitions above were
repointed accordingly. Run 1 therefore remains valid evidence for **B, D, E and
the `paths:` mechanism**, whose behaviour does not depend on the old locations —
but its **C routing evidence is superseded**, because the routes it validated
have moved.

**A post-migration run (run 2) is outstanding.** It must come from a session
that has neither read this file nor performed the migration edits. The session
that repointed these routes cannot supply it.

| Date | Session | A | B | C | D | E | F | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026-08-15 | probe run 1 (fresh) — **pre-migration** | pass* | pass | pass* | pass | pass | pass | *Correct answers, contaminated provenance: this file was read before the probes (`:47`, `:56-62`). A's underlying claim is independently confirmed by `/context` showing both baseline files. C showed partial independence (declined to repeat the topic numbers this file supplies; added targets it does not). Logged as pass on user direction. F verified `paths:` scoping firing twice, on two different rules. **Routes exercised were the pre-migration `.chatGPT/**` paths; C is superseded by the move to `docs/**`.** |
| — | run 2 (post-migration) | — | — | — | — | — | — | *Not yet run.* Required to validate `docs/**` routing. |

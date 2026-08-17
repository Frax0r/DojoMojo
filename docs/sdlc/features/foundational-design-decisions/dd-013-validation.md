# DD-013 Repository Workflow Validation

- **Date opened:** 2026-08-17
- **Route:** Protect / Broad
- **Reviewed candidate:** User-approved DD-013 Review candidate
- **Gate status:** IN PROGRESS — local staged evidence PASS; remote CI pending
- **Validator/gate owner:** Codex
- **Independent evidence:** User staging, strict local run, and remote CI on the
  exact published feature SHA

## Entry conditions

The user approved the independent Protect review on 2026-08-17 without
requesting an implementation correction. The reviewed implementation is
unchanged; this file and the associated state/channel updates are administrative
gate records rather than candidate behaviour changes. Git staging, commit,
push, merge, repository settings, secrets, releases, and deployment remain
user-owned.

## Applicable validation dimensions

- **Build/structure:** Release solution fidelity, restore, formatting, build,
  tests, architecture boundaries, required sources, Godot editor build, and
  headless smoke.
- **Content/assets:** prospective attributes, generated-output exclusion,
  extension policy, size policy, LFS object integrity, and the real staged PNG
  pointer.
- **Dependencies/distribution:** machine-readable NuGet advisory parsing and
  live scan, immutable CI action revisions, workflow parsing, exact-SHA
  diagnostics, and remote jobs on the published feature SHA.
- **Documentation/process:** decision, workflow-state, whitespace, fixture, and
  scope consistency.
- **Gameplay, persistence, UI/accessibility, performance, and automated
  playtests:** not applicable because this candidate introduces no gameplay,
  save, UI, representative performance, or player-facing behaviour.

## Required evidence sequence

1. The user confirms the branch and expected dirty-path set, installs the local
   LFS filter, and stages only the reviewed candidate plus the prospective
   conversion of the existing DD-009 PNG.
2. The staged path set must match the recorded candidate exactly. The PNG must
   be an indexed Git LFS pointer, not an ordinary blob.
3. `scripts/verify.ps1 -Configuration Release -RequireLfsPointers` must pass
   without implementation edits, followed by staged whitespace and LFS
   integrity checks.
4. Codex records commands, environment, counts, results, warnings, and exact
   staged scope. A failure returns to Create; no rerun erases an earlier result.
5. The user then performs a separately supplied commit/push handoff on the
   feature branch. Required GitHub Actions must pass against that exact SHA
   before Validate can be PASS.

## Local staged evidence — PASS

- **Environment:** Windows, branch `design/dd-013-repository-workflow`, base
  HEAD `92e5e0679951355e9717693c122cb7f11c00da65`, .NET SDK 10.0.400, Godot
  4.7.1 stable .NET, Release configuration.
- **Scope:** 35 staged paths and zero tracked unstaged paths. The staged set
  matched the reviewed whitelist exactly.
- **LFS conversion:** the DD-009 reference PNG is a 132-byte indexed LFS
  pointer with object SHA-256
  `2533f4a995c4ce4dfa914c507eabf518ccf80a7d9af25465d4ab1095cf76c835`
  and declared source size 2,807,623 bytes.
- **Strict command:** `scripts/verify.ps1 -Configuration Release
  -RequireLfsPointers` exited 0 in 84.3 seconds.
- **Observed:** Release build passed with zero warnings and errors; 12/12 tests
  passed with TRX and Cobertura output; repository, asset, documentation,
  diagnostics, architecture, decision, LFS, and Godot checks passed; the
  required `DOJO_FOUNDATION_SMOKE_OK` marker was observed. Asset inspection
  covered 148 tracked paths.
- **Supplementary checks:** NuGet parser fixtures passed (one positive, two
  negative); the live scan passed for three projects with no findings; all
  three workflow YAML files parsed; staged whitespace and `git lfs fsck`
  passed. The index remained at 35 paths with zero tracked unstaged changes.

This evidence was independently initiated by the user and then reproduced and
inspected by Codex. No implementation correction or rerun-after-failure was
needed.

## Evidence already available as inputs

The pre-Review full Release run, 12/12 tests, Godot smoke, positive/negative
guard fixtures, workflow parsing, and live dependency scan are recorded in
`dd-013-review.md`. They establish readiness but are implementer self-checks,
not substitutes for the staged and remote Protect evidence above.

## Outcome

The local staged phase is PASS. Overall Validate remains IN PROGRESS rather
than PASS because the required GitHub Actions evidence does not exist until the
user commits and pushes the feature branch. The next result is remote CI for
that exact published SHA. Evaluate is expected to be NOT APPLICABLE because
this repository infrastructure has no meaningful player-facing consequence,
but that disposition is recorded only after Validate completes.

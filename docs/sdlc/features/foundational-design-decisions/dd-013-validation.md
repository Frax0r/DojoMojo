# DD-013 Repository Workflow Validation

- **Date opened:** 2026-08-17
- **Route:** Protect / Broad
- **Reviewed candidate:** User-approved DD-013 Review candidate
- **Gate status:** PASS — local and exact-SHA remote evidence complete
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

## Remote exact-SHA evidence — FAIL

- **Published candidate:** feature branch
  `design/dd-013-repository-workflow`, SHA
  `6ffd7753248f7801e458170484842ac8e6eb4b98`; local HEAD and the remote ref
  matched exactly.
- **Code and repository job:** PASS for the exact SHA, including the Release
  verification and evidence upload.
- **Docs consistency:** FAIL in run
  [31983571096](https://github.com/Frax0r/DojoMojo/actions/runs/31983571096).
  `test-docs-guard.ps1` printed its one-positive/two-negative PASS message, then
  the PowerShell 7 step exited 1.
- **NuGet dependency vulnerability scan:** FAIL in run
  [31983571101](https://github.com/Frax0r/DojoMojo/actions/runs/31983571101).
  `test-nuget-vulnerability-guard.ps1` printed its one-positive/two-negative
  PASS message, then the PowerShell 7 step exited 1 before restore or live scan.
- **Godot and aggregate quality gate:** PASS in run
  [31983571097](https://github.com/Frax0r/DojoMojo/actions/runs/31983571097).
  The Godot build/smoke step completed in 10 minutes 18 seconds, uploaded its
  diagnostics, and the aggregate quality gate passed for the exact SHA.

The two completed failures share one reproduced code-level cause: each fixture
runner deliberately observes a failing child process for its final negative
control, verifies that failure, prints PASS, but never clears or explicitly
supersedes the child's `$LASTEXITCODE`. A workflow invoking the script directly
under PowerShell 7 propagates that stale 1. Local orchestration invoked these
scripts through Windows PowerShell, whose observed wrapper behaviour returned
0 after the successful script body, so the cross-shell mismatch was not exposed
before publication. PowerShell 7 is not installed locally; remote rerun is the
load-bearing compatibility proof.

## Approved bounded correction

The user approved the correction on 2026-08-17. Create added an explicit
`exit 0` after the final PASS output in
the six executable checks whose successful path can end after an intentionally
non-zero native/child result:

- `scripts/test-repository-policy.ps1`;
- `scripts/test-asset-guards.ps1`;
- `scripts/test-docs-guard.ps1`;
- `scripts/check-architecture.ps1`;
- `scripts/ci/test-build-diagnostics.ps1`; and
- `scripts/ci/test-nuget-vulnerability-guard.ps1`.

The exit is reachable only after every positive/negative assertion and cleanup
completes; any thrown failure still terminates non-zero. No workflow, production
code, dependency, or policy changed. All six corrected scripts produced their
expected positive/negative PASS summary and explicit process exit 0 under the
available local Windows PowerShell runtime. PowerShell 7 remains unavailable
locally, so a new exact-SHA remote run is still the load-bearing compatibility
proof after affected Review.

The post-correction full strict Release verifier exited 0 in 71.8 seconds with
12/12 tests, zero build warnings/errors, all guards and documentation checks,
LFS integrity, the Godot build, and the smoke marker passing. This is creator
self-check evidence for Review; it does not replace the required new remote
PowerShell 7 result.

## Repeat post-Review local evidence — PASS

After the user approved affected Review, the unchanged six-line executable
candidate passed the formal strict Release verifier again: exit 0 in 69.9
seconds, zero build warnings/errors, 12/12 tests, every repository/asset/docs/
diagnostics/architecture/decision control, strict indexed LFS validation, Godot
4.7.1 .NET build, and `DOJO_FOUNDATION_SMOKE_OK`. Fresh supplementary NuGet
fixtures passed, the live three-project scan found no vulnerabilities, all
three workflow YAML files parsed, `git diff --check` passed, and `git lfs fsck`
reported OK. HEAD remained the first published SHA, the index was empty, and
the 14 changed paths were only the reviewed correction and its gate/evidence
records.

## Evidence already available as inputs

The pre-Review full Release run, 12/12 tests, Godot smoke, positive/negative
guard fixtures, workflow parsing, and live dependency scan are recorded in
`dd-013-review.md`. They establish readiness but are implementer self-checks,
not substitutes for the staged and remote Protect evidence above.

## Outcome

The first exact-SHA Validate remains a recorded FAIL because two required remote
workflows failed; its Godot/code/aggregate passes also remain recorded. The
approved correction then passed affected Review and repeat local Validate.

## Correction remote exact-SHA evidence — PASS

The user published correction SHA
`cfa4fe8a58b6372f35f53baf47e9dc6fd1a6e4f0`. Local HEAD and the remote feature
ref matched exactly, and the worktree was clean. All required workflows passed:

- [Docs consistency run 32009513578](https://github.com/Frax0r/DojoMojo/actions/runs/32009513578),
  including the formerly failing direct PowerShell 7 fixture runner;
- [NuGet dependency run 32009513539](https://github.com/Frax0r/DojoMojo/actions/runs/32009513539),
  including its formerly failing parser fixtures and live scan; and
- [Release/Godot quality run 32009513528](https://github.com/Frax0r/DojoMojo/actions/runs/32009513528),
  including Release code/repository verification, Godot build/headless smoke,
  evidence uploads, and the aggregate quality gate.

The Godot job completed successfully in 11 minutes 15 seconds, inside its
20-minute cap. The correction therefore falsifies the recorded cross-shell
failure without weakening any negative control. Overall Validate is **PASS**.
The first failed SHA remains preserved above rather than being erased by the
successful rerun.

## Post-integration exact-SHA evidence — PASS

The user fast-forwarded `main` to feature evidence SHA
`c441cae6c6dff241ccc4493f8d9b049472760432`. Local `main`, remote `main`,
and the remote feature branch matched exactly and the worktree was clean. Every
workflow triggered on canonical `main` passed:

- [Release/Godot quality run 32010999228](https://github.com/Frax0r/DojoMojo/actions/runs/32010999228);
- [Docs consistency run 32010999273](https://github.com/Frax0r/DojoMojo/actions/runs/32010999273); and
- [NuGet dependency run 32010999285](https://github.com/Frax0r/DojoMojo/actions/runs/32010999285).

The integrated-state strict Release verifier was then rerun locally and exited
0 in 73.2 seconds. It reported zero build warnings/errors, 12/12 tests, all
repository, asset, documentation, diagnostics, architecture, decision and LFS
checks passing across 150 tracked paths, a successful Godot 4.7.1 .NET build,
and `DOJO_FOUNDATION_SMOKE_OK`. Validate remains **PASS** on canonical state.

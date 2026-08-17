# DD-013 Repository Workflow Implementation Plan

- **Status:** Integrated; Learn complete with PROMOTE disposition
- **Decision:** [DD-013](../../../decisions/records/DD-013.md)
- **Lane / Scale:** Protect / Broad
- **Current gate:** Learn
- **Create authority:** Granted by the user on 2026-08-17 for this recorded scope
- **Git publication:** User only
- **Independent Protect challenge:** User final repository review; Claude optional

## Objective

Implement the smallest trustworthy repository foundation that enforces the
user-endorsed DD-013 workflow:

- honest Release builds and one local verification entry point;
- Windows-first GitHub Actions for code, Godot, documentation, and dependency
  evidence without requiring pull requests;
- prospective Git LFS and binary/generated-asset controls without history
  rewriting;
- exact-SHA integration evidence and user-owned publication; and
- clear seams for later versioned artifacts and explicitly triggered CD.

## Non-goals

This plan does not implement gameplay, content, save schemas, Steam upload,
production credentials, code signing, store branches, Linux/Steam Deck CI,
packaged `.pck` files, release branches, cloud saves, arbitrary coverage
thresholds, or a permanent versioning framework without a current artifact
consumer. It does not alter agent Git authority or repository history.

## Canonical inputs and protected invariants

Apply [ENGINEERING-PRINCIPLES.md](../../../standards/ENGINEERING-PRINCIPLES.md),
the shared [SDLC](../../../standards/sdlc/README.md), Provisional DD-011
architecture boundaries, and DD-013.

The implementation must preserve:

1. `main` as the single canonical trunk with no permanent `develop`.
2. User-only final review, staging, commit, integration, push, tag, release,
   repository-setting, and secret authority unless a bounded override says
   otherwise.
3. Core's inward dependency boundary and current Godot/.NET version pins.
4. No history rewrite or published-tag reuse.
5. No generated Godot imports, build/export products, caches, or test output in
   source control.
6. Text sources remain ordinary Git; selected non-mergeable binaries use LFS.
7. A missing tool, test result, LFS object, coverage report once gated, or
   required smoke marker fails closed.
8. Remote CI evidence identifies the exact commit it tested.

## Baseline evidence

- Origin is GitHub: `https://github.com/Frax0r/DojoMojo.git`.
- Git LFS 3.6.0 is available locally.
- No `.github/**` workflow exists.
- `scripts/verify.ps1` already runs restore, format verification, build, tests,
  architecture/decision guards, whitespace checks, and Godot headless smoke.
- `DojoMojo.sln` maps all Game Release configurations to Debug.
- Godot bootstrap is pinned and checksum-verified but Windows-specific.
- The only tracked binary-like asset is the roughly 2.8 MiB modular-character
  reference PNG.
- Godot imports and .NET outputs are already ignored.

## Selected approach

Use existing scripts as responsibility boundaries and keep
`scripts/verify.ps1` as the complete local entry point. Make checks
fixture-testable where DD-013 claims a custom protection. CI composes those same
scripts rather than reimplementing policy in YAML.

Start on Windows because it is the current supported bootstrap and desktop
target. Split remote evidence into code/repository verification, Godot smoke,
cheap documentation consistency, and scheduled dependency scanning. One stable
aggregate job reports the code/Godot result. Add Linux only through a later
assessed change.

Apply LFS prospectively through `.gitattributes`; the user-owned staging
handoff converts the existing PNG into a pointer in the new commit. Do not run
`git lfs migrate` or rewrite old commits.

## Alternatives rejected or deferred

- **Copy Pulsar's workflows:** rejected; its web, Flutter, database, PR,
  `develop`, coverage, and deployment assumptions do not apply.
- **One opaque CI script only:** rejected; it would hide which responsibility
  failed and make later required checks difficult to isolate.
- **Many speculative jobs now:** rejected; integration, controller, exported
  build, playtest, performance, and platform jobs arrive with real consumers.
- **Ubuntu-first CI:** deferred until Godot bootstrap and smoke are validated
  cross-platform.
- **Coverage percentage gate now:** deferred until representative gameplay
  establishes a meaningful baseline; report production may begin earlier.
- **Automatic CD/Steam upload:** rejected without a distributable format,
  release credentials, recovery procedure, and release-specific user approval.
- **LFS history migration:** rejected; prospective conversion prevents new
  growth without destructive history work.
- **LFS locks now:** deferred until concurrent editing of non-mergeable masters
  demonstrates the need.

## Ordered implementation

### Phase 1 — Release fidelity and script seams

1. Correct the six Godot Game Release solution mappings from Debug to Release.
2. Add a repository-policy check that parses the solution and proves every Game
   Release configuration selects and builds Release.
3. Make the check accept an explicit fixture/input path so its behaviour can be
   tested without editing tracked files.
4. Keep `verify.ps1` as the full local command and factor only real
   responsibilities: code/repository verification and Godot verification.
5. Make test output deterministic and CI-readable (TRX plus coverage collection
   where supported) without introducing a percentage threshold.
6. Preserve current strict warnings, formatting, architecture checks, decision
   validation, whitespace checks, pinned Godot discovery, and smoke marker.

Candidate artifacts:

- `DojoMojo.sln`
- `scripts/verify.ps1`
- `scripts/build.ps1`
- `scripts/test.ps1`
- `scripts/check-repository-policy.ps1`
- `scripts/test-repository-policy.ps1`

### Phase 2 — Binary and LFS controls

1. Extend `.gitattributes` with reviewed LFS patterns for raster/runtime
   images, editable art masters, 3D sources, audio, fonts, video, and justified
   binary Godot resources.
2. Keep C#, JSON, Markdown, shaders, `.godot`, `.tscn`, and `.tres` as
   normalized text.
3. Extend `.gitignore` for packaged exports and generated artifact roots,
   including `.pck`, while preserving canonical source visibility.
4. Add a fixture-testable asset guard that:
   - rejects tracked generated/export artifacts;
   - rejects non-LFS files above 5 MiB unless an explicit reviewed exception is
     recorded;
   - verifies selected extensions resolve to the expected LFS filter; and
   - invokes LFS integrity checks when run against the live repository.
5. Add concise asset-location guidance for editable masters and runtime exports;
   do not create empty production libraries.
6. Prepare a user-owned Git handoff using `git lfs install --local`, exact
   staging paths, and staged-pointer verification for the existing reference
   PNG. Do not stage or convert it through an agent-owned Git action.

Candidate artifacts:

- `.gitattributes`
- `.gitignore`
- `assets/README.md`
- `scripts/check-assets.ps1`
- `scripts/test-asset-guards.ps1`
- `docs/design/concepts/dd-009-modular-character-reference-v1.png` through the
  later user staging filter only

### Phase 3 — GitHub CI

1. Add a Windows-first code/repository job that checks out source with LFS,
   installs the exact .NET SDK selected by `global.json`, restores once, and
   runs the relevant Release verification scripts.
2. Add a Windows Godot job that uses the pinned checksum-verified bootstrap,
   performs the editor build, runs the headless smoke, and requires the success
   marker.
3. Add per-branch concurrency cancellation and explicit job timeouts.
4. Use least-privilege workflow permissions and reviewed pinned action
   revisions. Normal CI requires no production secret.
5. Upload TRX, coverage, and useful Godot/test diagnostics on failure or always
   where the artifact is small and informative.
6. Add one aggregate quality job that uses `if: always()` and fails unless
   every required upstream job succeeded. This stable job name remains the
   single summary as responsibilities grow.
7. Trigger on pushes to purpose branches and `main`, with documentation-only
   changes excluded from the expensive workflow. Do not add a PR requirement.

Candidate artifact: `.github/workflows/ci.yml`.

### Phase 4 — Documentation and dependency workflows

1. Add a cheap documentation workflow with inverse path routing for decisions,
   collaboration state, SDLC artifacts, standards, and its own guard sources.
2. Run decision validation, workflow JSON parsing, applicable route checks, and
   `git diff --check`; do not claim checks that do not exist.
3. Test any custom drift guard before trusting it, with clean and injected-fault
   fixtures.
4. Add a separate NuGet vulnerability workflow on relevant package/tool changes,
   on `main`, and weekly for advisories against unchanged dependencies.
5. Prefer machine-readable vulnerability output. If CLI exit semantics do not
   fail on findings, parse and test the result explicitly. Add no allowlist
   without a concrete finding, reason, scope, and revisit trigger.

Candidate artifacts:

- `.github/workflows/docs-consistency.yml`
- `.github/workflows/dependency-scan.yml`
- `scripts/check-docs.ps1`
- `scripts/ci/check-nuget-vulnerabilities.ps1`
- focused parser/fixture tests if custom parsing is required

### Phase 5 — Version evidence and deferred CD seam

1. Record commit SHA, CI run identity, .NET version, Godot version, and branch in
   CI diagnostics/artifacts using workflow-provided facts.
2. Do not add an application-version SSOT until a packaged artifact consumes it.
3. When packaging becomes a separately approved feature, add the application
   SemVer source, immutable tag validation, Windows/Linux artifact manifest,
   hashes, release notes, retention, and explicitly user-triggered CD.
4. Steam credentials, upload, and channel promotion remain a separate Protect
   change and cannot be inferred from this plan.

## Acceptance criteria and evidence

| Criterion | Required evidence |
| --- | --- |
| Release means Release | Real solution passes; a synthetic Debug mapping fails |
| Local verification remains authoritative | Clean Release run of the full verifier after final changes |
| Existing tests and boundaries remain intact | Tests, architecture, decisions, formatting, and whitespace checks pass |
| Godot is genuinely exercised | Headless editor build, zero exit, and required smoke marker |
| Asset policy is enforceable | Clean pass; oversized non-LFS, generated export, wrong attribute, and missing-object fixtures fail |
| LFS adoption is non-destructive | No history migration; user supplies staged-pointer and LFS-integrity evidence |
| Remote CI is fail-closed | Required jobs and aggregate pass for the exact feature SHA; custom guards have safe injected failures |
| Docs-only work is proportionate | Cheap docs workflow runs without the full game pipeline |
| Dependency scanning is continuous | Push/path and schedule definitions plus tested parsing if needed |
| No authority expansion occurred | No agent Git/settings/secret/release/Steam mutation |
| Deferred claims remain honest | No Linux/Deck, package, threshold, CD, or Steam PASS is claimed |

## Review and validation

Codex performs implementation self-checks and a final read-only review against
KISS, YAGNI, SSOT, DRY, SOLID, dependency direction, and testability. The user
performs the independent Protect and final repository/Git review. Claude may be
requested but is not a gate requirement.

Validate after the final implementation or simplification edit:

1. all custom guard fixture suites, including negative controls;
2. `scripts/verify.ps1 -Configuration Release`;
3. decision and workflow-state validation;
4. LFS attribute, integrity, size, and generated-file checks;
5. workflow structure and local-command parity;
6. remote GitHub Actions on the exact user-pushed feature SHA; and
7. final staged-scope and clean-worktree evidence in the user Git handoff.

Evaluate is NOT APPLICABLE because this foundation is not player-facing. Future
controller, visual, performance, and playtest workflows carry their own
Evaluate gates.

## Rollback and recovery

- Every tracked implementation change is revertible through a later
  user-authorised commit.
- Workflow failure before publication leaves `main` unchanged.
- A broken workflow on `main` pauses integration and is fixed or reverted by
  user decision.
- LFS is prospective. Reverting attributes or the conversion commit restores
  the prior tree without rewriting history; the original PNG remains in earlier
  history.
- No repository settings, tags, releases, secrets, Steam channels, or remote
  history are mutated by Create.
- Temporary fixtures and downloaded tools remain under verified ignored
  locations and are removed or left ignored according to their owning script.

## Reassessment and stop conditions

Return to Assess/Route before continuing if work requires history rewriting,
automatic publication, production secrets, GitHub repository-setting mutation,
a new permanent branch, cross-platform CI now, a new package/dependency, a
coverage threshold without representative evidence, changes to DD-011
architecture/persistence, or agent Git authority.

Stop Create immediately for unexpected user-owned worktree changes, overlapping
write ownership, an LFS conversion affecting unapproved files, a missing
rollback path, a guard that cannot be proven red, or CI evidence from a SHA
different from the candidate.

## Completion and next gate

Phases 1–4 and current Phase 5 diagnostics are implemented and self-checked.
Release mappings are truthful and fixture-tested; local verification is split
without duplicating policy; TRX and Cobertura evidence is deterministic; LFS,
asset, documentation, exact-SHA, and vulnerability guards have positive and
negative controls; and three Windows-first workflows use immutable action SHAs.
Deferred CD remains explicitly absent.

The complete non-strict local Release verifier passes, including 12 Core tests,
live LFS fsck, architecture and decision checks, the Godot editor build, and the
headless smoke marker. Strict indexed-pointer validation intentionally fails on
the legacy reference PNG until the user performs the planned prospective staging
conversion; CI and the final staging check both require strict mode.

Remote Validate failed on the first published feature SHA because successful
negative-control runners leaked an expected child exit code under PowerShell 7.
The user-approved six-line correction passed affected Review, repeat local
Validate, and all required remote jobs on exact SHA `cfa4fe8`. Evaluate is NOT
APPLICABLE because the candidate has no player-facing consequence. The user
then integrated feature evidence SHA `c441cae6` into `main`; every exact-SHA
post-integration workflow and the final strict local verifier passed. Integrate
is **INTEGRATED** and Learn records **PROMOTE** to Provisional. No tag, release,
setting change, Steam action, or continuing Git authority is granted to an
agent.

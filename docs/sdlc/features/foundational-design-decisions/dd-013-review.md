# DD-013 Repository Workflow Review

- **Date:** 2026-08-17
- **Route:** Protect / Broad
- **Gate outcome:** PASS — correction approved by the user on 2026-08-17
- **Implementer/self-reviewer:** Codex
- **Independent Protect reviewer:** User
- **Claude review:** Optional and not requested

## Candidate inspected

The candidate implements only the approved DD-013 repository infrastructure:

- truthful Game Release solution mappings and a fixture-tested policy guard;
- one full local verifier composed from code/repository and Godot seams;
- deterministic TRX and Cobertura production with no percentage threshold;
- prospective LFS attributes, generated-output exclusions, asset guidance, live
  integrity checks, and strict indexed-pointer validation;
- Windows code/Godot CI with one aggregate gate, cheap docs consistency, and a
  scheduled/path-routed NuGet advisory scan;
- exact-SHA/tool diagnostics and immutable official action revisions; and
- no CD, Steam, secret, repository-setting, history-rewrite, or Git-publication
  action.

## Self-check evidence

- Full `scripts/verify.ps1 -Configuration Release`: PASS.
- Release build: PASS, zero warnings and zero errors.
- Core tests: 12/12 PASS with deterministic TRX and Cobertura artifacts.
- Repository policy: one positive and two negative fixtures PASS.
- Asset policy: one positive and five negative fixtures PASS; live `git lfs
  fsck` PASS over 129 tracked paths.
- Documentation policy: one positive and two negative fixtures PASS; both
  workflow-state schema generations validate.
- Exact-SHA diagnostics: one positive and one mismatch fixture PASS.
- NuGet parser: one positive and two negative fixtures PASS; live scan reports
  three projects and no findings.
- Architecture, decision-register, formatting, and whitespace checks: PASS.
- Godot 4.7.1 .NET editor build and headless `DOJO_FOUNDATION_SMOKE_OK`: PASS.
- Three workflow files parse as YAML.

## Findings and dispositions

1. **Material — mutable action tags contradicted Protect pinning.** Fixed by
   resolving the reviewed official releases and pinning their immutable SHAs.
2. **Blocker — attributes plus `git lfs fsck` could pass an ordinary indexed
   blob.** Fixed with strict index-pointer inspection, a negative fixture, and
   mandatory strict mode in CI and the final user staging check.
3. **Material — DD-013 still described one monolithic CI job and the now-fixed
   Debug mapping as current.** Fixed to describe the implemented responsibility
   split and distinguish planning-time evidence from current state.

The simplification pass retained five small policy boundaries because each owns
a distinct failure mode. It removed no guard: combining them would make CI less
diagnostic and couple cheap docs/advisory checks to the game toolchain. No
speculative application-version or CD framework was added.

## Known limitations and next evidence

- Remote GitHub Actions have not run because the user has not published this
  branch. No remote PASS is claimed.
- The existing reference PNG remains an ordinary index blob until the user
  stages the prospective LFS conversion. This is expected now; strict validation
  must pass before commit.
- Branch protection, required-check settings, secrets, releases, Linux/Deck CI,
  packaging, and Steam upload remain deliberately absent.

The user approved the independent Protect review on 2026-08-17. The reviewed
candidate therefore advances unchanged to Validate and the precise user-owned
staging/LFS verification handoff. No implementation correction was requested.

## Correction review candidate

Remote Validate later exposed one cross-shell exit-contract defect. The user
approved the bounded correction, which adds only a final explicit `exit 0` to
six executable checks after their positive/negative assertions, cleanup, and
PASS output succeed. No workflow, policy, dependency, or production code
changed. Each corrected script passes locally and reports process exit 0.
The complete strict Release verifier also exited 0 in 71.8 seconds: zero build
warnings/errors, 12/12 tests, every fixture/architecture/docs/decision/LFS
check, Godot 4.7.1 .NET build, and `DOJO_FOUNDATION_SMOKE_OK` passed. The
executable diff is exactly six added `exit 0` lines and no removals.

Codex self-review confirms that the success exit is unreachable after a thrown
assertion and therefore does not convert a real fixture/check failure into
success. The remaining compatibility question is PowerShell 7 behaviour, which
requires a new remote run after the user independently reviews this exact
six-line candidate.

The user approved this affected Review on 2026-08-17 without requesting another
correction. The unchanged six-line executable candidate advances to Validate.

# DD-013 Repository Workflow Integration Manifest

- **Date prepared:** 2026-08-17
- **Lane / Scale:** Protect / Broad
- **Outcome:** INTEGRATED
- **Validated executable candidate:**
  `cfa4fe8a58b6372f35f53baf47e9dc6fd1a6e4f0`
- **Feature evidence / canonical integration SHA:**
  `c441cae6c6dff241ccc4493f8d9b049472760432`
- **Source branch:** `design/dd-013-repository-workflow`
- **Destination:** `main`
- **Recorded main base:**
  `92e5e0679951355e9717693c122cb7f11c00da65`
- **Publication/integration owner:** User

## Gate package

- Review PASS, including independent user review and the affected correction
  review.
- Validate PASS, preserving the first failed SHA and the successful correction
  SHA with local, LFS, PowerShell 7, dependency, Release, Godot, diagnostics,
  and aggregate evidence.
- Evaluate NOT APPLICABLE for the non-player-facing repository infrastructure.
- Candidate inventory is the complete branch delta from the recorded main base,
  including solution fidelity, workflows, LFS/asset policy, scripts and negative
  controls, decision/SDLC records, and the reference PNG pointer/source object.
- No new product dependency, secret, release, Steam mutation, schema migration,
  package output, or generated artifact is included.

## Proven canonical outcome

The user committed the final evidence records, confirmed their feature-branch
documentation workflow, fast-forwarded `main`, and pushed canonical SHA
`c441cae6c6dff241ccc4493f8d9b049472760432`. Local `main`, remote `main`,
and the source branch then matched that SHA with a clean worktree.

All post-integration workflows passed on the exact canonical SHA:

- [Release/Godot quality run 32010999228](https://github.com/Frax0r/DojoMojo/actions/runs/32010999228),
  including code/repository verification, Godot build/headless smoke, evidence
  uploads, and the aggregate quality gate;
- [Docs consistency run 32010999273](https://github.com/Frax0r/DojoMojo/actions/runs/32010999273); and
- [NuGet dependency run 32010999285](https://github.com/Frax0r/DojoMojo/actions/runs/32010999285).

Codex then reran the complete strict local Release verifier against integrated
`main`. It exited 0 in 73.2 seconds with zero build warnings/errors, 12/12
tests, every repository/asset/docs/diagnostics/architecture/decision guard,
`git lfs fsck`, Godot 4.7.1 .NET build, and
`DOJO_FOUNDATION_SMOKE_OK` passing. This proves **INTEGRATED** rather than
inferring it from the handoff.

## Integration order and controls

1. Commit and push these final evidence/manifests on the feature branch; require
   the applicable docs workflow to pass on that exact evidence SHA.
2. Confirm remote `main` still equals the recorded base and the local worktree
   is clean.
3. Fast-forward local `main` to the exact feature evidence SHA; no merge commit,
   rebase, force push, history rewrite, or PR is required.
4. Push `main` and require every workflow triggered by the complete integrated
   range to pass on the exact canonical SHA.
5. Codex verifies local/remote `main`, clean state, run conclusions, and retained
   LFS pointer integrity before recording INTEGRATED.

All five controls completed successfully. The remaining Learn record is a
documentation-only closure checkpoint; it does not alter the integrated
implementation candidate.

If the base drifted, a workflow failed, the path inventory changed, or a
fast-forward is impossible, stop without force or ad-hoc repair and return the
real state to Codex. Rollback after integration is a new user-authorised revert
of the exact integrated commits; published history is never rewritten.

## Residual limitations

Linux/Steam Deck CI, packaging, deployment, Steam upload, repository branch
protection/settings, coverage thresholds, signing, and production secrets remain
outside this candidate. The remote Godot job takes roughly eleven minutes but
passes inside its explicit 20-minute cap; optimisation is a separate intake,
not an integration blocker.

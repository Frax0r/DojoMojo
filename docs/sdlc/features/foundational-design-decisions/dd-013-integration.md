# DD-013 Repository Workflow Integration Manifest

- **Date prepared:** 2026-08-17
- **Lane / Scale:** Protect / Broad
- **Outcome:** READY
- **Validated executable candidate:**
  `cfa4fe8a58b6372f35f53baf47e9dc6fd1a6e4f0`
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

# DD-013 Repository Workflow Learning Record

- **Date:** 2026-08-17
- **Lane / Scale:** Protect / Broad
- **Integrate outcome:** INTEGRATED at
  `c441cae6c6dff241ccc4493f8d9b049472760432`
- **Overall disposition:** PROMOTE to Provisional
- **Learning owner:** Codex
- **Product and publication authority:** User

## Expected and actual outcome

The plan expected one trustworthy local Release entry point, Windows-first
exact-SHA CI, proportionate documentation and dependency jobs, prospective LFS
controls, truthful version diagnostics, and user-only publication. The
integrated implementation provides each of those within the approved scope.

The first remote run also exposed a material unpredicted cross-shell failure:
successful negative-control scripts retained an expected child process exit
code under PowerShell 7. The failure was preserved, diagnosed, corrected in six
bounded success paths, independently reviewed by the user, and falsified by a
second exact-SHA remote run. The correction and the complete package then passed
again after integration on canonical `main`.

## Evidence and interpretation

Observed facts are recorded in `dd-013-validation.md` and
`dd-013-integration.md`: strict local Release verification passed before and
after integration; 12/12 Core tests and every custom positive/negative guard
passed; the LFS pointer and object passed integrity checks; Release/Godot,
documentation, dependency, and aggregate jobs passed on the exact canonical
SHA; local and remote `main` matched with a clean worktree.

These facts support the repository-policy, fail-closed CI, prospective asset
control, exact-SHA evidence, and user-owned publication hypotheses. They also
support keeping the correction rather than treating the initial failure as
environmental noise. The evidence does not establish Linux or Steam Deck CI,
packaging, deployment, Steam upload, signing, coverage thresholds, branch
protection, or long-term workflow ergonomics.

The result generalises to this Windows-first Godot 4.7.1 .NET / .NET 10 GitHub
Actions repository shape. It is one substantial Protect exercise, not proof
for every future runner, platform, asset scale, or release workflow.

## Disposition and durable consequences

**PROMOTE:** retain the integrated implementation and promote DD-013 from
Exploring to **Provisional**. The policy is sufficiently evidenced to govern
current development, while its deferred platform/release claims and
representative-use triggers prevent an Accepted claim.

The failed first run remains durable regression evidence. Explicit successful
script exits, fixture-backed guards, exact-SHA diagnostics, and separate cheap
documentation/dependency workflows remain canonical because they prevent or
localise failures actually observed during this work.

No temporary production artifact was created. Generated test, coverage, build,
Godot-import, and downloaded-tool outputs remain ignored. The versioned PNG is
an intentional LFS source object, not a disposable artifact.

## Owned follow-ups

1. **Representative workflow use — DD-013 evidence trigger, Codex/user:** use
   the policy on the first gameplay vertical slice and later routine Small or
   Bounded work. Reassess only if friction, false greens, drift, or authority
   ambiguity appears; this does not block current development.
2. **Cross-platform CI — separate assessed intake, Codex/user:** route Windows,
   Linux, Proton, and physical Steam Deck evidence with the platform/package
   consumer. DD-010 retains player-platform evidence; DD-013 retains repository
   mechanics.
3. **Packaging/CD/Steam — future Protect intake, user-owned publication:** do
   not create it until a real versioned package, credentials, recovery plan,
   and explicit release authority exist.
4. **Purpose-branch cleanup — immediate Git handoff, user:** after this
   documentation-only closure is published and its docs workflow passes,
   verify ancestry and delete the integrated local and remote DD-013 branch.

No other correction or feature is silently added to DD-013. The next coding
work begins as a separately assessed feature intake.

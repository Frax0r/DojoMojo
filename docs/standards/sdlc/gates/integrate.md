# Integrate Gate

Canonical operational contract extracted from DD-012. Load this file only when Integrate is the current gate.

## Contract

Integrate decides how a reviewed, validated, and evaluated candidate or
experiment result enters canonical project state. It preserves a trustworthy
relationship between the exact candidate, its evidence, its editable sources,
and its disposition. Detailed Git, branch, CI, LFS, release, and asset-versioning
mechanics remain owned by `DD-013`.

Codex owns readiness assessment, evidence integrity, workflow recording, and the
integration handoff. The user alone owns Git publication and canonical
integration authority. Claude may optionally review the package but cannot
publish, commit, push, merge, or make the user verdict.

Production READY requires Review PASS, Validate PASS, Evaluate PASS or justified
NOT APPLICABLE, an unchanged exact candidate and inventory, Lane/Scale, resolved
or authorised findings and residual risks, required source assets/tests/schema/
migrations/documentation, dependency and licence status, compatibility and
rollback implications, target-state drift checked since planning, and no open
blocker. Explore may instead preserve an explicit negative result as EVIDENCE
ONLY or DISCARDED when its checks, limitations, and non-production disposition
are recorded; failed experimental material cannot be promoted. Any material
candidate or target change invalidates the affected gates and returns for
proportionate Review, Validate, and Evaluate.

The integration manifest records candidate identity and destination, exact
artifact inventory and required ordering, all gate outcomes and evidence,
approved deviations/residual risks, dependencies/licences, schema/version/
migration and rollback implications, source-to-generated relationships,
follow-ups, publication authority, post-integration checks, and the Learn
handoff.

The candidate is complete and coherent: code, scenes, content, editable assets,
tests, schema/migrations, and documentation travel together when required;
stable identifiers and metadata remain intact; generated artifacts have their
authoritative sources; and no secrets, machine-local paths, debug/mock state,
test-only assets, unrelated work, or required ignored/untracked files are hidden
from the inventory.

Lane changes the disposition:

- **Explore** integrates evidence and learning only, then creates a separately
  assessed Deliver or Protect intake if promotion is warranted; an experimental
  artifact never becomes production merely because it worked.
- **Deliver** hands the complete production candidate and evidence to the user
  for canonical integration.
- **Protect** additionally proves required atomicity/order, compatibility,
  recovery/rollback, independent challenge, and explicit residual-risk
  acceptance.

If any integration or post-integration step partially fails, stop, preserve the
real evidence and resulting state, do not claim success, and follow the recovery
contract selected by Plan/Protect. The precise version-control recovery
mechanism is deferred to `DD-013`; this gate may not invent it ad hoc.

Outcomes are **READY** (package is complete and awaits user-owned publication),
**INTEGRATED** (the user-authorised canonical change and post-checks are proven),
**EVIDENCE ONLY** (Explore learning retained without production promotion),
**DISCARDED**, **RETURN** (named earlier gate must change), or **BLOCKED**. READY
is not completion and no agent may infer INTEGRATED from a handoff or command
proposal.

After user-owned integration, verify the actual canonical state and rerun the
proportionate integrated-state build, unit, integration, end-to-end, automated
playtest/simulation, packaging, or smoke checks selected by risk. Update workflow
state only from that evidence. Integration does not itself accept a design
decision, release the game, close deferred evidence, or absorb follow-up work;
those dispositions remain explicit and separately authorised.

Integrate exits to Learn only with one explicit outcome, preserved evidence, a
known canonical/non-canonical disposition for every artifact, post-integration
results where applicable, and follow-up ownership. EVIDENCE ONLY, DISCARDED,
RETURN, and BLOCKED remain legitimate learning inputs rather than false success.


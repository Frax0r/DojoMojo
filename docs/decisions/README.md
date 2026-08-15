# Design Decision System

This directory is the authoritative status source for foundational product and
development decisions. Design documents express intent and options; they do not
silently change a decision's status.

## Authority

- The user chooses product direction and may override any prior outcome.
- Codex records status transitions and integrated rulings.
- Claude may propose, challenge, or review, but does not transition status.
- `REGISTER.md` and the matching record must agree before a transition is valid.

## Statuses

`Open`, `Exploring`, `Provisional`, `Accepted`, `Deferred`, `Rejected`, and
`Superseded` are the only valid values. At most one foundational topic may be
`Exploring` at a time. A discussion does not activate a topic; Codex must record
the transition in both places after the user selects it.

## Lifecycle

1. Select one Open topic with the user.
2. Change only that topic to Exploring in the register and record.
3. Capture alternatives, evidence, assumptions, trade-offs, and a discriminating
   prototype or playtest where useful.
4. Record the user's conclusion and rationale.
5. Update affected documents and downstream work explicitly.
6. Run `powershell -File docs/decisions/validate.ps1` before another topic is
   activated.

Provisional decisions require validation and a revisit trigger. Accepted
decisions remain authoritative until deliberately Superseded. Rejected options
remain recorded so later sessions do not repeat settled debate.

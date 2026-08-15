---
name: design-topic
description: Explore one foundational design-decision topic and draft its record — restating the question, routing to affected documents, capturing alternatives and their costs, and proposing the cheapest discriminating prototype or playtest. Produces a draft record for the user to decide and Codex to record. Never sets a status, marks anything Accepted, closes a topic, or activates the next one.
---

# `/design-topic <topic>`

Explore **one** foundational decision topic properly and leave behind a record
the user can decide from.

You are not deciding anything. **The user decides; Codex records; you
structure the thinking and surface what is actually at stake.**

## Before you start

1. Read `.claude/rules/decision-discipline.md`.
2. Read `docs/decisions/REGISTER.md` and the topic's
   `docs/decisions/records/DD-NNN.md`. For the discussion protocol and record
   fields, read
   `docs/sdlc/features/foundational-design-decisions/requirement.md`
   (protocol at `:126-151`, record fields at `:154-166`).
3. Check `.ai-collaboration/STATE.md` and the workflow state for a
   Codex-recorded activation. **Only one topic is active at a time.** If a
   different topic is active, say so and stop. If **no** topic has been
   activated, you may still explore and draft — but the record's status stays
   `Open`, and you say plainly that activation is Codex's to record.
4. Route through `.claude/context/DESIGN-INDEX.md` to the affected documents.
   Read those. Not the whole pack.

## Produce

Draft the record with **every** field from `requirement.md:154-166`:

1. **ID and title** — `DD-NNN` if Codex has assigned one; otherwise write
   `DD-TBD` and say the ID is Codex's to assign. Never invent a number.
2. **State and date** — **copy the canonical current status; never infer one.**
   Take it from `docs/decisions/REGISTER.md` and the topic's
   `docs/decisions/records/DD-NNN.md`, or from an explicit Codex-recorded
   activation in workflow state or the channel. **All fourteen topics are
   currently `Open`; none is `Exploring`.** Discussing a topic does **not** make
   it `Exploring`: only a Codex-recorded activation does.

   You may additionally record a clearly-labelled **`Proposed next status`**
   line, or quote user direction verbatim. You may not infer, enact, or imply a
   transition — including by writing the new status in the state field and
   calling it "recording what it is".
3. **Question and context** — restate the central question in one sentence, and
   name every document the answer would change.
4. **Desired outcome** — the player experience or development outcome being
   aimed at, before any solution is considered.
5. **Alternatives** — at least three where the space allows. Capture credible
   **combinations**; a false binary is a failure of this step
   (`requirement.md:131-132`). Include the option of not doing it.
6. **Per alternative** — advantages, costs, risks, dependencies, unknowns. Costs
   include content and art production, not just code.
7. **Evidence or assumptions** — label each. Cite `path:line` for repository
   claims or mark `UNVERIFIED`.
8. **Decision and rationale** — leave empty unless the user has stated one.
9. **Consequences and trade-offs** — what this forecloses.
10. **Validation** — the cheapest experiment that would **discriminate between
    the alternatives**, not merely demonstrate one (`requirement.md:135-136`).
    If the honest answer is "only a playtest settles this", say that.
11. **Revisit trigger** — the observation that should reopen it.
12. **Affected documents and downstream work.**

## Where it goes

Write drafts under `.ai-collaboration/proposals/`. **Never create
`.claude/plans/`.** Shared feature artifacts live at
`docs/sdlc/features/{slug}/` and decision records at
`docs/decisions/records/`; write there only when explicitly assigned, and never
to `workflow-state.json`, which is Codex-written.

## MUST NOT

- Set, advance, or invent a status. Not in the draft, not in the channel, not
  in memory. Copying the canonical status is required; **writing any other
  value into the state field is enacting a transition**, however it is worded.
- Mark anything `Accepted` — that needs explicit user language.
- Close the topic or activate the next one.
- Present a recommendation as a conclusion. Recommend, then show the cost of
  being wrong.
- Quietly drop an alternative you dislike. Record it with its rationale.
- Resolve a *different* open topic in passing.
- Treat a design-document sentence as settled input.

## Finish by

Naming what is still unresolved, what evidence would resolve it, and who owns
the next step. Then hand off with `/channel-post` if Codex or the user is
waiting on it.

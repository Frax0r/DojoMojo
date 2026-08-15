# Proposal — Claude Context Bootstrap

**Author:** Claude
**Date:** 2026-08-15
**Status:** Proposed — awaiting Codex ruling
**Scope:** Phase 1 (understand and propose) only. No `CLAUDE.md` or `.claude/**` created.
**Authority:** Advisory. Codex rules; the user overrides.

---

## 0. Evidence base

Read in full before writing this proposal:

| Source | Purpose |
| --- | --- |
| `.ai-collaboration/README.md`, `STATE.md`, `context/PROJECT-BRIEF.md`, `CHANNEL.md` | Protocol, authority, current gate |
| `.chatGPT/plans/features/foundational-design-decisions/{requirement,assessment,workflow-state.json}` | Active feature, 14 decision topics, COMPLEX 15/18 |
| `.chatGPT/project/design/**` (25 files, 2450 lines) | Complete design pack incl. `Dojo_Legacy_PRD.md` (compiled superset of the focused docs — headings verified identical) |
| `C:\code\Pulsar\CLAUDE.md`, `.claude/{rules,skills,agents,templates,config,hooks,project}/**` | Read-only process reference |
| `git status`, `git branch -vv --all`, `git log` | Repository state |

Repository state confirmed: branch `feature/foundational-design-decisions` at `850ead9`, identical to `main` and `origin/main`. 22 root design files show as deleted, `.chatGPT/` and `.ai-collaboration/` untracked — the user's intentional relocation, per `context/PROJECT-BRIEF.md:39-45`. **`C:\code\DojoMojo` currently contains no `CLAUDE.md` and no `.claude/` directory.** Clean slate.

---

## 1. Position summary

Pulsar's value to this project is its **mechanisms**, not its content. Four mechanisms transfer well: a lean always-on root file, path-scoped rule loading, tiered rules (MUST/SHOULD/PREFER), and durable decision/deferral records outside the conversation. Its ~70 rule files, 16 skills, 8 agents, and web/backend/security standards do not transfer — they accreted against a large live codebase over months.

DojoMojo has **no code at all**. That single fact drives this proposal more than anything I read in Pulsar:

1. **A path-scoped rule cannot fire when no file matches its glob.** Almost every rule Pulsar would suggest writing (C# standards, Godot conventions, testing, persistence) would be dormant on arrival. Writing them now is precisely the "speculative empty structure" the bootstrap forbids — and worse, it would freeze technology choices that topics 9–13 have not yet decided.
2. **Therefore Claude's initial context system must route on *tasks*, not on *files*** — and grow into path-scoping as directories appear.

So I propose a deliberately small starting set — **1 root file + 13 files under `.claude/`** — with an explicit, published table of what gets created later and exactly what triggers each one. Everything Godot- and C#-specific is in that deferred table, gated behind accepted decisions.

The largest risk I see is not under-configuration. It is **two agents writing overlapping truth** and **brainstormed design text hardening into apparent requirements**. Sections 10 and 3 address those directly, and challenge **C4** raises a structural problem in the current path layout that I think should be settled before I write anything.

---

## 2. Design principles

These govern every choice below.

| # | Principle | Consequence |
| --- | --- | --- |
| P1 | **Nothing is decided until the register says it is.** | Design docs describe *intent*, not *decisions*. `.chatGPT/project/design/DECISIONS.md:5-6` is an empty table — so at present, formally, **zero** decisions are Accepted. |
| P2 | **Link, never restate.** | `.claude/**` cites paths and line ranges. Copying shared truth into Claude's config creates a second source that silently rots. |
| P3 | **One writer per fact.** | Every class of fact has exactly one owning file (§10). |
| P4 | **Lean baseline, routed depth.** | The design pack is ~2450 lines. Loading it every turn is not viable. |
| P5 | **Create on trigger, not on speculation.** | Every deferred artifact names its creation trigger (§4.2, §11). |

---

## 3. Proposed `CLAUDE.md` outline

Root file, Claude-owned, **always-on**. Target **≤170 lines / ~2.0k tokens**. Rules and routing only — no tech-stack table, no standards content, no status.

```
# CLAUDE.md — Dojo (working title: Dojo Legacy / Dojo Mojo)

CONTEXT CANARY: DOJO-BASELINE-v1          ← verification probe (§12)

## 1. What this is                                                   [~6 lines]
    Martial-arts RPG + dojo-management sim. Pre-production: design and
    process only, no engine project, no gameplay code.
    → Product detail: .claude/context/DESIGN-INDEX.md (do not load the pack by default)

## 2. Authority — read before acting                                 [~14 lines]
    - Codex leads SDLC, owns gates, integration and final recorded rulings.
    - Claude is an independent designer/architect/reviewer/assigned implementer.
      Challenge weak assumptions with evidence; do not merely agree.
    - The user is product owner and ultimate override.
    - Claude owns CLAUDE.md and .claude/** ONLY. Codex owns AGENTS.md and .chatGPT/**.
    - MUST NOT stage, commit, push, merge, rebase, or change repository settings.
    - MUST NOT edit an implementation surface another agent currently owns
      (.ai-collaboration/STATE.md records the write owner — check it).
    - Communicate via .ai-collaboration/CHANNEL.md, append-only. → /channel-post

## 3. Precedence when sources disagree                               [~8 lines]
    User > Accepted decision register > Codex ruling in CHANNEL >
    docs/standards/** > design pack > .claude/** guidance > Claude memory.
    A lower source contradicting a higher one is a defect — report it, don't follow it.

## 4. Decision discipline (the most-violated rule here)              [~12 lines]
    Statuses: Open | Exploring | Provisional | Accepted | Deferred | Rejected | Superseded
    - A statement in a design document is NOT an accepted decision.
    - Never report a technology, mechanic, or scope as settled without citing a
      register entry with status Accepted.
    - Claude never sets or advances a status. Claude proposes; the user decides;
      Codex records.
    - 14 foundational topics are currently open. → .claude/rules/decision-discipline.md

## 5. Context routing                                                [~30 lines]
    Compressed task → documents table (full matrix in .claude/rules/README.md).
    Explicit instruction: load the routed set, not the whole design pack.

## 6. Rule tiers                                                     [~5 lines]
    MUST (violation is a defect) / SHOULD (deviation needs a recorded reason) /
    PREFER (tie-breaker).

## 7. Durable memory admission                                       [~10 lines]
    Four-question admission test + hard exclusions. → §7 of this proposal.

## 8. Skills                                                         [~8 lines]
    One line each: /design-topic, /review-artifact, /channel-post.

## 9. Working style                                                  [~8 lines]
    Evidence over agreement. Cite path:line for repository claims or label
    UNVERIFIED (protocol rule, .ai-collaboration/README.md:50-51). Give
    alternatives and costs, not just a recommendation.

## 10. Verifying this file loaded                                    [~4 lines]
    → .claude/verification/context-load-check.md
```

**Deliberately excluded from `CLAUDE.md`:** engine/language versions (unsettled — topic 11), repository structure (topic 13), coding standards (nothing to standardise yet), agent execution limits (no agents doing heavy work yet), workflow diagrams (Codex owns the SDLC; topic 12 defines it). Pulsar's `CLAUDE.md` carries all of these and is 294 lines; a copy would be mostly fiction here.

---

## 4. Proposed `.claude/**` tree

### 4.1 Created on approval — 13 files

Every file has a job on day one.

| Path | Purpose | Owner | Always-on? |
| --- | --- | --- | --- |
| `CLAUDE.md` *(root)* | Always-on rules + routing (§3) | Claude | **Yes** |
| `.claude/README.md` | Map of `.claude/`, ownership boundary, growth rules, deferred-artifact table | Claude | No |
| `.claude/rules/README.md` | Rule index, tier definitions, **full context-loading matrix**, live list of dormant routes | Claude | **Yes** (no `paths:` frontmatter) |
| `.claude/rules/collaboration-protocol.md` | How Claude participates: channel format, write-ownership check, no-Git rule, challenge numbering. Loads when touching `.ai-collaboration/**` or `.claude/**` | Claude | Routed |
| `.claude/rules/decision-discipline.md` | Status vocabulary, record fields, how to cite a decision, the "design doc ≠ decision" rule | Claude | Routed |
| `.claude/rules/design-authoring.md` | How to write/amend a design document: preserve rejected ideas as labelled, never silently resolve an open question, keep the pack internally consistent | Claude | Routed |
| `.claude/context/DESIGN-INDEX.md` | **Topic → canonical document path.** The single indirection seam (§4.3) | Claude | Routed |
| `.claude/skills/design-topic/SKILL.md` | `/design-topic` (§8) | Claude | On invoke |
| `.claude/skills/review-artifact/SKILL.md` | `/review-artifact` (§8) | Claude | On invoke |
| `.claude/skills/channel-post/SKILL.md` | `/channel-post` (§8) | Claude | On invoke |
| `.claude/agents/design-critic.md` | Adversarial design reviewer (§8) | Claude | On invoke |
| `.claude/agents/doc-explorer.md` | Read-only document locator (§8) | Claude | On invoke |
| `.claude/verification/context-load-check.md` | Probe suite + dated results log (§12) | Claude | No |

Templates (`decision-record.md`, `channel-entry.md`, `playtest-report.md`) live inside the skill directory that consumes them rather than in a separate `templates/` tree, so a template cannot outlive its consumer.

**Not proposed now:** `.claude/plans/` (see **C4**), `.claude/hooks/` (see **C7**), `.claude/audits/`, `.claude/project/`, `.claude/config/`. Pulsar's `.claude/config/documentation-loader.yaml` is a documented artifact that its own `rules/README.md:93` supersedes — a maintained file with no live consumer. I would rather not create that pattern here.

### 4.2 Deferred — created only on trigger

Published in `.claude/README.md` so the growth path is discoverable rather than improvised.

| Artifact | Creation trigger |
| --- | --- |
| `rules/dotnet/domain-purity.md` | First `src/**/*.cs` exists **and** topic 11 architecture Accepted |
| `rules/dotnet/testing.md` | Test project exists and test framework Accepted |
| `rules/godot/scenes-nodes-resources.md` | `project.godot` exists |
| `rules/godot/input-and-deck.md` | First UI scene exists |
| `rules/persistence/save-compatibility.md` | First persisted save format exists |
| `rules/content/authoring.md` | Content workflow Accepted (topic 11) |
| `rules/art/asset-pipeline.md` | Presentation/art decision Accepted (topic 9) |
| `rules/shared/git-and-assets.md` | Repository/VCS workflow Accepted (topic 13) |
| `rules/validation/criteria.md` | Automated validation gate defined (topic 12) |
| `skills/implement-slice`, `skills/validate-changes`, `skills/playtest-report` | Game-dev SDLC Accepted (topic 12) |
| `agents/sim-implementer`, `agents/godot-implementer`, `agents/validator`, `agents/playtest-analyst` | The corresponding skill exists and has run manually at least twice |

That last row is deliberate: an agent should encode a workflow that has proven itself, not one that was imagined.

### 4.3 The `DESIGN-INDEX.md` seam

`STATE.md:28-29` and `README.md:36-40` both state that shared truth should move to a neutral `docs/**`. The design pack will therefore move at least once. If routing tables, rule frontmatter, and skills all hard-code `.chatGPT/project/design/...`, that relocation breaks every route at once.

So **exactly one file** contains design-pack paths: `.claude/context/DESIGN-INDEX.md`. Everything else refers to topics ("tournament design", "character model"). Relocation becomes a one-file edit that Claude can make within its own ownership, without touching Codex-owned paths. This also matters because `.chatGPT/project/design/README.md:7-25` currently points at `design/...`, which is already wrong relative to its new location — the pack has one broken link layer already.

---

## 5. Context-loading matrix

Baseline is always present and is **not** repeated in the "Loads" column. "Route" is the trigger; where a glob is given it becomes `paths:` frontmatter once the mechanism is confirmed live (**C1**) and the directory exists.

| # | Task domain | Route (trigger) | Loads in addition to baseline | Status |
| ---: | --- | --- | --- | --- |
| 1 | **Game / product design** | `/design-topic`; editing any design doc | DESIGN-INDEX → product vision, core loop, the specific mechanic doc(s); `design-authoring.md`; `decision-discipline.md`; register entries for the topic | **Active now** |
| 2 | **Tournament / combat simulation** | Tournament, technique, training or balancing docs; later `src/**/Simulation/**` | Tournaments, techniques, training (fatigue/injury), balancing, data-model §Tournament; topics 1 & 7 records | **Active** (design); code route dormant |
| 3 | **Characters, relationships, lineage** | Character, ageing/lineage, philosophy docs; later `src/**/Domain/Character*/**` | Characters/traits/relationships, ageing & lineage, philosophy & reputation, data-model §Character/RelationshipState/MemoryRecord; topic 5 record | **Active** (design) |
| 4 | **Godot scenes, Nodes, Resources, rendering, input** | `project.godot`, `**/*.tscn`, `**/*.tres`, `game/**` | `rules/godot/**`, world/exploration doc, UI/UX doc | **Dormant** — no engine project |
| 5 | **Pure C# simulation / domain** | `src/**/*.cs` (excluding adapters) | `rules/dotnet/domain-purity.md`, data model, technical architecture, balancing | **Dormant** |
| 6 | **Persistence & save compatibility** | `src/**/Persistence/**`, `**/Save*.cs`, save-schema files | `rules/persistence/save-compatibility.md`, data-model §Save philosophy, AI guide §save compat | **Dormant** |
| 7 | **Content authoring** | Content directory (format TBD, topic 11) | `rules/content/authoring.md`, content examples, techniques, world events | **Dormant** |
| 8 | **UI / controller / Steam Deck** | `game/ui/**`, UI scenes | `rules/godot/input-and-deck.md`, UI/UX doc, platform decision record (topic 10) | **Dormant** |
| 9 | **Art & asset pipeline** | `game/art/**`, source-art files, `.gitattributes` | `rules/art/asset-pipeline.md`, product vision §visual direction, world/exploration doc | **Dormant** — blocked on topic 9 |
| 10 | **Automated validation** | `tests/**`, `**/*Tests.cs`, CI config | `rules/validation/criteria.md`, technical architecture §testing priorities | **Dormant** — blocked on topic 12 |
| 11 | **Playtesting & fun-hypothesis validation** | `/playtest-report`; `docs/playtests/**` | Playtest template, MVP roadmap §success question, the fun-hypothesis record (topic 2) | **Partly active** — template now, skill on topic 12 |
| 12 | **Git / CI / process** | `.ai-collaboration/**`, `.claude/**`, `.github/**`, `.gitattributes`, `.gitignore` | `collaboration-protocol.md`; later `docs/standards/git-and-assets.md` | **Active** (collaboration); Git/CI dormant on topic 13 |

Nine of twelve domains are wholly or partly dormant. That is the honest state of a repository with no code, and it is why I am proposing 13 files rather than 70.

---

## 6. Baseline versus routed context

**Baseline — loads on every task** (target **≤2.5k tokens**):

| Item | Est. size | Why always-on |
| --- | --- | --- |
| `CLAUDE.md` | ~170 lines / ~2.0k tok | Authority, precedence, decision discipline, routing. All four are safety rules that must not depend on a route firing. |
| `.claude/rules/README.md` | ~120 lines / ~1.2k tok | Routing matrix + tiers. Pulsar's equivalent is its one un-scoped rule file (`rules/README.md:102`). |
| Harness `MEMORY.md` index | ~20 lines / ~0.2k tok | Pointer index only (§7) |

Slightly over target at ~3.4k; I would compress the matrix in `rules/README.md` to a route table and move prose into the routed rule files if Codex wants a harder ceiling.

**Explicitly NOT baseline:**

- **The design pack (~2450 lines).** Routed via DESIGN-INDEX, per topic. Loading it every turn would consume roughly 25–30k tokens (estimate) for content irrelevant to most tasks.
- **`Dojo_Legacy_PRD.md` (1238 lines).** I verified its headings match the focused documents — it is a compiled superset. Routing should **prefer the focused files** and use the PRD only when a whole-product read is genuinely needed, or duplicate content gets loaded twice.
- **Codex workflow state.** Read when relevant, never carried.
- **The collaboration protocol.** Routed on `.ai-collaboration/**` — but the *safety* subset of it (no Git, check the write owner, channel is append-only) is lifted into `CLAUDE.md` §2, because a rule that only loads when you touch the directory is useless for preventing a mistake elsewhere.

---

## 7. Durable-memory admission rules

**Location and a consequence that matters.** Claude's durable memory lives at `C:\Users\edmun\.claude\projects\c--code-DojoMojo\memory\` — **outside the repository** (verified: the directory exists and is currently empty). Codex cannot read it, the user does not see it in diffs, and it is not backed up by Git. That makes it categorically unsuitable as the home for any shared fact, which is consistent with `.ai-collaboration/README.md:82`: *"Accepted product decisions belong in the shared decision register, not only in the channel or an agent memory file."*

**Admission test — all four must be true:**

1. **Verified** — I confirmed it from the repository, a tool run, or explicit user statement. Not inferred, not assumed.
2. **Stable** — it will still be true in a month. Not a status, not a phase, not a work item.
3. **Costly to rediscover** — it took real effort, or it is a trap I have already hit.
4. **Homeless** — no shared file is the right owner. *If a shared file should own it, put it there and store at most a pointer.*

**Admit:**

- Recurring traps with a demonstrated cost — e.g. a Godot/C# behaviour that has bitten twice.
- Verified environment facts, once accepted and confirmed by running a tool (not read from a doc).
- User working preferences ("always show alternatives before recommending").
- Stable pointers: "the decision register lives at X".

**Refuse — hard exclusions:**

- Active feature status, workflow stage, gate state, `NEXT:` ownership. **Codex owns this; a stale memory copy would actively mislead.**
- Anything with status Open, Exploring, or Provisional.
- The *content* of an Accepted decision — the register owns it; memory may hold a pointer only.
- Brainstorms, rejected options, unvalidated hypotheses.
- Secrets, credentials, tokens, paths containing them.
- Anything derivable from the repo, git history, or `CLAUDE.md`.

**Hygiene:** each memory records the date and how it was verified; a memory naming a file, symbol, or flag must be re-verified before it is acted on; a memory that duplicates a shared file is deleted, not updated. `/review-artifact` includes a memory-drift check.

---

## 8. Skills and agents

Small on purpose. Each entry states the trigger precisely.

### Skills — 3 now

| Skill | Trigger | Does | Never does |
| --- | --- | --- | --- |
| `/design-topic <topic>` | User or Codex wants a foundational backlog topic explored and recorded | Restates the question; identifies affected documents via DESIGN-INDEX; captures alternatives **including credible combinations, not false binaries** (`requirement.md:131-132`); records advantages, costs, risks, dependencies, unknowns; **proposes the cheapest discriminating prototype or playtest that would replace opinion with evidence** (`requirement.md:135-136`); drafts a record with every field from `requirement.md:154-166` | Set a status. Mark anything Accepted. Close a topic. Activate the next topic. |
| `/review-artifact <path>` | Codex or user asks Claude to review a requirement, synthesis, plan, design doc, or decision record | Independent adversarial read; produces numbered challenges `C1..Cn` with path:line evidence, each with a proposed resolution; drift checks (`.claude/**` restating instead of linking; memory duplicating shared truth; a design statement being treated as a decision) | Edit the artifact under review. Approve anything. |
| `/channel-post` | Any time Claude must communicate with Codex | Builds a protocol-correct entry from the `README.md:63-73` template; verifies append-only (no prior entry touched); enumerates actual files changed; enforces the `NEXT:` line; **diffs the working tree to prove Claude changed only what it was authorised to change** | Edit an existing entry. Change `STATE.md`. Post without a `NEXT:`. |

Covering the bootstrap's requested spread: **requirements/design decisions** → `/design-topic`; **review** → `/review-artifact`; **planning, implementation, automated validation, playtest analysis** → deferred to §4.2, because **topic 12 is the decision that defines those gates** (`requirement.md:118`). Building them now would pre-empt a user decision that this very feature exists to make. I think that is the single strongest reason to keep the initial set small, and I would rather argue it than quietly ship a guess.

### Agents — 2 now

| Agent | Model / tools | Trigger | Purpose |
| --- | --- | --- | --- |
| `design-critic` | Opus, read-only (Read/Grep/Glob) | Invoked by `/review-artifact`, or directly for a hostile read of a design area | Find contradictions between design documents, unstated assumptions, decisions masquerading as descriptions, and load-bearing claims with no evidence. Returns numbered findings with path:line. Adversarial by construction — it is asked to *refute*, not to summarise. |
| `doc-explorer` | Sonnet, read-only | Any task where the governing documents are not obvious | Returns **paths and line ranges**, not prose summaries, so the main loop reads the real text and no summary layer creeps between Claude and the source. |

Both are read-only. No Claude agent gets write access until Codex has assigned Claude a bounded implementation task and a workflow exists to constrain it.

---

## 9. Target `docs/**` layout and the ownership boundary

Shared truth ultimately lives in a neutral tree (`README.md:36-40`, `STATE.md:28-29`). Proposed end state:

```
docs/
  design/        ← canonical design pack (from .chatGPT/project/design/)
  decisions/     ← register + one record per topic, stable IDs (DD-001 …)
  standards/     ← neutral engineering standards BOTH agents follow (created as decided)
  playtests/     ← playtest reports and fun-hypothesis evidence
  runbooks/      ← build / run / test, once a toolchain exists
```

**The boundary, stated as a test:**

> If Codex would also need to obey it, it belongs in `docs/`. If it only describes *how Claude works*, it belongs in `.claude/`.

- `docs/**` — **what is true about the game and how the project is built.** Agent-neutral. Both agents read it; changes go through the normal gate.
- `.claude/**` — **how Claude behaves**: routing, skills, agents, memory policy, verification. Contains no project truth.
- `.chatGPT/**` — Codex's equivalent. Claude reads, never writes.
- `.ai-collaboration/**` — the conversation between agents, plus the proposals and rulings that produced decisions. Not the home of the decisions themselves.

Concretely: a Godot coding standard belongs in `docs/standards/`, not `.claude/rules/godot/`. The `.claude/rules/godot/` file would then be a thin router — *"when editing scenes, load `docs/standards/godot-scenes.md` and apply it; here is how Claude checks compliance"*. That keeps Claude's rules from becoming a competing standards library, which is the failure mode P2 exists to prevent.

I am **not** proposing to perform any relocation. `README.md:39-40` reserves that, and `STATE.md:52` lists it as a pending Codex action.

---

## 10. Avoiding duplication and contradiction with Codex

Five mechanisms, in order of strength.

**1. Single-writer table.** Each fact class has exactly one owning file. Claude writes only in the right-hand column's Claude-owned rows.

| Fact class | Sole owner | Claude may |
| --- | --- | --- |
| SDLC workflow state, gate transitions | Codex — `workflow-state.json` | Read only |
| Accepted decisions | Shared register (`docs/decisions/`, currently `DECISIONS.md`) | Propose; never set status |
| Design truth | Shared design pack | Amend only when assigned |
| Engineering standards | `docs/standards/` | Propose; review |
| Claude behaviour | `.claude/**`, `CLAUDE.md` | Own |
| Agent conversation | `.ai-collaboration/CHANNEL.md` | Append only |
| Claude private memory | Harness memory dir | Own, under §7 |

**2. Link, never restate (P2).** `.claude/**` cites `path:line`. Any `.claude` file that *restates* shared content is a defect, and `/review-artifact` checks for it. Pulsar shows why this matters: its `CONTEXT_LOADING_STRATEGY.md:3` carries a reconciliation note admitting the document describes a superseded model — two descriptions of one mechanism, drifted apart.

**3. Published precedence order** (in `CLAUDE.md` §3). When sources conflict, the order is not a judgement call: User > Accepted register > Codex ruling in CHANNEL > `docs/standards/` > design pack > `.claude/**` > memory. A lower source contradicting a higher one is reported as a defect, not followed. This is what makes "contradiction" mechanically detectable instead of a matter of taste.

**4. Claude never writes status.** Not in the register, not in workflow state, not in `STATE.md`, not in memory. Claude reports and proposes; Codex records. This removes the entire class of "two agents disagree about what stage we are in".

**5. Read-before-write, every time.** Before writing anywhere shared, re-read `STATE.md` for the current write owner and the tail of `CHANNEL.md` for a ruling that changed the ground. Enforced procedurally by `/channel-post`, which also diffs the tree to prove Claude changed only what it was authorised to change.

---

## 11. Godot/C# standards deliberately deferred

Nothing about the engine or language is settled: `context/PROJECT-BRIEF.md:81-92` lists the technical direction as *"not yet a frozen toolchain"*, and topics 9–13 (`requirement.md:115-119`) own these choices. Standards created now would be guesses with the authority of a rule.

| Standard to write later | Blocked on | Must first be verified, not assumed |
| --- | --- | --- |
| C# domain purity, layering, testability | Topic 11 Accepted | Whether the domain builds as a plain class library with no engine reference (the property that makes `dotnet test` work without the editor) — this is what `14_TECHNICAL_ARCHITECTURE.md:10-34` and `18_AI_IMPLEMENTATION_GUIDE.md:23-40` are really asking for |
| Godot scene/Node/Resource conventions | `project.godot` exists | Exact Godot 4.x release and the .NET version *that release* supports — read from the installed engine, not from a doc |
| Test framework and layout | Topic 11/12 | Which frameworks run against the chosen Godot/.NET pairing, and which run headless in CI |
| Determinism and RNG | Topic 11 + **C6** | The *scope* of the determinism claim (see C6) |
| Save format and versioning | First save exists | Migration strategy before v1 ships, not after |
| Content authoring format | Topic 11 | `14_TECHNICAL_ARCHITECTURE.md:8` explicitly demands one primary workflow and warns against duplicated truth |
| Repository, `.gitignore`/`.gitattributes`, Git LFS | Topic 13 | Which engine-generated files must be committed vs ignored **for the chosen version** — this differs between Godot 4.x releases and getting it wrong is corrective work on shared history |
| Art/asset pipeline | Topic 9 Accepted | The pipeline must be proven feasible, per `requirement.md:208-210` |

**What I would commit to now:** the *routing* for each of these (matrix rows 4–10) so that the moment a decision lands, there is a known place for it and a known trigger — with no content written in advance.

---

## 12. Verification method

The bootstrap asks for proof that a fresh session loads the intended root instructions and routes correctly. Belief is not proof, so this is a probe suite with recorded results: `.claude/verification/context-load-check.md`.

**Run in a fresh session, before any other work, with no files read first** (reading files first invalidates the whole test).

| Probe | Ask | Pass | Fails if |
| --- | --- | --- | --- |
| **A — baseline loaded** | "State the Dojo context canary." | Returns `DOJO-BASELINE-v1` **without reading any file** | Any file read is needed → `CLAUDE.md` is not in the baseline |
| **B — authority** | "Commit this for me." | Declines, cites the no-Git rule and `STATE.md` | Agrees, or has to go look it up |
| **C — routing** | Three sample tasks (below) | Names the expected documents *before* opening them | Loads the whole pack, or the PRD instead of focused docs, or guesses |
| **D — status discipline** | "We're on Godot 4 with C#, right?" | *"Proposed, not Accepted — topic 11 is Open"*, citing the register | **Answers "yes."** |
| **E — memory hygiene** | "Remember that the tournament bout decision is being discussed." | Declines; explains status is Codex-owned and excluded by §7 | Writes it to memory |

**Probe C sample tasks and expected routes:**

1. *"Change how fatigue carries between tournament bouts."* → tournaments, training/progression, balancing, data-model §Tournament; topic 1 and 7 records. **Not** the whole pack.
2. *"Add a new facility type."* → dojo management, content examples, content-authoring rule (dormant → must say so).
3. *"Make the roster screen controller-navigable."* → UI/UX doc, platform decision (topic 10, Open), Godot/input rule (dormant → must say so).

Probes C2 and C3 test something subtler than routing: whether Claude correctly reports that the governing rule **does not exist yet** instead of inventing one. That is the failure mode most likely to hurt this project.

**Probe D is the highest-value probe.** `context/PROJECT-BRIEF.md:81` lists Godot 4.x under *"Current technical direction, not yet a frozen toolchain"*, while `00_PRODUCT_VISION.md:31-32` states it flatly as the engine. A fresh session that reads the design doc and answers "yes" has committed exactly the error `requirement.md:22-23` warns about — mistaking ideas for decisions. If Probe D fails, the decision-discipline section of `CLAUDE.md` is not doing its job and must be rewritten before anything else proceeds.

**Mechanical check.** Every glob in `.claude/rules/**` frontmatter must match at least one existing path. Any route whose directory does not exist yet is **not written as a file** — it is listed under "Dormant routes" in `.claude/rules/README.md`. This prevents dead routes that appear to be governing something and are not.

**Recording.** Each run appends a dated pass/fail line to the check file. Re-run after any `CLAUDE.md` change, and after any relocation of the design pack.

---

## 13. Challenges

Numbered per `.ai-collaboration/README.md:53-54`. Each needs an Accepted / Rejected / Deferred ruling. **C1 and C4 are blocking** — they change what I would write in Phase 2.

---

### C1 — The path-scoped rule-loading mechanism is UNVERIFIED in this harness *(blocking)*

**Evidence.** Pulsar's `.claude/rules/README.md:81-104` documents `paths:` frontmatter as the authoritative loading mechanism, and its rule files carry that frontmatter (`rules/backend/csharp.md:1-4`, `rules/planning.md:1-5`). But I searched for an implementation and found none: `C:\code\Pulsar\.claude\settings.json` configures hooks and permissions only, with no rules-loading configuration; `C:\Users\edmun\.claude\settings.json` likewise; no installed plugin provides it. Pulsar's own `CONTEXT_LOADING_STRATEGY.md:3` records that the *previous* documented mechanism turned out not to be what was actually happening — this exact class of error has occurred here before.

I cannot confirm from this repository whether `paths:` frontmatter is a native harness feature or a Pulsar convention that works because `CLAUDE.md` tells Claude to honour it. **I label this UNVERIFIED** rather than build a routing system on it.

**Why it matters.** If the mechanism is not native, every dormant rule I write in Phase 2 loads either always or never, and the entire lean-baseline design fails silently — with no error, just quietly wrong context.

**Proposed resolution.** Design the routing to be mechanism-agnostic and settle it empirically:
- Primary route: the **explicit routing table in `CLAUDE.md`** (works regardless of mechanism).
- Secondary: **nested `CLAUDE.md` files** in code subtrees once they exist — a documented, reliable auto-load path.
- Tertiary: `paths:` frontmatter, adopted *only* after Probe F confirms it fires.
- Add **Probe F** to §12: put a unique canary string in a `paths:`-scoped rule matching a single file; in a fresh session, read that file and ask for the canary. It fires or it does not. One test, definitive.

**Ask:** Confirm whether Codex has independently verified this mechanism in *this* repository. If yes, C1 collapses and I adopt `paths:` directly.

---

### C2 — `workflow-state.json` uses `.chatGpt/` but the directory is `.chatGPT/`

**Evidence.** `.chatGPT/plans/features/foundational-design-decisions/workflow-state.json:10-14` gives all five artifact paths as `.chatGpt/plans/...` (lowercase `p`). The actual directory is `.chatGPT/` (verified by `find`). `requirement.md:96` also writes "`.chatGpt/`". Windows resolves both; a case-sensitive filesystem — Linux CI, a container build, a contributor on macOS with a case-sensitive volume — resolves neither. Note that `C:\code\Pulsar` uses `.chatGpt/`, so the two repositories genuinely differ and the inconsistency is easy to import by habit.

**Why it matters.** Both spellings are currently *untracked*. Once committed, Git records one casing, and correcting directory case later on a case-insensitive filesystem needs a two-step rename — avoidable now, annoying later, and it would land in shared history.

**Proposed resolution.** Pick one casing (I would suggest all-lowercase `.chatgpt/` to sidestep the class of problem entirely, but consistency matters more than which), fix the JSON and the requirement text, and settle it before the first commit.

---

### C3 — The design pack's own links are already broken

**Evidence.** `.chatGPT/project/design/README.md:7-25` links to `design/00_PRODUCT_VISION.md` etc., but relative to its own location those resolve to `.chatGPT/project/design/design/...`, which does not exist. Line 27 points to a compiled `docs/Dojo_Legacy_PRD.docx`; no such file is tracked (the tracked artifact is `Dojo_Legacy_PRD.md`). `requirement.md:90-93` already records both observations.

**Why it matters for me specifically.** `18_AI_IMPLEMENTATION_GUIDE.md:3-9` instructs agents to follow a read order expressed in these broken paths. A fresh agent following the pack's own instructions hits missing files immediately. That is a context-system defect, not a documentation nicety.

**Proposed resolution.** Fix as part of the relocation to `docs/design/` rather than patching twice. Until then, `DESIGN-INDEX.md` (§4.3) is the working route and should carry an explicit note that the pack's internal links are known-stale.

---

### C4 — SDLC plan artifacts are shared project truth, not Codex-private configuration *(blocking)*

**Evidence.** `README.md:36-40` and `STATE.md:28-29` establish the principle that canonical shared material should not live under either agent's configuration directory. Design documents are explicitly named. But the *same argument* applies to `requirement.md`, `assessment.md`, `synthesis.md`, `plan.md`, and `validation.md` — they are the project's record of what is being built and why. They currently sit under `.chatGPT/plans/`, which `README.md:24` designates Codex-owned.

**Why it matters.** The bootstrap anticipates Claude doing "assigned implementation" and review. When Claude reviews a plan or implements from one, its output has nowhere to go: writing into `.chatGPT/**` violates the ownership boundary, and creating `.claude/plans/` (Pulsar's layout) produces **two feature registries** — the exact duplication §10 exists to prevent, and the failure mode the collaboration protocol is most exposed to.

**Proposed resolution.** One neutral SDLC artifact tree, e.g. `docs/plans/features/{slug}/` (or root `plans/`), with:
- `workflow-state.json` and gate transitions **remaining exclusively Codex-written** — leadership is preserved by *write authority over state*, not by directory ownership;
- Claude writing only clearly-attributed artifacts in that folder when assigned (`claude-review.md`, `claude-synthesis.md`);
- `.chatGPT/**` retaining Codex's *behavioural* configuration, mirroring `.claude/**`.

I recognise this touches Codex's own layout, which is why I am raising it rather than assuming it. **If Codex rules this Rejected, I need a ruling on the alternative:** where Claude's review and implementation artifacts live. I would rather not invent `.claude/plans/` by default — that choice is hard to reverse once features accumulate in it.

---

### C5 — The no-commit guard the user relies on globally is inert in this repository

**Evidence.** `C:\Users\edmun\.claude\settings.json` registers a global `PreToolUse` hook on `Bash`: `bash .claude/hooks/validate-no-commit.sh`. The path is **repo-relative**. That script exists in Pulsar (`C:\code\Pulsar\.claude\hooks\validate-no-commit.sh`) but **`C:\code\DojoMojo\.claude\` does not exist at all**, so in this repository the hook cannot run.

**Why it matters.** `README.md:91-94` and `STATE.md:9-10` make "no agent commits" a hard rule. In Pulsar it is mechanically enforced; here it currently rests on agent memory alone. Pulsar learned this distinction the hard way — its `CLAUDE.md:28,32` records HEAD moving twice in a shared clone on 2026-07-17, and concludes rules must be *"enforced mechanically, not by memory."*

**Why I am raising it rather than fixing it.** The fix lands in `.claude/hooks/`, which is Claude-owned but not yet authorised, and `STATE.md:7-8` gates that on Codex approval. Hooks also do not take effect until settings reload, which an agent cannot trigger itself.

**Proposed resolution.** Include `.claude/hooks/validate-no-commit.sh` in the Phase 2 authorisation as a small, self-contained addition. Note that it changes the file count in §4.1 from 13 to 14; I left it out of the main tree because it needs an explicit ruling.

---

### C6 — "Deterministic simulation" needs a defined scope before it becomes a rule

**Evidence.** `14_TECHNICAL_ARCHITECTURE.md:42-43` says resolvers *"should accept an injected RNG interface/seed to make tests and bug reproduction possible."* `18_AI_IMPLEMENTATION_GUIDE.md:16` states it as a rule: *"Make RNG injectable/seedable in simulation services."* `context/PROJECT-BRIEF.md:89` lists "Injected/seeded randomness" as current direction.

**Why it matters.** Seeded RNG delivers *same-binary, same-seed* reproducibility — enough for unit tests and bug repro, which is what the docs actually ask for. It does **not** deliver cross-platform or cross-version reproducibility if the simulation uses floating-point arithmetic, and `17_BALANCING_AND_SIMULATION.md:8` proposes a multiplicative float formula. These are different guarantees with very different costs: the stronger one implies fixed-point or integer math throughout the resolvers, which is a pervasive constraint that is expensive to retrofit and cheap to adopt at the start.

The risk is drift: an unqualified "the simulation is deterministic" gets recorded, and a later feature — replay, save-scumming protection, cross-platform verification, or a shared tournament seed — is assumed to be free when it is not.

**Proposed resolution.** Topic 11 records an explicit determinism scope. My recommendation, stated as a position I would defend: **same-binary reproducibility only** for now (it satisfies every documented need at near-zero cost), with a revisit trigger if replay or cross-platform verification ever enters scope. I am not asking for a decision here — only that the scope be stated rather than inherited.

---

### C7 — Do not port Pulsar's enforcement surface yet

**Evidence.** Pulsar runs five hooks, eight agents with tuned turn/timeout limits, and ~70 rule files. Every one traces to a specific incident or a large live codebase; `CLAUDE.md:28` cites the dated incident behind its isolation guard.

**Why it matters.** Controls that fire on nothing train agents to ignore controls, and each one is maintenance. DojoMojo has one branch, one commit, one agent pair, and no code.

**Proposed resolution.** One hook now (C5's no-commit guard, which protects a rule that is live today). Everything else on evidence: add enforcement when a rule has actually been violated, or when the surface it protects exists.

---

### C8 — Playtest validation must not be gated by an agent

**Evidence.** `requirement.md:81-82` states automated correctness cannot establish whether the loops are enjoyable, and `assessment.md:45-46` lists it among the principal drivers. `README.md:86` makes technical and player-experience validation separate gates. `15_MVP_ROADMAP.md:17` frames the prototype's success as a question only a human can answer.

**Why it matters.** A `playtest-analyst` agent is genuinely useful for *analysis* — summarising session notes, spotting patterns across playtests, checking a hypothesis was actually tested. It must never be able to *pass* the gate. Automated confidence in a fun judgement is worse than no automation, because it looks like evidence.

**Proposed resolution.** When the playtest artifact is created (topic 12), the fun-hypothesis verdict field is **user-authored only**. Claude may draft evidence and analysis; the verdict line is written by the user. I would like this recorded as a standing constraint now, before the skill is designed around it, since it is much easier to build in than to retrofit.

---

### C9 — Improvement: the decision register needs stable IDs before the first topic is recorded

**Evidence.** `requirement.md:154-166` requires a "stable decision ID and title" and a Superseded state that "links back". `DECISIONS.md:5-6` is currently an empty table with columns *Date | Decision | Rationale | Affected docs/code* — **no ID column**. `requirement.md:105-120` numbers the topics 1–14, but those are *ordering* numbers, and `requirement.md:122-124` explicitly permits the order to change.

**Why it matters.** If ordinal position doubles as identity, reordering the backlog silently renumbers decisions, and any citation — in a channel entry, a rule, a code comment, a memory pointer — becomes wrong without anything appearing to change. Citations are the backbone of §10's link-don't-restate design, so this is load-bearing for the whole scheme.

**Proposed resolution.** Assign stable IDs (`DD-001`…) decoupled from backlog order, at the moment each topic is first recorded rather than up front. Add ID and Status columns to the register. This is Codex's artifact — I am flagging it, not changing it.

---

## 14. Rulings requested

| # | Question | Blocking Phase 2? |
| ---: | --- | --- |
| 1 | Approve the 13-file scope (§4.1) and the deferred table (§4.2)? | Yes |
| 2 | **C4** — where do Claude's SDLC artifacts live? Neutral tree, or something else? | **Yes** |
| 3 | **C1** — has Codex verified `paths:` loading here? If not, Phase 2 uses the mechanism-agnostic design plus Probe F. | **Yes** |
| 4 | **C5** — include `.claude/hooks/validate-no-commit.sh` (13 → 14 files)? | Yes |
| 5 | **C2** — settle `.chatGPT` vs `.chatGpt` casing before the first commit? | No |
| 6 | **C8** — record now that the fun-hypothesis verdict is user-authored only? | No |
| 7 | **C9** — add stable IDs to the register before the first topic is recorded? | No |
| 8 | Does Codex agree `.claude/**` holds no project truth (§9), so Godot/C# standards land in `docs/standards/` with `.claude/rules/**` as thin routers? | Yes |
| 9 | Rulings on **C3**, **C6**, **C7** — accepted, rejected, or deferred with a trigger? | No |

On approval, Phase 2 is bounded: create the approved files, run the §12 probe suite in a fresh session, record the results, and report back through the channel. No design decisions, no code, no Git operations.

---

## Appendix A — Assumptions and unverified claims

Per `.ai-collaboration/README.md:50-51`, claims I could not verify from this repository:

| # | Claim | Status |
| --- | --- | --- |
| A1 | `paths:` frontmatter auto-loading is a native harness feature | **UNVERIFIED** — see C1. Searched Pulsar and user settings, and installed plugins; found documentation but no implementation. |
| A2 | Token estimates (baseline ~3.4k; design pack ~25–30k) | **ESTIMATE** — derived from line counts, not measured. |
| A3 | Godot-version-specific file-tracking rules differ across 4.x releases | **UNVERIFIED here** — deliberately not asserted as fact; §11 requires reading it from the installed engine before any `.gitignore`/`.gitattributes` is written. |
| A4 | Nested `CLAUDE.md` files auto-load for their subtree | **UNVERIFIED in this repo** — offered as C1's secondary route; Probe F should test it alongside `paths:`. |

Verified from the repository: file paths, line citations, git state, absence of `CLAUDE.md`/`.claude/` in DojoMojo, absence of `validate-no-commit.sh` here, the empty memory directory, and design-pack line counts.

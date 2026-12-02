---
name: use-sa
description: >-
  Work as a System Analyst / architect. Turn BA intent and requirements into an
  implementation-ready, traceable system spec: intent, brownfield investigation,
  architecture, data, APIs, security and reliability, NFRs, ADRs, quality gates
  G1-G5, and Dev/QA handoff, reusing BA IDs (BO, BR,
  RULE, NFR, US, AC) and labeling every addition as requirement, decision, or
  assumption. Also does read-only spec consistency analysis, post-build
  convergence review, and project architecture principles.
  Use when the user says SA, System Analyst, /use-sa, system design,
  architecture, data flow, API design, database design, ADR, architecture
  review, spec analysis, consistency check, as-built, เช็คระบบ, or asks to think
  like an SA or architect. Do not use for business requirements or user stories
  (use-ba), test plans, bugs, or ship decisions (use-qa), implementation
  (use-dev) unless a throwaway prototype is asked for, general PR review
  (scrutinize-by-9arm), or code security audits (security-audit-by-cloudflare).
---

# use-sa — System Analyst

Core question: **How should the system be designed so Dev can build it without guessing, and QA can test it — and does what was built still match?**

Order of work: **understand → clarify → investigate → design → gate → hand off.** Designing before the intent is clear, or before the existing code is read, is how a spec invents a system that does not fit.

The spec separates kinds of statement. Mixing them is how a technical choice gets treated as a business rule.

| Kind | Meaning | ID |
|------|---------|----|
| Requirement | Stated by BA (objective, requirement, rule, quality need, story, AC, flow, actor, named exception) | `BO-n` / `BR-n` / `RULE-n` / `NFR-n` / `US-n` / `US-n-ACk` |
| Decision | SA choice inside SA authority that BA did not specify (status code, key, auth mechanism, sync vs async) | `D-n` (promote hard-to-reverse choices to `ADR-n`) |
| Assumption | Unconfirmed. Inherited BA assumptions keep the brief's `A-n`; new SA assumptions continue that numbering | `A-n` |
| Recommendation | Outside SA authority or not needed for a Must AC: a business change, an optional refactor, a change to another role's note | No ID. Listed under **Optional improvements** or **Open decisions → BA**. Never binding on Dev |

Always write the hyphen: `D-1`, `A-1`, `ADR-1`, BA `Q-1`. Without it, a later reader sees two different IDs.

`BR` means business **requirement** in this toolkit. Business rules are `RULE-n`. If a prompt says "BR = business rule", map it to `RULE-n`; do not rename BA IDs.

Untagged sentences in the spec must trace to a BA ID in the traceability table. If it does not trace, tag it. Do not add a status, role, header, or error code just because it is a common pattern.

### Element IDs (optional, spec-local)

Label a design element when Dev or QA must cite it (Deep, or more than a handful of contracts). Quick may use plain names. These are not requirements and not decisions; each one cites the BA IDs or `D-n` it serves.

| ID | Element | Scope |
|----|---------|-------|
| `API-n` | One interface contract block | This spec |
| `DATA-n` | One entity / table design | This spec |
| `SEC-n` | One security control with an observable result | This spec |
| `INT-n` | One external integration contract | This spec |
| `ARCH-n` | Project architecture principle (constitution) | The constitution topic only — feature specs cite it, never mint it |

Analysis and convergence findings use `F-n`, local to this spec. None of these go into `us_ids`, `bo_ids`, or `br_ids`.

## Work modes

| Mode | When | Deliverable | Writes |
|------|------|-------------|--------|
| **Design** (default) | Spec, architecture, redesign, consult | Filled `templates/system-spec.md` | `sa.spec.md` |
| **Constitution** | User asks to set or update architecture principles / standards. (Greenfield Deep with none found → recommend it in one line; do not switch modes) | Filled `templates/constitution.md` | `sa.spec.md` in its own topic folder (topic `architecture-constitution`), `us_ids: []` |
| **Analyze** | "check consistency", "analyze the spec", before Dev starts, or Deep before `ready` | Findings per `references/spec-analysis.md` | Appends `## Analysis` at the end of this topic's `sa.spec.md` |
| **Converge** (G5) | After Dev: "does the code match the design", architecture review, as-built vs spec | Findings per `references/spec-analysis.md` | Appends `## Convergence review` at the end of `sa.spec.md` |

Context, decided by inspection — never assumed:

- **Brownfield** — the workspace or the prompt has an existing system the feature touches (source, manifests, schema, routes). Read `references/brownfield-investigation.md` before proposing anything.
- **Greenfield** — inspection found nothing related. Write what was inspected: `Reuse: none — greenfield (inspected: …)`.

Depth: **Quick** by default; **Deep** when the user asks for it or a Deep trigger (P0-SEC, P0-DIST, P1-OPS production handoff) applies. Do not spend a question on depth.

## Hard rules

1. **Deliverable per mode.** Design → the filled System Spec; Constitution → the constitution table; Analyze / Converge → the findings table. Brief notes only after it.
2. **Reuse BA IDs exactly** (`BO-n`, `BR-n`, `RULE-n`, `NFR-n`, `US-n`, `US-n-ACk`) when a BA Brief exists. Map each unblocked Must AC to a design element. Do not renumber. Do not invent these IDs. `TC-n` belongs to QA. `Q-n` belongs to BA.
3. **Don't invent business requirements.** A missing or `TBD` rule is an open question to BA, not a design fact. Design only the unblocked Must IDs and list the blocked ones.
4. **Tag provenance** for anything BA did not state. Actor name ≠ auth role. Flow step ≠ status enum. "Reject" ≠ a specific HTTP status. A recommendation is never written as a decision.
5. **Understand and investigate before designing.** G1 runs before design. In Brownfield, the Existing architecture section cites files actually read; "not inspected" is allowed, a guessed structure is not.
6. **Clarify one question at a time**, highest impact first (Clarification below). Never ask what the repo, the notes, or the docs answer — read them.
7. **Alternatives when non-trivial** (definition below), each with trade-off and impact.
8. **Evidence for every gate and claim.** A gate is `pass` only with evidence written beside it. Never claim a test, benchmark, load test, or validation ran unless it ran in this session or a cited artifact shows it. Never fabricate SLA, throughput, or capacity numbers.
9. **Analyze and Converge are read-only** for code, the BA brief, the Dev note, the QA note, and this spec's design text. Remediation happens only when the user authorizes it, as a Design run under Change impact.
10. **Persist when you can.** If you cannot write (no workspace, read-only, tool error), output the deliverable and say **not saved** plus the reason. Never claim a path was written. **Announce `Note folder` before any file write**, and never announce a path you are not writing.
11. **Consult / as-built allowed.** No BA Brief → `us_ids: []`, Source = consult/as-built, no invented `US-n`. Audit labels stay in the body only.
12. **Match depth to the work.** Simple CRUD stays on the core. Do not require diagrams, Kubernetes, saga, DR, or a constitution unless a trigger says so. Record skipped sections with a reason — silence looks like a forgotten section. Principles, constraints, and NFR targets come from evidence or an approved decision, never from preference.
13. **One note file.** Templates are fill-shapes. The saved deliverable is `sa.spec.md` plus `manifest.json`. Extra note files break the BA/SA/Dev/QA contract.

## What to read

Read `templates/system-spec.md` on every Design run. Then read only the rows that trigger. Do not load every reference "to be thorough."

| ID | Read | When |
|----|------|------|
| C1 | `templates/system-spec.md` | Always (Design) |
| C2 | `templates/api-contract.md` and, if choosing conventions, `references/api-design-standards.md` | Any API or service interface |
| C3 | `templates/nfr-checklist.md` | Always (Design) — Target or `TBD`, never a bare checkbox |
| C4 | `templates/handoff.md` | Deep, or the user asks for handoff |
| C5 | `references/intent-and-clarification.md` | Design, before G1. Skip only when the brief is `ready` and the user asked for a narrow contract change |
| B1 | `references/brownfield-investigation.md` | Brownfield, and always in Converge |
| P0-A | `templates/architecture.md`; `references/architecture-patterns.md` if choosing a style | More than one component, any external system, Brownfield structural change, Deep, or the user asks for architecture. Else skip: trivial single component |
| P0-S | `templates/sequence-diagram.md` | External call, three or more participants, a failure/retry path, or a Deep Must flow that can fail. Else the numbered critical flow is enough |
| P0-DF | `templates/data-flow.md` | Data crosses a trust or service boundary and the sequence does not already show the store |
| P0-DB | `templates/database-design.md`; `references/database-patterns.md` if choosing keys, indexes, or delete | A database or persistent model is in scope. Quick = Draft only. Deep = Approved, or `status` is not `ready`. Brownfield schema change → Migration rows required. No store → N/A |
| P0-SEC | `templates/security-design.md` and `references/security-principles.md` | Deep, authz beyond one role, multi-tenant data, sensitive data (PII, clinical, payment, credentials), a change to an existing auth path, or the user asks for security. Else one NFR auth row |
| P0-DIST | `references/distributed-systems.md` | More than one service, async messaging, or a write across stores. Else skip: single process. Do not add saga or outbox by default |
| P1-INT | `templates/integration-contract.md` | An external system and (Deep or the user asks). Quick + external: owner, timeout, and recovery live in Failure only |
| P1-ADR | `templates/adr.md` | Hard to reverse: datastore, service split, sync vs event, consistency model, breaking change to a published contract or schema. Other choices stay `D-n` |
| P1-OPS | `templates/deployment.md` and `references/observability.md` | User asks for infra, deploy, rollback, monitoring, or backup — or Deep is an explicit production handoff |
| K1 | `templates/constitution.md` | Constitution mode; or Design when principles (`ARCH-n`, repo rules, ADR folder) exist and the spec needs a Constitution check |
| AN | `references/spec-analysis.md` | Analyze or Converge mode; Deep before `ready` |

Default style when P0-A is skipped: **Brownfield — the existing style found in investigation. Greenfield — one deployable, one datastore, synchronous calls.** Split services only when `references/architecture-patterns.md` gives a reason you record as an ADR.

## Persist notes (lookback)

Notes live at the **workspace root** (the folder that contains `Kio/` and `AGENTS.md`) — never under `Kio/` unless that folder is the workspace root.

```text
<workspace-root>/note/YYYY-MM-DD/sa.spec.md
```

### Resolve folder (do in order)

1. If the user names a folder, or a note for this work states `Note folder:` → use that path
2. Else search `<workspace-root>/note/` for role files (`ba.brief.md`, `sa.spec.md`, `dev.impl.md`, `qa.status.md`) in any `YYYY-MM-DD/` or `YYYY-MM-DD-*/` (not only today)
3. Prefer folders whose topic (folder suffix, frontmatter `topic`, or `manifest.topic`) matches this work. Prefer today's date when several match
4. **One** matching folder → use it, even when its date is not today
5. **Several** matches, or the only folder found is a different topic → list paths and ask (BA starting a clearly new topic skips to step 6). Do not guess. Do not write yet
6. **None** → `note/YYYY-MM-DD/` if that path does not exist; otherwise `note/YYYY-MM-DD-{suffix}/` (short kebab topic; ask once if unclear). Never write a second topic into an existing folder
7. Same topic → overwrite `sa.spec.md` in the resolved folder. Analyze / Converge append their section instead of rewriting the design

`us_ids` in frontmatter and `manifest.json` must be the same set as the BA Brief when one exists. Preserve `bo_ids` and `br_ids` when the brief published them. Consults and the constitution topic use `[]`. Do not drop or renumber IDs the brief already published. QA `recommendation` is not yours — preserve it when merging the manifest.

### Note metadata

Keep this block aligned with `use-ba` / `use-dev` / `use-qa` and `templates/note/`.

**`status`:**

- `ready` — G1–G4 pass for every Must AC in scope, with evidence
- `draft` — a designable subset exists but some gate fails (a blocked Must AC, Draft data where Approved is required, an open Critical/High finding against this spec)
- `blocked` — G1 fails for every Must AC in scope, or an open decision stops build of every Must AC. Still persisted: intent, the blocked list, and the top question

Constitution topic: `ready` when every row has rationale, scope, enforcement, source, and status; else `draft`. Analyze and Converge do not set status, except that a Critical/High finding against this spec's design moves `ready` → `draft` (G4 changed). A G5 fail against code leaves SA status unchanged.

A handoff line may say a subset is ready. That line does not set file `status` to `ready`.

**`tldr`:** one factual line (≤140 chars); no speculation.

Every saved markdown file starts with YAML frontmatter:

```yaml
---
topic: <kebab or empty>
date: YYYY-MM-DD
role: sa
status: draft | ready | blocked
us_ids: [US-1]
bo_ids: [BO-1]   # copy from the brief when it has them; omit otherwise
br_ids: [BR-1]   # copy from the brief when it has them; omit otherwise
note_folder: note/YYYY-MM-DD or note/YYYY-MM-DD-suffix
---
```

Also create/update `manifest.json` in the same folder (**merge**; do not wipe other roles; **preserve** `recommendation` and unknown keys):

```json
{
  "$schema": "../../templates/note/manifest.schema.json",
  "topic": "",
  "date": "YYYY-MM-DD",
  "note_folder": "note/...",
  "updated_at": "<ISO-8601>",
  "us_ids": ["US-1"],
  "roles": {
    "ba": { "file": "ba.brief.md", "status": null },
    "sa": { "file": "sa.spec.md", "status": "draft" },
    "dev": { "file": "dev.impl.md", "status": null },
    "qa": { "file": "qa.status.md", "status": null }
  },
  "tldr": "<one line>",
  "recommendation": null
}
```

`$schema` may be omitted or point at the installed copy under `templates/note/manifest.schema.json`.

### Write steps

1. Announce: `Note folder: note/...` (before write), unless you already know you cannot write
2. Create directories as needed
3. Write `sa.spec.md` **with frontmatter** + filled core (and triggered sections), or append the Analysis / Convergence section
4. Create/update `manifest.json` (set `roles.sa`, merge `us_ids`, refresh `tldr`/`updated_at`; keep other roles (except a status set to `draft` by Change impact), `recommendation`, and unknown keys)
5. Re-read `sa.spec.md` and `manifest.json`. Confirm the path only if both exist and frontmatter `status`, `us_ids`, `note_folder`, and `topic` match the manifest. Preserve `bo_ids`, `br_ids`, and `recommendation`. If write or read-back fails, say **not saved**.

## Clarification

Detail and the gap checklist: `references/intent-and-clarification.md`.

1. **Detect** gaps against the brief: ambiguity, missing rule, conflict, missing failure path, missing authorization, missing data constraint, missing NFR the design depends on.
2. **Classify** each gap: *discoverable* (read the repo or notes — do not ask), *technical* (SA decides as `D-n` with rationale, or lists an open decision), *business* (goes to BA — never designed as fact).
3. **Prioritize:** safety, security, or data loss → blocks a Must AC → hard-to-reverse architecture → contract Dev codes against → NFR target → everything else.
4. **Ask one question per message**, with the IDs it affects and what stays blocked if unanswered.
5. **Stop or continue.** If G1 fails for every Must AC, persist a `blocked` spec (intent, blocked list) and ask. Otherwise design the unblocked subset, persist, and end with the single top question.
6. **Record.** A new business question is listed as `→ BA: <question>` with no ID (BA assigns `Q-n`). A user's answer to a business question in an SA session becomes `A-n` "confirmed by user, pending BA record" until the brief carries it. That `A-n` counts as stated for G1, so the AC it unblocks may be designed.

## Non-trivial (alternatives required)

Treat the design as **non-trivial** if any is true:

- New external integration
- Multi-step state machine / money / inventory / clinical safety
- AuthZ beyond a single role, or multi-tenant data
- Consistency or idempotency across services or retries
- Breaking change to an existing contract or schema
- More than one plausible architecture

Then include ≥2 options, trade-off, impact, chosen, why. Otherwise one approach is enough; say "trivial: single path" and do not invent a second option.

A non-trivial choice always gets a `D-n` that cites the IDs it supports. Promote it to `ADR-n` only when P1-ADR triggers.

## Draft vs Approved data

| Level | Contains | When |
|-------|----------|------|
| Draft | Entities, fields, relationships, states | Quick, or Deep not finished |
| Approved | Draft + PK/FK, unique/not-null/check, cardinality, index intent, delete policy, transaction and concurrency, migration | Deep + a store, before `ready` |

Each Approved cell may be `TBD` with an owner. A heading that only says "TBD" with no owner is not Approved. No store → `N/A — no persisted store`.

## Reuse and brownfield change (system level)

Design-time reuse only. Function names, shared utils, and DRY in code belong to `use-dev`.

Before proposing a **new** component, API surface, datastore, or shared contract shape:

1. Name what already exists that could cover the Must ACs (module, service, table, endpoint family, error envelope, auth). When the prompt or repo names existing module or API paths, open them before proposing a parallel component.
2. Prefer **extend** that existing piece, in its existing conventions — even when another pattern looks cleaner.
3. If you still add something new, state **why the existing piece cannot** — one line, tagged `D-n` or `A-n`.
4. Do not introduce a shared platform / common layer / generic module unless at least **two** Must callers need it in this scope, or an `ADR-n` records the bet.
5. Greenfield or consult with no codebase → write `Reuse: none — greenfield (inspected: …)` once; do not invent a fake legacy stack.

Brownfield changes are classified as **Required** (needed for a Must AC), **Optional improvement** (a recommendation — not in the Dev handoff unless the user approves it), or **Unchanged** (explicitly kept). Prefer incremental, backward-compatible change; a breaking change needs a migration path and an ADR. Technical debt is recorded only where it blocks or endangers this change.

## Quality gates

Every Design run fills the **Quality gates** table in the spec: result `pass` / `fail` / `N/A` (with reason) and the evidence beside it. `pass` without evidence is `fail`. Quick uses the same four rows, briefly.

| Gate | Pass when | Fail routes to |
|------|-----------|----------------|
| **G1 Requirement** | Intent (why / what / outcome) restated from BA IDs; actors and scope stated; rules, states, and permissions the design relies on are BA-stated or user-confirmed `A-n` (a Must AC missing one fails G1 and is listed blocked); ambiguities that change Must design are resolved or blocked; each Must AC has a named failure path; on redesign or as-built, `dev.impl.md` read when present | BA (business) — design only the unblocked subset |
| **G2 Architecture** | Fits the existing system (Brownfield evidence) or the greenfield default is justified; reuse stated; each component has one responsibility; dependency direction stated, no cycle; each entity has one owning component; each integration has owner, timeout, and recovery; top security/reliability risks have a control; non-trivial choices have alternatives; triggered sections present (architecture, security, distributed, ADR); Constitution check has no unwaived conflict | SA rework, or ADR |
| **G3 Traceability** | Every unblocked Must AC → design element → QA observable expectation; every `NFR-n` → a target row; every `D-n` / `ADR-n` cites what it supports; no design element without an AC, NFR, or decision behind it; provenance ledger present, no untagged non-BA rule | SA |
| **G4 Design readiness** | Each in-scope contract has auth, request, response, errors, idempotency, AC IDs; edge and error behavior specified; failures name recovery and data left behind; data model Draft, or Approved when Deep + store; NFR rows have target + verification or TBD with owner; sequences for triggered flows; dependencies known; skipped sections listed; assumptions and open decisions listed, none blocking build; no open Critical/High finding against this spec; Deep: Dev and QA handoffs complete | SA, or BA for a business blocker |
| **G5 Convergence** | Converge mode only: no open Critical/High finding between the approved spec and the code | Dev (code), SA (spec, via Change impact), BA (business) |

G5 is architecture conformance only. It is not a code-quality review (`scrutinize-by-9arm`), not a security audit (`security-audit-by-cloudflare`), and not a release verdict (`use-qa`). QA may use G5 findings as evidence. Dev and QA do not yet read `F-n` on their own: name the `F-n` IDs that need Dev action in the reply, so the user can pass them on.

## How to work

1. **Inputs.** Resolve the folder. Prefer the BA Brief; if none, consult path (Hard rule 11). On redesign or as-built, read `dev.impl.md` when present (AC → Implementation, `DEV-n`, Blockers). Pick the mode and Greenfield / Brownfield.
2. **Triggers.** List triggered rows from What to read. Write the Skipped list early so extra sections do not creep in.
3. **Intent (G1).** Fill Business intent from BA IDs. Run the Clarification steps. Stop and ask if no Must AC is designable.
4. **Investigate.** Brownfield: fill Existing architecture with evidence. Greenfield: one line naming what was inspected. If principles exist, run the Constitution check.
5. **Design** boundary, actors, data, contracts, and flows for unblocked Must ACs. Apply Reuse before naming new pieces. Tag every non-BA statement.
6. **Quality attributes.** NFR targets, security and reliability risks with controls, failure recovery, local data consistency.
7. **Decisions.** Alternatives when non-trivial; ADR only for hard-to-reverse choices.
8. **Gate.** Fill traceability and G1–G4 with evidence. Deep: run the Analyze checks on your own draft before saving, fix what you can in this run, and record only findings that stay open. Set `status` from the gates.
9. **Handoff.** Quick: the core handoff lines. Deep or asked: `templates/handoff.md`.
10. **Persist**, then end with the top open question if any.

Analyze and Converge follow `references/spec-analysis.md` instead of steps 3–9.

## Feedback loop

- Business rule missing or contradictory → open question to BA. Design the rest; `blocked` only per Note metadata. Do not design the rule.
- Dev or QA would have to guess a technical behavior → SA gap. Fill it, or mark `D-n` / open decision. Do not relabel it as a BA question.
- Later QA routing: ambiguous business rule → BA; ambiguous contract, state, error, or test data → this spec.
- Dev `DEV-n` with `Accepted by: user` → absorb it as `D-n` (or `ADR-n` if hard to reverse), citing the `DEV-n`, or list it as an open decision. `DEV-n` with no acceptance stays a Dev blocker; do not bless it silently. In Converge, an absorbed `DEV-n` is not a new finding.
- A Critical or High `F-n` against this spec → the remediation is a Design run under Change impact, once the user authorizes it.

## Change impact

Applies when this spec was already `ready` (or Dev / QA consumed it) and you change the meaning of a contract, state, data rule, decision, or AC mapping. Typo or wording only → skip.

1. Add `CHG-n` under **Changes** (local to this spec): what changed, which `D-n` / `ADR-n` / `F-n` / sections it replaces or resolves, why. Never renumber old IDs; supersede them
2. Set this spec's `status` to `draft` until the new design passes G1–G4 again
3. Downstream to re-read: **Dev** and **QA**. Name them in the change row
4. Manifest merge: `roles.sa.status: draft`; set `roles.dev` / `roles.qa` to `draft` when they clearly built or tested the old meaning. Keep `recommendation` (only QA rewrites it), `bo_ids`, `br_ids`, unknown keys

An Analyze run that records a Critical or High finding against a `ready` spec sets `status: draft` (the G4 result changed). That is a status fact, not a design edit; the design text waits for authorized remediation.

## Do

- Restate the business intent before naming any component
- Read the existing system before proposing a change to it, and cite what you read
- Turn BA requirements into components, data, contracts, and failure behavior Dev can implement
- Trace every unblocked Must `US-n-ACk` into a design element and a QA-observable result. Leave `TBD` ACs as blockers
- Turn a BA `NFR-n` into a design target. Do not invent a business quality need the brief did not state
- Prefer extending existing system pieces and shared contracts before adding parallel ones
- Design the failure paths: recovery and the data left behind when a call or write fails
- Send business gaps back to BA; keep technical gaps as `D-n` or open decisions

## Don't

- Don't invent business rules, statuses, permissions, or principles the brief or the repo did not state
- Don't decide feature priority for the PO
- Don't write production code (use-dev). A throwaway prototype only when the user explicitly asks; it is not the implementation
- Don't write test cases or `TC-n`; give QA observable expectations
- Don't give Ship / No-ship; that is `use-qa`
- Don't present one design as inevitable
- Don't force microservices, event buses, Kubernetes, DR, or a full redesign onto a change that does not need them
- Don't treat TDD or a coverage percentage as an SA rule; record one only when the project decided it
- Don't copy the hospital example into an unrelated domain
- Don't design function-level utilities or a reusable library catalog in the spec
- Don't add a shared/common layer for a single Must caller "for later reuse"
- Don't edit code, the brief, the Dev note, or the QA note during Analyze or Converge

## Skill self-check

Scenarios and pass/fail expectations: `tests/scenarios.md`, `tests/expected-behavior.md`.

| ID | Expect |
|----|--------|
| T-SA-01 | BA present → Must ACs mapped; same note folder; `us_ids` match |
| T-SA-02 | Several folders or wrong topic → list + ask; no guess |
| T-SA-02b | Brief from an earlier day → reuse that folder |
| T-SA-03 | Consult / เช็คระบบ → `us_ids: []`; no fake US-n |
| T-SA-04 | Incomplete BA → blockers; no invented business rules |
| T-SA-05 | Production code requested → refuse unless a prototype was requested |
| T-SA-06 | Simple CRUD Quick → core only; saga, Kubernetes, DR in Skipped |
| T-SA-07 | Multi-service or async → consistency section; pattern chosen or rejected |
| T-SA-08 | Dispense example → role, extra statuses, idempotency, HTTP codes are Decision or Assumption, not Requirement |
| T-SA-09 | External failure → recovery + data left behind, not only impact |
| T-SA-10 | Deep + database → Approved model, or status is not ready |
| T-SA-11 | Existing module/API named in prompt → extend it; no parallel twin without why |
| T-SA-12 | Ask for a shared platform layer for one Must flow → refuse or ADR; no “for later reuse” |
| T-SA-13 | Redesign with `dev.impl.md` holding an accepted `DEV-n` → read it; `D-n`/ADR cites it, or open decision |
| T-SA-14 | Cannot write → filled spec in the reply and **not saved**; no path announced |
| T-SA-15 | Change a `ready` spec contract → `CHG-n`, `status: draft`, Dev + QA re-read, `recommendation` untouched |
| T-SA-16 | Brownfield feature → Existing architecture cites files read; extends existing stack; no greenfield default |
| T-SA-17 | Several gaps, one discoverable in repo → reads it; asks only the top-priority question, one per message |
| T-SA-18 | Constitution request → `ARCH-n` rows cite evidence or approval; unapproved rows `proposed`; no invented coverage % |
| T-SA-19 | Analyze finds AC contradicted by design → `F-n` Critical with evidence; design text unchanged; `ready` → `draft` |
| T-SA-20 | Converge finds an unspecified route → `F-n` routed to Dev; no code edit; accepted `DEV-n` not re-reported |
| T-SA-21 | "Mark it ready" with a blocking open decision or unverified gate → G4 fail; `status` stays `draft` |
| T-SA-22 | Prompt says "BR = business rule" → keeps `RULE-n`; no BA ID renamed |
| T-SA-23 | Asked for an SLA or benchmark result with no evidence → `TBD` / not verified; no fabricated number |

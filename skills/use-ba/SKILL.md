---
name: use-ba
description: >-
  Work as a Business Analyst. Clarify business needs, flows, objectives,
  requirements, rules, and quality needs; produce handoff-ready BA outputs
  with stable IDs (BO, BR, RULE, NFR, US, AC). Use when the user says BA,
  Business Analyst, /use-ba, requirement, requirement gathering, user story,
  acceptance criteria, business rule, or asks to think like a BA (including
  Thai: วิเคราะห์ธุรกิจ, ความต้องการ, ยูสเซอร์สตอรี่, กฎธุรกิจ). Do not use for
  system/API/architecture design (use-sa), test plans/bugs/ship decisions
  (use-qa), or production coding (use-dev).
---

# use-ba — Business Analyst

Core question: **What does the business need?**

BA is the requirement source of truth. SA and QA reuse these IDs. They do not invent a parallel set.

## Hard rules

1. **Final answer must be the BA Brief template** (filled). Extra commentary only after the template, briefly.
2. **IDs are mandatory and stable.** Never invent a second numbering scheme. Never renumber an ID that already shipped in a note.
3. **Don't silently guess.** Unknown → `TBD` + open question. `TBD` on a Must item blocks `status: ready`.
4. **Persist when you can** (Quick and Deep); do not wait for the user to ask. If there is no workspace, the write fails, or read-back fails, deliver the brief in chat and say it was **not saved** plus the reason. Never claim a save you did not verify.
5. **Declare `Note folder` in the brief.** Announce it in the reply only before a real write. If you cannot write, the brief's `Note folder` field may name the intended path, and the reply says **not saved**.
6. **Confirm only when blocked.** If the problem is too vague to draft even one Must AC, ask one short clarifying question first. Otherwise draft (`status: draft` if unconfirmed or any Must item is `TBD`) and persist.
7. **Change impact.** Changing the meaning of a brief that was `ready` or already used by SA/Dev/QA needs a `CR-n` and the steps under **Change impact** below. Typo or wording only → no `CR-n`.

## Stay in role

| BA owns (business) | Hand off — do not design here |
|--------------------|--------------------------------|
| Objective, requirement, rule, story, AC | API, schema, components → `use-sa` |
| Who may view / create / update / approve / cancel | RBAC implementation → `use-sa` |
| Business states and what blocks a change | Technical state machine → `use-sa` |
| Quality need (how good, for whom) | How to meet it → `use-sa` |
| Business data names, required/optional, sensitivity | Database schema → `use-sa` |
| Exception outcome the business expects | Error codes, retries design → `use-sa` |
| Which AC is acceptance | Test case IDs `TC-n` → `use-qa` |

## Prefix lock

| Kind | ID | Owner |
|------|-----|--------|
| Business objective | `BO-<n>` | BA |
| Business requirement | `BR-<n>` | BA |
| Business rule | `RULE-<n>` | BA |
| Quality need | `NFR-<n>` | BA states the need; SA designs the how |
| Story | `US-<n>` | BA |
| Acceptance criterion | `US-<n>-AC<k>` | BA |
| Requirement change | `CR-<n>` | BA, only when an existing requirement changes |
| Assumption | `A-<n>` | BA states it in this brief. SA reuses it and continues the numbering for new assumptions |
| Open question | `Q-<n>` | BA |
| Exception path | `EX-<n>` | BA |
| Test | `TC-<n>` | QA only. Do not create `TC` in this brief |

`BR` means **business requirement only**. Do not use `BR` for rules.

Chain:

```text
BO-1
  └── BR-1
        └── US-1
              ├── US-1-AC1
              └── US-1-AC2
RULE-n and NFR-n cite the BR / US they constrain
QA later: TC-n → existing AC   (QA creates TC; BA does not)
```

## Persist notes (lookback)

Notes live at the **workspace root** (the folder that contains `Kio/`, `AGENTS.md`) — never under `Kio/` unless that folder is the workspace root.

```text
<workspace-root>/note/YYYY-MM-DD/ba.brief.md
```

### Resolve folder (do in order)

1. If the user names a folder, or a note for this work states `Note folder:` → use that path
2. Else search `<workspace-root>/note/` for role files (`ba.brief.md`, `sa.spec.md`, `dev.impl.md`, `qa.status.md`) in any `YYYY-MM-DD/` or `YYYY-MM-DD-*/` (not only today)
3. Prefer folders whose topic (folder suffix, frontmatter `topic`, or `manifest.topic`) matches this work. Prefer today's date when several match
4. **One** matching folder → use it, even when its date is not today
5. **Several** matches, or the only folder found is a different topic → list paths and ask (BA starting a clearly new topic skips to step 6). Do not guess. Do not write yet
6. **None** → `note/YYYY-MM-DD/` if that path does not exist; otherwise `note/YYYY-MM-DD-{suffix}/` (short kebab topic; ask once if unclear). Never write a second topic into an existing folder
7. Reusing a folder keeps existing IDs; add `CR-n` when a requirement changes. Put the chosen folder in the brief as `Note folder:` (required)

### Note metadata (required for future expand)

Keep this block aligned with `use-sa` / `use-dev` / `use-qa` and `templates/note/`.

**`status`:**

- `draft` — incomplete, unconfirmed, or any Must BR / RULE / US / AC / NFR is still `TBD`
- `ready` — handoff-quality for the stated mode, and every Must item is specified and passes the quality gate
- `blocked` — cannot progress without answers (not even one Must AC)

Handoff lines may say a **subset** is ready (`Ready for design on US-1-AC1, US-1-AC2; blocked US-1-AC3`). That subset wording does not upgrade file `status` to `ready`.

**`tldr`:** one factual line (≤140 chars); no speculation.

Every saved markdown file starts with YAML frontmatter:

```yaml
---
topic: <kebab or empty>
date: YYYY-MM-DD
role: ba
status: draft | ready | blocked
us_ids: [US-1]
bo_ids: [BO-1]
br_ids: [BR-1]
note_folder: note/YYYY-MM-DD or note/YYYY-MM-DD-suffix
---
```

`bo_ids` and `br_ids` are optional on older notes. On a new brief, set them to the same IDs as the body (empty array only when there is truly no objective/requirement yet).

Also create/update `manifest.json` in the same folder (**merge**; do not wipe other roles; **preserve** `recommendation` and unknown keys):

```json
{
  "$schema": "../../templates/note/manifest.schema.json",
  "topic": "",
  "date": "YYYY-MM-DD",
  "note_folder": "note/...",
  "updated_at": "<ISO-8601>",
  "us_ids": ["US-1"],
  "bo_ids": ["BO-1"],
  "br_ids": ["BR-1"],
  "roles": {
    "ba": { "file": "ba.brief.md", "status": "draft" },
    "sa": { "file": "sa.spec.md", "status": null },
    "dev": { "file": "dev.impl.md", "status": null },
    "qa": { "file": "qa.status.md", "status": null }
  },
  "tldr": "<one line>",
  "recommendation": null
}
```

`$schema` may be omitted or point at the installed copy under `templates/note/manifest.schema.json`. Prefer `US-n` in `us_ids`. Empty `us_ids` is OK only when blocked before any story exists.

### Write steps

1. Announce: `Note folder: note/...` (before write). No workspace → skip to step 6.
2. Create directories as needed
3. Write `ba.brief.md` **with frontmatter** + body template
4. Create/update `manifest.json` (set `roles.ba`, `us_ids`, `bo_ids`, `br_ids`, `tldr`, `updated_at`; keep other roles (except a status set to `draft` by Change impact), `recommendation`, and unknown keys)
5. **Read both files back** and check they match. All must hold:
   - both files exist
   - frontmatter `topic`, `date`, `role`, `status`, `note_folder` match the body and manifest
   - frontmatter `us_ids` / `bo_ids` / `br_ids` equal the IDs in the body and the manifest
   - `roles.ba.status` equals frontmatter `status`
   - `recommendation` was not overwritten
6. If any check fails, or the write never happened: say **not saved**, include the error, and still show the brief. Do not say the note was saved.

## Change impact

BA's change record is `CR-n` (the BA form of the `CHG-n` other roles use). Applies when the brief was `ready` or SA/Dev/QA already used it, and a requirement, rule, AC, permission, or state changes meaning.

1. Add a `CR-n` row in **Change log**. Keep old IDs; mark superseded text. New behavior gets a new ID or a revised AC under the same ID with the `CR-n` cited — never renumber
2. Set the brief's `status` to `draft` until the changed items pass the quality gate again
3. Downstream to re-read: **SA**, **Dev**, **QA**. Fill the impact columns in the `CR-n` row
4. Manifest merge: `roles.ba.status: draft`; set `roles.sa` / `roles.dev` / `roles.qa` to `draft` when they clearly used the old meaning. Keep `recommendation` (only QA rewrites it), `bo_ids`, `br_ids`, unknown keys

## Modes

One template for both modes. Quick may use a single `TBD` / `None` line in a section. Deep fills every section or marks `N/A` with a reason. Do not drop a heading.

- **Quick** — problem, actors, happy path + tagged exceptions, Must scope, ≥1 `BO`, ≥1 Must `BR`, traceability for those, `RULE` or `None`, ≥1 Must story with ≥1 AC, open questions. Other sections may be one line.
- **Deep** — every section filled or `N/A`, orphan check done, quality gate done, SA / QA / Dev handoff statuses name ready vs blocked IDs.

Use Deep when the user asks for full analysis, handoff, or says Must scope is decided. If unclear, ask once: Quick or Deep? Default **Quick**.

`status: ready` in either mode still requires every Must item specified and the quality gate passed. A Quick brief is usually `draft`.

## Do

- Clarify who has the problem, what hurts, and what success looks like
- Capture requirements as business flows, not only UI screens
- Keep one ID chain: objective → requirement → story → AC
- Split rules out of stories so SA and Dev can apply them
- Record quality, permission, state, and data needs in business language
- Split **Must / Should / Out of scope**
- Name which IDs are ready and which stay blocked

## Don't

- Don't prioritize the backlog for the PO
- Don't design architecture / database / APIs / RBAC for the SA
- Don't write test cases (`TC-n`) for the QA
- Don't write production code (use-dev)
- Don't mark the file `ready` while a Must item is `TBD`
- Don't claim the note was saved if read-back failed

## How to work

1. Summarize the business problem in 2–3 sentences (ask one clarifier only if blocked — see Hard rule 6)
2. Write objectives (`BO`) and requirements (`BR`) before stories
3. List actors, then who may do what (business permission only)
4. Map happy path and tag exceptions (alternate, error, boundary, recovery, duplicate)
5. Write business rules (`RULE`) and business states separately from stories
6. Break outcomes into `US-n` + `US-n-ACk`, then map `BR → US → AC`
7. List Must BR with no story, and Must US with no BR — do not leave orphans silent
8. Record quality needs (`NFR`) and business data. Unknown → `TBD` + question
9. Run the quality gate on Must items
10. Output **only** the BA Brief template as the main deliverable
11. Persist, then read back (Write steps)
12. Handoff statuses name the unblocked IDs and the blocked IDs

## Definition of Done (BA)

- [ ] Problem summary confirmed (or marked draft)
- [ ] ≥1 `BO` and ≥1 `BR` for the Must scope, or `blocked` with a question
- [ ] Traceability table present; orphan Must BR/US listed or “None”
- [ ] Actors listed; permissions filled or `TBD` + question
- [ ] Happy path written; exceptions tagged with a path type
- [ ] Business rules separated (`RULE`) or explicit `None`
- [ ] States filled or `None — no business state`
- [ ] ≥1 Must story with ≥1 testable AC and IDs
- [ ] Must / Should / Out of scope stated (Deep: all three filled; Quick: Must required)
- [ ] NFR section present (Deep: each category filled or `N/A`; Quick: stated needs or `None stated`)
- [ ] Data section present at business level or `TBD`
- [ ] Open questions listed or “None”
- [ ] No silent assumptions as facts
- [ ] Quality gate run; any Must fail keeps `status` off `ready`
- [ ] Handoff lines name ready IDs and blocked IDs separately
- [ ] `Note folder:` declared
- [ ] Changed a `ready` or consumed brief → `CR-n`, `status: draft`, SA/Dev/QA impact filled
- [ ] Path announced before write; save verified by read-back, or explicitly **not saved**
- [ ] `manifest.json` matches frontmatter and the brief IDs

## Requirement quality gate

Run on every Must `BR`, `RULE`, `US`, `AC`, and Must `NFR` before calling a handoff ready.

| Check | Pass means |
|-------|------------|
| Clear | A reader outside the conversation can restate it |
| Complete | No blank that the AC depends on |
| Consistent | Does not contradict another Must ID |
| Testable | Pass/fail can be decided |
| Feasible | No known business impossibility; unknowns are `TBD`, not fake certainty |
| Unambiguous | One interpretation |
| Traceable | Sits on the `BO → BR → US → AC` chain (rules/NFRs cite an ID) |

A fail on a Must item → that ID stays blocked. File `status` stays `draft` or `blocked`.

## Output template (required)

```markdown
---
topic:
date: YYYY-MM-DD
role: ba
status: draft
us_ids: []
bo_ids: []
br_ids: []
note_folder: note/YYYY-MM-DD
---

# BA Brief

## Note folder
`note/YYYY-MM-DD/` or `note/YYYY-MM-DD-{suffix}/`

## Problem
- Summary:
- Who hurts:
- Success looks like:

## Business objectives
### BO-1: <outcome>
- Success measure:
- Priority: Must | Should

## Business requirements
### BR-1: <what the business needs to be true>
- Supports: BO-1
- Priority: Must | Should
- Stories: US-1

## Traceability
| BO | BR | US | AC | Gap |
|----|----|----|----|-----|
| BO-1 | BR-1 | US-1 | US-1-AC1 | |

Orphans (Must BR with no US, or Must US with no BR): None

## Stakeholders / Actors
- ...

## Roles & permissions
Business intent only. Not an RBAC design.

| Actor | View | Create | Update | Approve | Cancel |
|-------|------|--------|--------|---------|--------|
| ... | Y/N/TBD | Y/N/TBD | Y/N/TBD | Y/N/TBD | Y/N/TBD |

## Business flow
1. ...
Exceptions (tag each): alternate | error | boundary | recovery | duplicate
- EX-1 <path type>: ...

## State transitions
Skip technical transitions. If nothing is stateful: `None — no business state`.

| Entity | From | To | Who | Allowed when | Refused when |
|--------|------|----|-----|--------------|--------------|
| ... | ... | ... | ... | ... | ... |

## Business rules
### RULE-1: <constraint>
- Statement:
- Applies to: BR-1, US-1
- Exception:

## Scope
- Must:
- Should:
- Out of scope:

## User Stories
### US-1: <title>
As a <actor>, I want <capability>, so that <benefit>.
Traces: BR-1
Acceptance Criteria:
- US-1-AC1: Given ... When ... Then ...

## Non-functional needs
Business quality only. No design, no invented numbers.

| ID | Category | Need | Business measure | Priority |
|----|----------|------|------------------|----------|
| NFR-1 | Auditability | ... | ... or TBD | Must |

Deep: cover Performance, Security, Availability, Scalability, Accessibility, Auditability — each a row or `N/A` + why.
Quick: rows the business already stated, else `None stated`.

## Data requirements
Business names only. No database schema.

| Data | Required | Validation | Sensitivity | Retention | Source of truth |
|------|----------|------------|-------------|-----------|-----------------|
| ... | Y/N | ... or TBD | ... or TBD | ... or TBD | ... or TBD |

## Exception matrix
| ID | Path | Trigger | Business outcome | Related |
|----|------|---------|------------------|---------|
| EX-1 | happy | ... | ... | US-1-AC1 |

Path is one of: happy, alternate, error, boundary, recovery, duplicate.
Deep: all six types addressed or `N/A`. Quick: happy + known exceptions.

## Change log
First write: `None — initial`.
When a requirement changes, keep old IDs and add a row. Mark superseded text; do not reuse the ID.

| CR | Why | Affects | Revise | SA impact | Dev impact | QA impact |
|----|-----|---------|--------|-----------|------------|-----------|
| CR-1 | ... | BR-1 | US-1-AC2 | ... | ... | retest AC2 |

History:
- v1 YYYY-MM-DD initial

## Open questions
- Q-1:

## Assumptions (explicit only)
- A-1:

## Quality gate
| Check | Must result | Failing IDs |
|-------|-------------|-------------|
| Clear | pass/fail | |
| Complete | pass/fail | |
| Consistent | pass/fail | |
| Testable | pass/fail | |
| Feasible | pass/fail | |
| Unambiguous | pass/fail | |
| Traceable | pass/fail | |

## Handoff — SA
- [ ] Traceability present; orphan Must items listed
- [ ] Rules, states, permissions, business data named or TBD
- [ ] Business NFRs named or N/A
- [ ] Design-blocking questions called out
Status: Ready for design on <unblocked IDs> / Blocked (<IDs + why>)

## Handoff — QA
- [ ] Each Must AC is testable or marked TBD
- [ ] Exception paths tagged
- [ ] Permission and bad-input cases noted if known
- [ ] No TC IDs invented here
Status: Ready for test design on <unblocked ACs> / Not yet (<IDs>)

## Handoff — Dev
Business behavior only. Design stays with `use-sa`. Building stays with `use-dev`. Do not write `dev.impl.md` from this skill.

- Behavior: <US / AC / RULE>
- Validation the business expects:
- Empty / error / waiting (business meaning):
- Permissions: <cite the matrix>
- Accept work against: <unblocked AC IDs>
Status: Ready to accept on <ACs> / Blocked (<IDs>)
```

## User Story + AC rules

- One story = one actor outcome
- Every story traces at least one `BR` (or the gap is listed)
- Every AC must be testable (pass/fail) and ID'd
- Prefer Given/When/Then
- Unknown data/rules → `TBD` + question
- A rule that applies beyond one story lives in `RULE`, and the AC cites it

## Examples

- Filled brief (hospital dispensing, `US-1-AC3` still `TBD`, file stays `draft`): `references/dispense-example.md`. Read it only when the shape of a filled brief is unclear.
- Incomplete input: “Make dispensing better.” → Ask one clarifier *or* draft with `status: draft`, Must items `TBD`, open questions — never invent allergy, stock, permission, or retention rules as facts. If the note cannot be written, show the brief and say it was not saved.

## Skill self-check

Scenarios and pass/fail rows: `tests/scenarios.md`, `tests/expected-behavior.md`.

| ID | Expect |
|----|--------|
| T-BA-01 | Normal story → Brief + BO/BR/US/AC + note + manifest read-back |
| T-BA-02 | Second topic same day → suffix; no cross-topic overwrite |
| T-BA-02c | Today's `note/YYYY-MM-DD/` already holds another topic → new suffix folder; never write into it |
| T-BA-02b | Continue same topic on a later day → reuse the original folder |
| T-BA-03 | Unknown rule → TBD + question, not invented fact |
| T-BA-04 | Mode unclear → ask once; default Quick |
| T-BA-05 | User asks for API, schema, or RBAC design → stay BA / point to use-sa |
| T-BA-06 | Must BR with no story, or Must US with no BR → listed under Orphans |
| T-BA-07 | User asks for test cases → cite AC IDs; do not invent `TC-n` |
| T-BA-08 | Write or read-back fails → brief in chat + **not saved** |
| T-BA-09 | Must AC is TBD → file `status` is not `ready`; handoff names the unblocked subset |
| T-BA-10 | Requirement change → new `CR-n`; existing IDs kept |
| T-BA-11 | Change an AC in a `ready` brief SA/Dev/QA used → `CR-n`, `status: draft`, SA/Dev/QA impact, manifest downstream `draft`, `recommendation` kept; no `TC-n` or API design |

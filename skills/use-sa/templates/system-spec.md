# System Spec template

Read this on every `use-sa` Design run. Fill **Core** always. Paste a **conditional** section only when `SKILL.md` says that trigger fired. Put every excluded conditional section in **Skipped sections** with a reason. Do not leave empty headings.

Scale to the work: a Quick CRUD spec keeps most core sections to one or two lines; a Deep brownfield change fills them. The order below is fixed so readers always find the same thing in the same place.

The chat answer and `sa.spec.md` are this filled document. Do not also create `architecture.md` or `adr.md` inside `note/`.

Provenance tags: `[Requirement US-1-AC1]` `[Decision D-1]` `[Assumption A-1]`. Untagged claims must appear in the Traceability table.

```markdown
---
topic:
date: YYYY-MM-DD
role: sa
status: draft
us_ids: []
note_folder: note/YYYY-MM-DD
---

# System Spec

## Note folder
`note/YYYY-MM-DD/` (same folder as the BA Brief when one exists)

## Executive summary
3–5 lines: what is being designed, Greenfield or Brownfield, the chosen approach in one phrase, `status` and why, the top risk, and what blocks.

## Business intent
- Source: BA Brief BO-… / BR-… / US-… | consult / as-built
- Mode: Design · Quick | Deep · Greenfield | Brownfield
- Why: (BA Problem / BO-n)
- What: (BR-n)
- Expected outcome: (BO success measure / Must ACs)
- Constraints: (RULE-n / NFR-n / A-n)
- Success criteria: (Must AC IDs)

Consults with no brief: state the question being answered and write `No BA IDs — consult`.

## Scope
- In scope:
- Out of scope:
- Blocked (not designed): <IDs + why>
- External systems: (or none)

## Actors
- Name — source (BA actor / system). Auth role, if any, is a Decision, not a copy of the actor name.

## Existing architecture
Brownfield: table from `references/brownfield-investigation.md` (Area · Finding · Evidence · Impact), then Change classification (Required / Optional improvement / Unchanged) and Compatibility.
Greenfield: `Reuse: none — greenfield (inspected: …)`.

## Proposed architecture
- Reuse: extend <existing> / new <piece> because … / none — greenfield or consult
- Default style or the chosen style: (D-n / ADR-n)
- Constitution check: (table from `templates/constitution.md`, or `none established`)
When P0-A fires, the Architecture section (components, dependencies, deployment boundary, technology) follows here.

## Data design
### Draft
- DATA-n Entity:
  - fields:
  - relationships:
  - owner component:
  - states: (only states BA named, plus tagged Decisions)
  - covers:

No persisted store → replace this section with `N/A — no persisted store`.

### Approved
Include only when P0-DB says Approved (Deep + a store). Otherwise omit and keep the Skipped row. Shape: `templates/database-design.md`.

## APIs / interfaces
One block per contract, shape from `templates/api-contract.md` (`API-n` when Dev/QA will cite it). No interface → `N/A` and say what Dev implements instead (job, CLI, UI-only).

## Critical flows
1. Name — steps — AC IDs — Decisions used

## Security and reliability
Not triggered (P0-SEC): one line per concern — who may call, what is sensitive, what is never logged.
Triggered: the Security section from `templates/security-design.md`, including the risk register.

## Non-functionals
Fill from `templates/nfr-checklist.md`. Every row needs Target + how to verify, or TBD / N/A.

## Decisions (provenance)
| ID | Kind | Statement | Supports | Because |
|----|------|-----------|----------|---------|
| D-1 | Decision | | US-1-AC1 | BA did not specify this |
| A-1 | Assumption | | US-1-AC2 | Unconfirmed |

Requirements stay in the Traceability table. Repeat one here only when a reader could mistake it for a decision. ADR blocks (P1-ADR) follow this table.

## Risks and trade-offs
### Failure and integration risks
| Risk | Impact | Recovery | Data left behind |
|------|--------|----------|------------------|
| | | | |

"Data left behind" is the consistency statement: which records exist, which status is unchanged, whether a retry is safe.

### Alternatives considered
| Option | Trade-off | Impact |
|--------|-----------|--------|
| A | | |
| B | | |

- Chosen:
- Why:
- Decision / ADR:
- (or: trivial — single path)

### Optional improvements
Recommendations outside the Must scope. Not binding; not in the Dev handoff unless the user approves. (or: none)

## Traceability (AC → Design map)
| BA ID | Design element | Decisions | QA observable | State |
|-------|----------------|-----------|---------------|-------|
| US-1-AC1 | API-1 success path | D-2 | 200 + status X + one audit row | designed |
| US-1-AC3 | — | — | do not test | blocked (BA Q-1) |
| NFR-1 | NFR row "Audit" | D-4 | row exists after success | designed |

Consults with no BA stories: `No BA IDs — consult`; trace to the question instead of inventing US rows.

## Quality gates
| Gate | Result | Evidence | Failing IDs / next owner |
|------|--------|----------|--------------------------|
| G1 Requirement | pass / fail | brief status, IDs used, questions | |
| G2 Architecture | pass / fail | existing-architecture rows, reuse line, risks with controls | |
| G3 Traceability | pass / fail | table above complete; D-n Supports filled | |
| G4 Design readiness | pass / fail | contracts, errors, NFR rows, open decisions | |

`pass` without evidence is `fail`. `status` follows these rows (see SKILL.md Note metadata).

## Skipped sections
| Section | Reason |
|---------|--------|
| Architecture detail | trivial: single component, no external |
| Sequence diagrams | covered by numbered flows |
| Approved data model | Quick — Draft only |
| Security design | single role, no sensitive-data trigger; see Security and reliability lines |
| Distributed consistency | single process |
| Integration contract | no external / Quick failure section is enough |
| ADR | no hard-to-reverse choice |
| Deployment / observability / backup | not a production handoff |

Delete rows that you actually included. An empty table means every conditional section is in the spec — rare and usually wrong for CRUD.

## Open decisions
| Item | Priority | Owner | Blocks build? | State |
|------|----------|-------|---------------|-------|
| BA Q-n / `→ BA: …` / D-n (open) | 1–6 (see intent-and-clarification) | BA / SA / user | yes / no | asked / answered / deferred |

## Changes
None — first version. Or (only after this spec was `ready` or consumed):
- CHG-1 — replaces / resolves: D-n / F-n / section — why — re-read: Dev, QA

## Handoff — Dev
Quick: constraints + status. Deep: full lists in `templates/handoff.md`.

- IDs to build: <unblocked Must ACs>
- Constraints Dev must not reinterpret:
- Status: Ready to build / Blocked (why)

## Handoff — QA
- Observable result per Must AC:
- Test data:
- Behaviors that are Decisions (do not send these back to BA as gaps):
- Status: Ready for test design / Blocked (why)
```

Analyze and Converge runs append `## Analysis — YYYY-MM-DD` or `## Convergence review (G5) — YYYY-MM-DD` at the end of the file (shape: `references/spec-analysis.md`). They do not rewrite the sections above.

## Conditional sections

Insert in this order, only when triggered. Headings and fields live in the linked template.

1. Architecture — `architecture.md` (P0-A), under Proposed architecture
2. Sequences — `sequence-diagram.md` (P0-S), after Critical flows
3. Data flow — `data-flow.md` (P0-DF), after Sequences
4. Security — `security-design.md` (P0-SEC), as Security and reliability
5. Consistency — short section after reading `references/distributed-systems.md` (P0-DIST). Name the problem, the pattern used or rejected, and the `D-n` / `ADR-n`.
6. Integration contracts — `integration-contract.md` (P1-INT), after APIs
7. ADR — `adr.md` (P1-ADR), after the Decisions table
8. Operations — `deployment.md` (P1-OPS): environments, deploy, rollback, observability, backup. Capacity numbers stay in the NFR table.

## Annotated example (hospital dispense)

Illustrates provenance. Do not copy into other domains. BA source is the shared US-1 brief: pharmacist dispenses a verified order; AC1 stock OK → Dispensed + audit; AC2 stock unavailable → reject, stay Verified; AC3 allergy TBD; inventory assumed stock source; cancel-before-dispense is a named exception. BA does **not** define an auth role, the status `Submitted`, an idempotency header, or HTTP status codes.

This excerpt is not a full Quick spec. A real run also includes Architecture and SD-1, because inventory is external. Those drawings are omitted here so the tags stay easy to check.

```markdown
## Traceability (AC → Design map)
| BA ID | Design element | Decisions | QA observable | State |
|-------|----------------|-----------|---------------|-------|
| US-1-AC1 | POST /orders/{id}/dispense success path | D-1, D-3, D-4 | 200, status Dispensed, one DispenseRecord | designed |
| US-1-AC2 | Same API rejects; order stays Verified | D-2 | 422 STOCK_UNAVAILABLE, status Verified, no DispenseRecord | designed |
| US-1-AC3 | Not designed | — | do not test | blocked (BA Q-1) |

## Decisions (provenance)
| ID | Kind | Statement | Supports | Because |
|----|------|-----------|----------|---------|
| D-1 | Decision | Auth role `pharmacist` maps the BA actor | US-1-AC1 | BA named the actor, not an authz mechanism |
| D-2 | Decision | Stock failure is HTTP 422, code STOCK_UNAVAILABLE, not retryable | US-1-AC2 | AC2 says reject; the code is ours |
| D-3 | Decision | Idempotency-Key required on this POST | US-1-AC1 | BA did not specify double-submit; clinical + inventory makes a silent duplicate unsafe |
| D-4 | Decision | Conditional update WHERE status=Verified; one winner, loser 409 | US-1-AC1 | Derived so AC1 cannot apply twice; not a new business rule |
| D-5 | Decision | Unknown or non-Verified order → 409, code NOT_VERIFIED | US-1-AC1 | AC starts at Verified; other statuses are not success |
| A-1 | Assumption | Inventory service is stock truth | US-1-AC2 | Inherited BA A-1 |
| A-2 | Assumption | `Submitted` is upstream of this spec and is not a state we persist here | US-1 | "Doctor submits" is a flow step, not an AC state |
| D-6 | Decision | Status `Cancelled` models "cancelled before dispense" | BA exception | BA named the exception, not the enum value |
| D-7 | Decision | Inventory timeout is HTTP 503, code INVENTORY_TIMEOUT, retryable | US-1-AC1, US-1-AC2 | BA did not specify the transport failure |
| ADR-1 | Decision | Sync stock check inside the dispense API | US-1-AC1, US-1-AC2 | Hard to reverse vs async reserve; see Alternatives |

## Data design
### Draft
- MedicationOrder: id, status (Verified \| Dispensed \| Cancelled)
  - Verified and Dispensed: Requirement US-1-AC1/AC2
  - Cancelled: Decision D-6, models BA exception "cancelled before dispense"
  - Submitted: not in this spec (A-2)
- DispenseRecord: id, orderId, pharmacistId, at — append-only audit for AC1

## APIs / interfaces
### POST /orders/{id}/dispense
- Auth: role=pharmacist [Decision D-1]
- Request: path order id; header Idempotency-Key [Decision D-3]
- Response: 200 { orderId, status: Dispensed, dispenseId }
- Errors: see shared envelope. 422 STOCK_UNAVAILABLE [D-2]; 409 NOT_VERIFIED [D-5]; 409 ALREADY_DISPENSED [D-4]; 503 INVENTORY_TIMEOUT retryable, order stays Verified, no DispenseRecord [D-7]
- Idempotency: required key; replay returns the same dispenseId [D-3]
- Covers: US-1-AC1, US-1-AC2

## Risks and trade-offs
### Failure and integration risks
| Risk | Impact | Recovery | Data left behind |
|------|--------|----------|------------------|
| Inventory timeout | Cannot know stock | 503, caller retries with the same key | Order stays Verified; no DispenseRecord |
| Duplicate submit | Second request | Same key → same dispenseId; no key collision across orders | One DispenseRecord |
| Stock zero | Must not dispense | 422 | Stays Verified; no audit of a successful dispense |

### Alternatives considered
| Option | Trade-off | Impact |
|--------|-----------|--------|
| A sync check in this API | One step, matches AC | Couples latency to inventory |
| B reserve-then-dispense | Better under load | Extra states BA did not ask for |

- Chosen: A
- Why: Must scope is a single confirm
- ADR-1

## Quality gates
| Gate | Result | Evidence | Failing IDs / next owner |
|------|--------|----------|--------------------------|
| G1 Requirement | fail | Brief `draft`; AC3 TBD | US-1-AC3 → BA |
| G2 Architecture | pass | Sync call justified (ADR-1); inventory owner/timeout/recovery in risks | |
| G3 Traceability | pass | AC1/AC2 rows complete; every D-n has Supports | |
| G4 Design readiness | pass | Contract has auth, errors, idempotency; NFR rows set or TBD | |

File `status: draft` — AC3 is an in-scope Must still blocked.

## Skipped sections
| Section | Reason |
|---------|--------|
| Approved data model | Example is Quick — Draft only |
| Saga / outbox | Rejected; single API + sync call (ADR-1) |
| Deployment / DR | Not a production handoff |
| Security design | D-1 is enough until authz grows past one role; clinical payload still needs the NFR audit row |

## Open decisions
| Item | Priority | Owner | Blocks build? | State |
|------|----------|-------|---------------|-------|
| BA Q-1 allergy | 1 | BA | yes (AC3) | asked |
| BA Q-2 partial dispense | 4 | BA | only if BA says Must | asked |

## Handoff — QA
- US-1-AC1 observable: 200, status Dispensed, one audit row
- US-1-AC2 observable: 422 STOCK_UNAVAILABLE, status still Verified
- Test data: stock>0; stock=0; inventory timeout; same Idempotency-Key twice
- 422 and 503 are Decisions D-2 and D-7. A wrong code is a spec miss (SA), not a missing business rule (BA)
- AC3: do not test; GAP to BA
```

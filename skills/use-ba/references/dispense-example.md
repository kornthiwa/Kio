# Example — hospital dispensing (shared across BA/SA/Dev/QA)

Read only when the shape of a filled BA Brief is unclear. Do not copy this domain into other topics.

`US-1-AC3` is still `TBD`, so the file stays `draft`. SA and QA may proceed on AC1 and AC2 only. This brief does not name a `Submitted` status, an auth mechanism, or a duplicate-submit rule. Those stay SA decisions.

```markdown
---
topic: dispense
date: 2026-11-13
role: ba
status: draft
us_ids: [US-1]
bo_ids: [BO-1]
br_ids: [BR-1, BR-2, BR-3]
note_folder: note/2026-11-13-dispense
---

# BA Brief

## Note folder
`note/2026-11-13-dispense/`

## Problem
- Summary: Pharmacists spend too long verifying and dispensing; patients wait.
- Who hurts: Pharmacist, Patient
- Success looks like: Faster verify→dispense with an audit trail, without dispensing when stock is unavailable

## Business objectives
### BO-1: Shorter, safe verify-to-dispense
- Success measure: Pharmacist completes a stock-backed dispense with an audit record
- Priority: Must

## Business requirements
### BR-1: Dispense only a verified order when stock is available
- Supports: BO-1
- Priority: Must
- Stories: US-1
### BR-2: Every dispense decision is auditable
- Supports: BO-1
- Priority: Must
- Stories: US-1
### BR-3: Allergy conflicts block dispense until resolved
- Supports: BO-1
- Priority: Must
- Stories: US-1
- Status: TBD — blocked on Q-1

## Traceability
| BO | BR | US | AC | Gap |
|----|----|----|----|-----|
| BO-1 | BR-1 | US-1 | US-1-AC1, US-1-AC2 | |
| BO-1 | BR-2 | US-1 | US-1-AC1 | |
| BO-1 | BR-3 | US-1 | US-1-AC3 | AC3 TBD (Q-1) |

Orphans: None. BR-3 is traced but not testable yet.

## Stakeholders / Actors
- Doctor, Pharmacist, Patient, Inventory system

## Roles & permissions
Names the actor in the story. It does not define an auth mechanism.

| Actor | View | Create | Update | Approve | Cancel |
|-------|------|--------|--------|---------|--------|
| Pharmacist | the order being dispensed | the dispense record | verify and dispense | verify | TBD (Q-2) |
| Doctor | TBD | the order, as a flow step | TBD | not stated | TBD (Q-2) |
| Patient | TBD | not stated | not stated | not stated | not stated |

## Business flow
1. Doctor submits medication order
2. Pharmacist verifies order
3. Pharmacist dispenses if stock OK
4. System records dispense + audit
Exceptions:
- EX-1 error: stock shortage
- EX-2 error: allergy conflict (rules TBD)
- EX-3 alternate: order cancelled before dispense

## State transitions
AC states are Verified and Dispensed. "Doctor submits" is a flow step, not a status in this brief.

| Entity | From | To | Who | Allowed when | Refused when |
|--------|------|----|-----|--------------|--------------|
| Order | Verified | Dispensed | Pharmacist (story actor) | stock available | stock unavailable (RULE-1) |

Cancel before dispense is EX-3. Who may cancel, and the status name after cancel, are TBD (Q-2).

## Business rules
### RULE-1: No dispense without stock
- Statement: A verified order cannot become Dispensed when stock is unavailable
- Applies to: BR-1, US-1-AC2
- Exception: none known
### RULE-2: Dispense writes an audit record
- Statement: A successful dispense stores who dispensed, which order, and when
- Applies to: BR-2, US-1-AC1
- Exception: none known

## Scope
- Must: verify, dispense, record/audit, block when stock unavailable
- Should: wait-time dashboard
- Out of scope: inventory purchasing, RBAC product design, test-case authoring

## User Stories
### US-1: Dispense verified order
As a Pharmacist, I want to dispense a verified order, so that the patient receives medication safely.
Traces: BR-1, BR-2, BR-3
Acceptance Criteria:
- US-1-AC1: Given a Verified order with stock available, When I confirm dispense, Then status becomes Dispensed and an audit record is stored (RULE-2)
- US-1-AC2: Given a Verified order with stock unavailable, When I confirm dispense, Then dispense is rejected and status stays Verified (RULE-1)
- US-1-AC3: Given an order with allergy conflict TBD, When verification runs, Then system blocks dispense until resolved (TBD rules, Q-1)

## Non-functional needs
| ID | Category | Need | Business measure | Priority |
|----|----------|------|------------------|----------|
| NFR-1 | Auditability | Dispense decision attributable to a pharmacist | who / order / when stored | Must |
| NFR-2 | Performance | Shorter pharmacist wait | target TBD (Q-3) | Should |

Security, Availability, Scalability, Accessibility: None stated.

## Data requirements
| Data | Required | Validation | Sensitivity | Retention | Source of truth |
|------|----------|------------|-------------|-----------|-----------------|
| Medication order | Y | status in the state table | clinical TBD | TBD | this process |
| Stock availability | Y | available or not at dispense time | operational | N/A (checked, not stored here) | Inventory system |
| Audit record | Y | who, order, when | clinical TBD | TBD (Q-4) | this process |
| Allergy status | Y for BR-3 | TBD | clinical | TBD | TBD (Q-1) |

## Exception matrix
| ID | Path | Trigger | Business outcome | Related |
|----|------|---------|------------------|---------|
| EX-1 | error | stock unavailable | stay Verified; no dispense | US-1-AC2, RULE-1 |
| EX-2 | error | allergy conflict | block until resolved | US-1-AC3, BR-3 |
| EX-3 | alternate | cancel before dispense | not dispensed | Q-2 |
| — | duplicate | not specified | double-submit handling is an SA decision, not a BA rule | |
| — | boundary | N/A this pass | | |
| — | recovery | N/A this pass | inventory failure behavior is SA | |

## Change log
None — initial

History:
- v1 2026-11-13 initial

## Open questions
- Q-1: Exact allergy-check source and hard-block vs warning?
- Q-2: Who may cancel, and is partial dispense allowed?
- Q-3: What wait-time outcome would count as success?
- Q-4: How long must the audit record be kept?

## Assumptions (explicit only)
- A-1: Inventory system is source of stock truth

## Quality gate
| Check | Must result | Failing IDs |
|-------|-------------|-------------|
| Clear | fail | US-1-AC3 |
| Complete | fail | BR-3, US-1-AC3 |
| Consistent | pass | |
| Testable | fail | US-1-AC3 |
| Feasible | pass | |
| Unambiguous | fail | US-1-AC3 |
| Traceable | pass | |

## Handoff — SA
- [x] Traceability, rules, states, permissions, data noted
- [x] NFR-1 stated; other categories none stated
- [ ] Q-1 blocks allergy design
Status: Ready for design on US-1-AC1 and US-1-AC2 only. Blocked: BR-3, US-1-AC3 (Q-1). File status stays draft.

## Handoff — QA
- [x] AC1 and AC2 testable; AC3 TBD
- [x] EX-1..EX-3 tagged
Status: Ready for test design on US-1-AC1 and US-1-AC2. Not yet: US-1-AC3.

## Handoff — Dev
- Behavior: US-1-AC1, US-1-AC2, RULE-1, RULE-2
- Validation: reject dispense when stock is unavailable
- Empty / error / waiting: no stock → stay Verified; allergy → do not invent a rule
- Permissions: Pharmacist is the story actor for verify and dispense; cancel actor TBD; no auth mechanism is specified
- Accept work against: US-1-AC1, US-1-AC2
Status: Ready to accept on US-1-AC1 and US-1-AC2. Blocked: US-1-AC3.
```

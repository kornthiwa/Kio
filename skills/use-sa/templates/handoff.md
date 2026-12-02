# Dev and QA handoff

Use on Deep, or when the user asks for a handoff. Quick specs keep the short handoff in the core template.

The handoff tells Dev what is binding and tells QA what is observable. It also says where a later gap goes, so QA does not rewrite the requirement and does not file a business gap for an HTTP code the SA chose.

SA states expectations. Dev owns the implementation plan and tasks; QA owns test design (`TC-n`), execution, and the ship verdict.

```markdown
## Handoff — Dev
- IDs to build: <unblocked Must US-n-ACk, RULE-n, NFR-n>
- Architecture overview: <one line + pointer to Proposed architecture>
- Components and module boundaries: <component → module/folder when known (Brownfield evidence); Greenfield: component names only>

- [ ] Entities and legal states are implementable (Draft or Approved, as the mode requires)
- [ ] API contracts include auth, validation, errors, idempotency
- [ ] Must AC flows covered, including reject paths
- [ ] Business logic constraints: each RULE-n names where it is enforced
- [ ] Transaction boundary and race outcome stated where writes can collide
- [ ] Security controls (SEC-n) listed with where they apply
- [ ] Open decisions explicit; none of them are hidden inside "obvious" defaults
- [ ] Business rules still TBD are not implemented as if decided

### Implementation constraints
- Binding decisions: D-n / ADR-n / ARCH-n — Dev does not swap status codes, states, commit points, or layering
- Must not add: statuses, roles, endpoints, tables, or dependencies that are not in this spec
- Reuse: extend the named existing pieces; do not invent a parallel twin; function-level DRY stays with Dev
- Error envelope: shared shape; new codes need a spec update
- Retry safety: which calls are idempotent
- Dependencies: external systems, migrations, or other teams this build waits on
- Suggested build order (optional): slices by AC; Dev may reorder
- Config / secrets: names only; no values in code or in the spec

### Definition of Done (from the spec's side)
- Every listed AC maps to code in `dev.impl.md`
- Contracts, states, constraints, and SEC-n controls match this spec, or each difference is a `DEV-n`
- Verification follows the project's own checks; this spec does not set a coverage target

Status: Ready to build / Blocked (why)

## Handoff — QA
- [ ] Each Must AC has an observable result (status, body code, and stored row)
- [ ] State transitions listed, including illegal ones
- [ ] Negative and edge cases listed with AC IDs
- [ ] Permission rules listed, each tagged Requirement or Decision
- [ ] Security expectations per SEC-n (what must be refused, what must not leak)
- [ ] Integration failures describe recovery and data left behind
- [ ] Data integrity expectations (constraints, race loser's result, no partial writes)
- [ ] Performance expectations only where an NFR row has a target; otherwise "not specified"
- [ ] Test data listed for each negative case

### Testability
| AC or Decision | Setup data | Observable pass | If this fails, route to |
|----------------|------------|-----------------|-------------------------|
| US-1-AC1 | | | Dev (contradicts spec) |
| D-2 error code | | | SA if the code is ambiguous; Dev if the code contradicts D-2 |
| SEC-1 | | | Dev (control missing); SA (control unspecified) |
| BA Q-1 still open | | do not test | BA |

- Decisions are not requirement gaps. A wrong implementation of D-2 is a bug against the spec.
- A missing business rule is a GAP to BA. Do not invent the expected result.
- An untestable sentence ("fast", "secure") is an SA gap: the NFR row needs a target or TBD, and this handoff stays Blocked.

Status: Ready for test design / Blocked (why)
```

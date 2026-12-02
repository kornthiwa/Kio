# ADR section

Use when a choice is hard to reverse: datastore, splitting or merging a service, synchronous API vs events, the consistency model, or a breaking change to a published contract or schema. Idempotency headers, HTTP codes, and index choices stay as `D-n` in the Decisions table unless changing them forces a rewrite of the boundary.

Keep ADRs inside `sa.spec.md`. They are how the next reader learns why — Alternatives already hold the comparison; the ADR holds the outcome.

```markdown
## ADR-n: <decision in one line>

- Status: proposed | accepted | superseded by ADR-m
- Supports: <BA IDs / NFR-n / ARCH-n this decision serves>
- Context: constraint and evidence (brownfield paths, NFR targets), not a restatement of the whole spec
- Problem: the question this decision answers, in one sentence
- Options: A, B (same ones as Alternatives)
- Decision:
- Rationale: why this option wins against the Supports list
- Trade-offs: what we give up compared with the losing option
- Consequences: what becomes easier, what we accept as pain, what Dev and QA must now do
- Revisit when:
```

Status is `accepted` when the user approves it or the spec carrying it reaches `ready`; before that it is `proposed`, and it returns to `proposed` if that spec goes back to `draft` without user approval. Only a user-approved ADR can approve or waive an `ARCH-n`. Replacing it later is a new ADR that marks this one `superseded`.

One ADR per decision. Do not write ADR-001 "use a database" for a CRUD app with a single obvious store — that is "trivial: single path."

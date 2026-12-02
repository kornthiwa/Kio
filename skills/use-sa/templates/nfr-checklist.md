# NFR checklist

Replace the core spec's Non-functionals section with this table. A row without a target is unfinished. Use `TBD` with an owner when the number is unknown. Use `N/A` with a reason when the concern does not apply. Do not mark Done without a way to verify.

Targets come from a BA `NFR-n`, an existing SLO or config in the repo, or the user. A number with none of those sources is fabricated — write `TBD`. Cite the source in the Target cell (`NFR-2`, `config/slo.yaml`, user 2026-12-02).

```markdown
## Non-functionals
| Item | Target | How to verify | Status |
|------|--------|---------------|--------|
| Authentication | | who can call; unauthenticated result | Done / TBD / N/A |
| Authorization | | role or rule; forbidden result | |
| Validation and errors | shared envelope in API policy | invalid body → named code | |
| Audit | which actions write a trail | row exists after success; absent after reject | |
| Idempotency | per write endpoint | replay does not double-apply | |
| Timeouts and retries | per external call | timeout leaves local state unchanged | |
| Data consistency | what must commit together; max lag if eventual | race or partial failure leaves the named state | |
| Response time | e.g. p95 < TBD ms for the Must path | measurement method or TBD | |
| Throughput / concurrency | users or requests, or TBD | | |
| Scalability / capacity | data growth and what scales, or TBD | | |
| Availability | target or TBD | | |
| Reliability / recovery | behavior when a dependency is down; RPO/RTO only via P1-OPS | failure injection or reasoned path | |
| Cache | choice + invalidation, or N/A | stale read cannot break an AC | |
| Observability | signals for the failures this spec names | signal exists for each named failure | |
| Maintainability | fits existing module boundaries / ARCH-n; no new layer without ADR | G2 / G5 | |
| Compatibility | published contracts and schemas unchanged or migrated | consumer of the old contract still works | |
```

Performance rows may all be `TBD` on Quick. That is honest. Inventing "10k concurrent users" is not.

Security mechanism detail belongs in `security-design.md` when P0-SEC triggers. This table still states the target (who may call, what is audited) so a reader who skips the security section sees the requirement.

Backup RPO/RTO belong here only when P1-OPS includes backup. Otherwise N/A — "no production handoff yet."

Test coverage percentages and TDD are project decisions, not NFRs. Record them only if the project set them.

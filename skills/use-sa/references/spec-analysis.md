# Spec analysis and convergence

Read for **Analyze** (documents against each other, before or during build) and **Converge** (code against the approved spec, after build). Both are read-only: no edits to code, the brief, the Dev note, the QA note, or this spec's design text. Findings are appended to this topic's `sa.spec.md`.

## Inputs

Read only what exists. A missing artifact is a finding only when a downstream role already depends on it. Converge against a spec that is not `ready` checks only the designed IDs and states the spec `status` in **Compared**; it cannot pass G5 for blocked IDs.

| Artifact | Analyze | Converge |
|----------|---------|----------|
| `ba.brief.md` | yes | yes (AC meaning) |
| `sa.spec.md` design sections | yes | yes — the approved version; note `status` and the last `CHG-n` |
| `dev.impl.md` | when present | yes — AC → Implementation, `DEV-n`, `BLK-n` |
| Code | only for "design vs existing constraints" | yes — files Dev listed plus the boundaries the spec names (routes, schema/migrations, auth checks, error envelope, integration clients). Read `references/brownfield-investigation.md` |
| `qa.status.md` | when present (as evidence only) | when present (as evidence only) |

## Analyze — what to compare

| Pair | Check |
|------|-------|
| BR ↔ US / AC | Every Must `BR-n` has a Must AC; no AC outside its BR's scope |
| AC ↔ design | Every unblocked Must AC maps to an element; no element without an AC, NFR, or `D-n` (scope creep) |
| Architecture ↔ data | Every entity has one owning component; states match the brief plus tagged decisions |
| Architecture ↔ API | Every contract belongs to a component; errors use the one envelope; codes are Decisions |
| Architecture ↔ security | Every security `NFR-n`, sensitive field, and permission has a control (`SEC-n`) and an observable result |
| Spec ↔ Dev plan | `dev.impl.md` AC → Implementation matches the mapped elements; `BLK-n` and `DEV-n` are answered or open |
| Design ↔ existing constraints | Brownfield evidence, prior `D-n` / `ADR-n`, `ARCH-n` principles are respected or superseded by an ADR |
| Whole set | Contradictions, duplicates, unresolved assumptions on a Must path, terminology drift, missing failure handling (each call and write has a failure row) |

## Converge — what to look for

| Type | Meaning |
|------|---------|
| Deviation | Code differs from the spec. An accepted `DEV-n` already absorbed as `D-n` is not a finding; an accepted `DEV-n` not yet absorbed is a Low finding to SA |
| Missing requirement | A mapped Must AC has no implementing code |
| Contract mismatch | Path, field, type, status, or error code differs from the contract |
| Missing constraint | Unique / FK / check / idempotency / concurrency rule from the spec is absent |
| Unimplemented security control | A `SEC-n` or security NFR control is absent or bypassable |
| Unapproved design change | New route, table, dependency, service, or state with no spec entry and no accepted `DEV-n` |

Converge is architecture conformance. Code style and simplicity belong to `scrutinize-by-9arm`; vulnerability hunting belongs to `security-audit-by-cloudflare`; the release verdict belongs to `use-qa`.

Method is stated: `static read` (files opened) or `executed <command>` (only if run in this session). Do not run destructive or state-changing commands.

## Finding format

```markdown
## Analysis — YYYY-MM-DD            (or: ## Convergence review (G5) — YYYY-MM-DD)
- Compared: <artifacts + status / CHG-n>, files: <paths>
- Method: static read | executed <command>

| ID | Severity | Type | Affects | Explanation | Evidence | Impact | Recommended resolution | Route |
|----|----------|------|---------|-------------|----------|--------|------------------------|-------|
| F-1 | Critical | contradiction | US-1-AC2, API-1 | AC2 says reject; API-1 returns success | ba.brief.md US-1-AC2; sa.spec.md API-1 Errors | Dev would build the wrong outcome | Fix API-1 errors (Change impact) | SA |

- Result: G5 pass | fail   (Converge)  ·  G4 still pass | now fail   (Analyze)
- Not checked: <areas skipped and why>
```

`F-n` numbering continues across runs in the same spec. Never renumber; a resolved finding stays with `resolved by CHG-n`.

## Severity

SA finding severity is not QA bug severity. QA decides `S1`–`S4` on any bug it files.

| Severity | Use when |
|----------|----------|
| Critical | Building or keeping it as written violates a Must AC or `RULE-n`, loses or corrupts data, opens a security hole, or two Must sources contradict |
| High | A Must AC or contract cannot be built or tested without guessing; an unapproved change to a published contract; a security control missing on a non-exploitable path |
| Medium | Should-level gap; missing non-Must failure handling; terminology drift that can mislead |
| Low | Duplication or clarity with no behavior impact; accepted deviation not yet absorbed |

## Evidence

Every finding cites a path plus section, line, or symbol, or a note ID. A suspicion without evidence is an open question, not a finding.

## After the report

- Do not remediate in the same run unless the user authorizes it. Remediation is a Design run under Change impact (`CHG-n` resolves `F-n`). Exception: the Deep self-check inside a Design run fixes its own unsaved draft and records only what stays open.
- Analyze: a Critical or High finding against a `ready` spec sets `status: draft`.
- Converge: do not change Dev or QA status. Name who must act: Dev (code), SA (spec), BA (business).

# Architecture constitution

Project-level architecture principles and invariants that every feature spec must respect. Use in **Constitution** mode, and for the short **Constitution check** inside a Design spec when principles exist.

## Where it lives

- One topic for the project (`topic: architecture-constitution`, `us_ids: []`), resolved with the normal Resolve folder steps; a new one uses suffix `architecture-constitution`. Later updates reuse that folder.
- If the repo already keeps principles (ADR folder, `docs/architecture`, `AGENTS.md`, project rules), cite them as the source. Do not copy them into a second, drifting list.
- A project-wide file outside `note/` is written only at a path the user names.

## What a principle needs

Only rows backed by **evidence** (the repo already does it, a rule file states it) or an **approved decision** (user, or a user-approved `ADR-n`). Everything else is `proposed` and not binding until approved. A category with neither is `not established` — leave it out rather than invent a restriction. A row taken from existing evidence is `active` from the start, because the project already follows and enforces it; SA-proposed rows and user decisions without enforcement start `proposed`.

TDD, coverage percentages, and specific tools are project decisions. Record them only if the project made them.

Enforcement must name a real mechanism: a lint or type rule, a CI job, a test, an architecture test, or a review checklist. The G2 / G5 gates of `use-sa` count only for structural rules they can check from the spec and code (boundaries, ownership, dependency direction, contract shape) — never for test, coverage, or process rules. "Developers should" is not enforcement. A rule whose mechanism does not exist yet (for example a coverage target with no CI check) stays `proposed` and names what would enforce it.

```markdown
## Architecture constitution
- Sources inspected: <paths>
- Approved by: <user / ADR-n / none yet> on YYYY-MM-DD

| ID | Category | Rule | Rationale | Scope | Enforcement | Exceptions | Source | Status |
|----|----------|------|-----------|-------|-------------|------------|--------|--------|
| ARCH-1 | Dependency direction | Domain modules do not import web/framework modules | Keeps rules testable without the server | `src/domain/**` | import-lint rule in CI; G5 | none | `eslint.config.js` boundaries rule | active |
| ARCH-2 | Error handling | One error envelope for every HTTP API | Clients and QA assert one shape | all HTTP routes | G2 / G5 | legacy `/v0` until retired | `src/api/errors.ts` | active |
| ARCH-3 | Data ownership | Each table has one owning module that writes it | Prevents cross-module write races | all tables | review checklist; G2 | read replicas | proposed by SA | proposed |
```

Categories to consider (only when evidence or an approved decision exists):
architectural style and layering · domain and application boundaries · dependency direction · module and service ownership · database ownership · API standards · security principles · data integrity · error handling · observability · performance expectations · testing strategy · backward compatibility.

## Changing a principle

- `proposed` → `active` only when the user (directly or through a user-approved ADR) approves it and its enforcement exists; record who and when.
- Changing or retiring an `active` row follows SA Change impact: `CHG-n`, never renumber, mark superseded. Feature specs that cited it are named for re-read.

## Constitution check (inside a Design spec)

```markdown
## Constitution check
Source: note/…-architecture-constitution/sa.spec.md (+ repo rules)

| Principle | Applies | Design complies | Conflict / waiver |
|-----------|---------|-----------------|-------------------|
| ARCH-1 | yes | yes — new rule lives in `src/domain/cancel.ts` | |
| ARCH-2 | yes | no | waiver needs ADR-n, or fix the design |
```

An unwaived conflict fails G2. A waiver is a user-approved `ADR-n` that cites the principle.

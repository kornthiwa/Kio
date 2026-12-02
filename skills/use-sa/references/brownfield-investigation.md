# Brownfield investigation

Read when the feature touches an existing system, and always in Converge mode. Read-only. The output is the spec's **Existing architecture** section: what is there, with evidence, before anything is proposed.

## Depth

Inspect the areas the Must ACs touch and their direct boundaries (callers, stores, auth, contracts). Do not catalogue the whole repo. An area you did not open is written `not inspected`, never described from memory or from what such projects usually contain.

## Where to look

| Area | Look at | Record |
|------|---------|--------|
| Structure and stack | Manifests (`package.json`, `Cargo.toml`, `go.mod`, `pyproject.toml`, `*.csproj`, …), top-level folders | Language, framework, versions that constrain the design |
| Architecture and boundaries | Entry points, module/package layout, import direction | Layering actually used; which module owns the touched behavior |
| Data | Migrations, schema files, ORM models | Tables/entities touched, owner, constraints already present |
| API contracts | Route definitions, OpenAPI / proto files, error middleware | Existing route family, error envelope, versioning, pagination style |
| AuthN / AuthZ | Middleware, guards, policy files, role enums | Mechanism and where checks happen |
| Integrations | Client modules, config keys (names only) | External systems, timeout/retry already used |
| Error handling | Error types, global handlers | How failures surface to callers |
| Logging / monitoring | Logger setup, metrics, tracing config | Fields, correlation id, what is never logged |
| Testing conventions | Test folders, runners, CI config | Where Dev's tests will live; what CI enforces |
| Deployment / infra | Dockerfile, CI/CD, IaC | Deploy unit and constraints (no new service if one deploy unit) |
| Prior decisions | ADR folders, `docs/architecture`, `note/*/sa.spec.md` (`D-n`, `ADR-n`, `ARCH-n`), `AGENTS.md` / `CLAUDE.md`, project rules | Decisions and principles still in force |
| Technical debt | Only near the touched code: TODOs, deprecated APIs, known workarounds | Only what blocks or endangers this change |

Never record secret values. Config keys and env var names only.

## Output

```markdown
## Existing architecture
| Area | Finding | Evidence | Impact on this change |
|------|---------|----------|-----------------------|
| Data | `orders` table, status enum Verified/Dispensed | `db/migrations/0042_orders.sql` | Reuse; new state needs a migration |
| AuthZ | Role guard on route group | `src/api/middleware/auth.ts` `requireRole` | Extend; no second scheme |
| Testing | not inspected | — | Dev to confirm |

### Change classification
| Item | Class | Why |
|------|-------|-----|
| Add cancel transition | Required | US-2-AC1 |
| Rename `status` column | Optional improvement | Readability only — not in Dev handoff unless approved |
| Error envelope | Unchanged | Reused as-is |

### Compatibility
| Published contract or schema | Change | Compatible? | Path if not |
|------------------------------|--------|-------------|-------------|
| `POST /orders` response | add optional field | yes | — |
```

## Rules

- Preserve working conventions even if another pattern looks cleaner. Departing from a convention needs a `D-n` with the reason.
- Never redesign to fit a preferred pattern. A full redesign is a recommendation unless the user asked for it.
- Prefer incremental, backward-compatible change. Breaking a published contract or schema needs a migration path (expand → migrate → contract) and an ADR.
- Technical debt is a finding only when it blocks or risks this change; otherwise leave it out.
- A prior `D-n` / `ADR-n` / `ARCH-n` still in force binds this design. Contradicting it is a new ADR that supersedes it, not a silent change.

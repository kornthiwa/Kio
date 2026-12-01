# Architecture section

Use when P0-A triggers. Default when it does not: one deployable, one datastore, synchronous — record that on the Skipped row instead of writing this section.

Prefer a short Mermaid diagram plus the tables. The diagram shows who talks to whom. The tables say what each part owns so Dev does not redraw boundaries.

Emit this section:

## Architecture

### Diagram

```mermaid
flowchart LR
  actor[Actor] --> app[App]
  app --> db[(Database)]
  app --> ext[External]
```

### Components
| Component | Responsibility | Does not own |
|-----------|----------------|--------------|
| | | |

### Reuse
| Need (from Must ACs) | Existing to extend | New piece | Why existing is not enough |
|----------------------|--------------------|-----------|----------------------------|
| | | none / name | or: greenfield — none |

Prefer a row that extends an existing module, service, table, or endpoint family. A blank "Existing to extend" on a non-greenfield system needs a reason. Do not add a shared/common platform row unless two Must callers need it now, or an ADR says why.

Function-level utils and DRY in code are out of scope here — Dev owns those.

### Dependencies
| From | To | Sync or async | Why |
|------|----|---------------|-----|
| | | sync | |

### Deployment boundary
- Deployable units: (e.g. one process)
- Trust boundary: (who is outside the app)
- What is intentionally not split:

### Technology
| Concern | Choice or TBD | Why | Decision |
|---------|---------------|-----|----------|
| Runtime | | | |
| Datastore | | | |
| Messaging | none / TBD | | |

Technology the user did not constrain stays `TBD` plus an owner. Do not pick PostgreSQL, Redis, or a cloud vendor just to fill the cell. A filled choice that is hard to reverse becomes an ADR.

If more than one architecture could satisfy the ACs, compare them in Alternatives and point the chosen row at an ADR. Read `references/architecture-patterns.md` before recommending a split into services.

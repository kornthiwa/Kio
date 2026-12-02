# Architecture section

Use when P0-A triggers. Default when it does not: Brownfield — the existing style; Greenfield — one deployable, one datastore, synchronous. Record that on the Skipped row instead of writing this section.

Prefer a short Mermaid diagram plus the tables. The diagram shows who talks to whom. The tables say what each part owns so Dev does not redraw boundaries. In Brownfield, the diagram marks what is new or changed; unchanged parts are context, not redesign.

Emit this section:

## Architecture

### Context
Who and what sits outside the system boundary (actors, external systems, trust edges). One line or a small diagram.

### Diagram

```mermaid
flowchart LR
  actor[Actor] --> app[App]
  app --> db[(Database)]
  app --> ext[External]
```

### Components
| Component | Change | Responsibility | Owns data | Does not own |
|-----------|--------|----------------|-----------|--------------|
| | existing / changed / new | | DATA-n or none | |

One owning component per entity. A table two components both write is a G2 fail unless a Decision says why.

### Reuse
| Need (from Must ACs) | Existing to extend | New piece | Why existing is not enough |
|----------------------|--------------------|-----------|----------------------------|
| | | none / name | or: greenfield — none |

Prefer a row that extends an existing module, service, table, or endpoint family. A blank "Existing to extend" on a non-greenfield system needs a reason. Do not add a shared/common platform row unless two Must callers need it now, or an ADR says why.

Function-level utils and DRY in code are out of scope here — Dev owns those.

### Dependencies
| From | To | Sync or async | Allowed direction? | Why |
|------|----|---------------|--------------------|-----|
| | | sync | yes — per ARCH-n / existing layering | |

No cycles. A dependency that runs against the existing layering or an `ARCH-n` needs an ADR or a different design.

### Module / file boundaries
Brownfield: the modules or folders where each component lives (from investigation evidence). Greenfield: the component names only — Dev chooses files inside them.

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

Technology the user did not constrain and the repo does not already use stays `TBD` plus an owner. Do not pick PostgreSQL, Redis, or a cloud vendor just to fill the cell. A filled choice that is hard to reverse becomes an ADR.

If more than one architecture could satisfy the ACs, compare them in Alternatives and point the chosen row at an ADR. Read `references/architecture-patterns.md` before recommending a split into services.

# Security design section

Use when P0-SEC triggers. Otherwise one line per concern under **Security and reliability** is enough — do not paste this section as a wall of TBDs.

This is design-time structure, not a penetration test and not production code. Read `references/security-principles.md` before inventing a token scheme. A code audit belongs to `security-audit-by-cloudflare`, not this skill.

Map BA actors to principals only as Decisions. If the brief does not say who is forbidden, ask BA or mark the rule TBD. Do not invent "only pharmacists" as a Requirement when the story merely uses a pharmacist as the actor.

```markdown
## Security and reliability

### Risk register
Rate only the risks this design actually has. Rating is SA judgment; give the basis in a few words.

| Risk | Category | Impact | Likelihood | Priority | Control | ID | QA expectation |
|------|----------|--------|------------|----------|---------|----|----------------|
| User reads another tenant's orders | Tenant isolation | H | M | 1 | Every query filtered by tenant from the session, not the request | SEC-1 | Cross-tenant id → 404, no data |
| Double confirm under retry | Idempotency / race | H | M | 1 | D-3 key + conditional update | SEC-2 | Same key twice → one record |

Priority: 1 = H impact with M/H likelihood; 2 = H impact low likelihood, or M impact M/H likelihood; 3 = the rest.

Categories to consider: authentication · authorization · tenant isolation · privilege escalation · sensitive data exposure · input validation · injection · secret management · audit trail · rate limiting · race conditions · transaction integrity · cache invalidation · failure recovery · idempotency · timeout, retry, and cancellation. Omit categories that do not apply; say `N/A — <why>` for any a reader would expect.

### Trust boundary
- Inside:
- Outside:
- Data that crosses:

### Authentication
- Who proves identity:
- Flow: (login, session, service credential) — Decision or TBD
- Token or session lifetime: TBD is acceptable
- What happens when the credential expires mid-action:

### Authorization
| Action | Allowed principal | Refused principal → result | Source |
|--------|-------------------|----------------------------|--------|
| | | | Requirement US-… or Decision D-n |

### Sensitive data
| Field | Why sensitive | At rest | In transit | In logs |
|-------|---------------|---------|------------|---------|
| | | encrypt / N/A | TLS / N/A | redact |

### Secrets
- Which secrets exist (names and purpose only):
- Where they live: not in the spec, not in source
- Rotation: TBD or a stated approach

### Input and injection
- Validation site: (API boundary)
- Untrusted data is not concatenated into queries, commands, or HTML — state the binding approach at design level

### Abuse and load
- Rate limit: target or TBD (public / multi-tenant); N/A for a single internal caller
- Timeout, retry, cancellation: per external call — who cancels, what state remains

### Audit
- Events recorded:
- Who can read the trail:
- What is not stored (secrets, full clinical payload) :
```

Every Priority 1 risk has a control and a QA expectation, or G2 fails. Clinical, payment, and credential fields cannot be "logs: TBD" on a Deep spec that is `ready`. Say redact, or block readiness.

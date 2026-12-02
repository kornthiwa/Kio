# Intent and clarification

Read on a Design run before G1. The goal is to design for what the business is trying to achieve, not only for the sentences in the brief — without turning SA inference into a requirement.

## Intent analysis

Fill the spec's **Business intent** section from the brief. Each row names its source. SA inference is `A-n`, never a BA ID.

| Item | Ask yourself | Source to cite |
|------|--------------|----------------|
| Business context | Where does this sit in the business; what happens today | BA Problem / BO |
| Goals | Which objective does this serve | `BO-n` |
| Problem | What hurts, for whom | BA Problem |
| Why | Why now; what goes wrong without it | BA Problem / BO success measure |
| What | The capability, in one sentence | `BR-n` |
| Expected outcome | What is observably different when done | BO success measure, Must ACs |
| Actors / stakeholders | Who acts, who is affected | BA Actors |
| Constraints | Business limits (regulation, deadline, platform policy, cost) | BA rule / NFR / Assumption |
| Scope / out of scope | What this change must not touch | BA Scope |
| Business rules | Which `RULE-n` the design must enforce | `RULE-n` |
| Success criteria | How acceptance is decided | Must ACs, NFR measures |
| Assumptions / dependencies | What must be true that nobody confirmed | `A-n`, external systems |

If the restated intent and the ACs disagree (the AC would pass but the objective would not be met), that is a **business** gap. Ask BA. Do not quietly design for the objective instead of the AC.

## Gap checklist

Run against every unblocked Must AC and every rule the design relies on.

| Gap | Looks like | Check |
|-----|------------|-------|
| Ambiguous | A word with two readings ("reject", "recent", "owner") | Could two engineers build different behavior from it? |
| Missing rule | A decision point with no `RULE-n` (who wins, what limit) | Does a branch in the flow have no stated outcome? |
| Conflict | Two IDs require opposite behavior | Can both ACs pass in the same build? |
| Missing failure path | An external call, write, or state change with no failure outcome | Each call/write: timeout, reject, duplicate, partial |
| Missing authorization | An action with no "who may / who may not" | Each action in the flow vs the BA permission matrix |
| Missing data constraint | Uniqueness, required, retention, sensitivity unstated | Each stored field the AC depends on |
| Missing NFR | A quality the design depends on is unstated (latency for a sync call, volume for a store) | Only flag when the design choice changes with the answer |
| Terminology | One thing, two names (or one name, two things) across notes | Same entity, same word in brief, spec, code |

## Classify each gap

| Class | Meaning | Action |
|-------|---------|--------|
| Discoverable | The repo, a note, or a doc already answers it | Read it. Cite the path. Do not ask |
| Technical | SA authority (status code, key, retry, layering) | Decide as `D-n` with rationale, or list as an open decision with owner |
| Business | Rule, permission, priority, outcome, policy | Open question to BA. Dependent IDs stay blocked |
| Out of scope | Not needed for any Must AC in this slice | Note once under Open decisions; do not ask now |

## Prioritize

Ask in this order; within a level, higher business impact first.

1. Safety, security, privacy, or data loss
2. Blocks a Must AC from being designed
3. Changes a hard-to-reverse architecture choice (datastore, service split, sync vs event)
4. Changes a contract Dev codes against (fields, states, errors)
5. NFR target that changes the design
6. Everything else

## Ask

One question per message:

```markdown
**Question:** <one question>
- Affects: <IDs>
- Why it matters: <the design or risk that changes>
- Options (if known): <A / B>
- If unanswered: <IDs stay blocked> | <proposed A-n the user may accept>
```

- G1 fails for every Must AC → persist a `blocked` spec (intent, blocked list) and ask.
- Otherwise design the unblocked subset, persist, and put the single top question last.
- Keep the remaining questions in the spec's **Open decisions** with priority, so the next turn continues the queue instead of re-deriving it.

## Record answers

- Technical answer → `D-n` citing the user.
- Business answer given to SA → `A-n` "confirmed by user YYYY-MM-DD, pending BA record". Recommend BA update the brief (BA owns `Q-n` and any `CR-n`).
- New business question → `→ BA: <question>` with no ID.

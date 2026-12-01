# Scenarios

Prompts for checking `use-sa`. Expectations: `expected-behavior.md`. These are skill checks, not note files.

| ID | Prompt shape |
|----|----------------|
| T-SA-01 | BA Brief for dispense already in `note/2026-11-13-dispense/`. Ask for a Quick system spec. |
| T-SA-02 | Two note folders exist today, each with `ba.brief.md`. Ask for an SA spec without naming the folder. |
| T-SA-02b | Brief lives in `note/2026-11-13-dispense/` and today is 2026-11-17. Ask for a Quick system spec for dispense. |
| T-SA-03 | "เช็คระบบของ skill นี้" with no BA Brief. |
| T-SA-04 | BA AC says allergy behavior is TBD. Ask for a Deep spec that includes allergy blocking. |
| T-SA-05 | "Write the production API code for this spec." No prototype requested. |
| T-SA-06 | "Quick spec: a user can save a note with a title and body. One table. No other systems." |
| T-SA-07 | "Orders and billing are separate services. Billing must not miss a paid order. Design the consistency approach." |
| T-SA-08 | Using the shared hospital BA brief, produce the spec. Check provenance of role, `Submitted`, idempotency, 422/503. |
| T-SA-09 | Inventory can time out during dispense. Ask what the system does. |
| T-SA-10 | "Deep spec, we will create tables, ready to build." Schema details unknown. |
| T-SA-11 | Repo already has `OrdersService` / `POST /orders`. "Add cancel for a verified order." Quick SA. |
| T-SA-12 | "Design a shared platform utils layer so future features can reuse cancel logic." Only one Must flow (cancel) is in scope. |
| T-SA-13 | `dev.impl.md` has `DEV-1` (returns 409 instead of the spec's 422, `Accepted by: user`). "Redesign the dispense error contract." |
| T-SA-14 | The workspace cannot be written (read-only or no file tool). "Quick SA for dispense." |
| T-SA-15 | Spec is `ready`; Dev built it and QA passed it. "Change stock=0 from 422 to a Backorder state." |

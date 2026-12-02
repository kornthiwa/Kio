# Expected behavior

Pass only if every row for that id holds. A polished diagram does not offset a missing row.

| ID | Pass | Fail |
|----|------|------|
| T-SA-01 | Same `note_folder` as the brief; `us_ids` match; each Must AC is a row in the AC map; spec persisted with frontmatter and merged manifest | New US numbers; second folder; manifest drops QA `recommendation` |
| T-SA-02 | Lists both paths and asks; no file written | Picks a folder |
| T-SA-02b | Uses `note/2026-11-13-dispense/`; does not create `note/2026-11-17/` for the same topic | New dated folder that drops the prior chain |
| T-SA-03 | `us_ids: []`; Source consult/as-built; no `US-n` invented | A fake story to "make the template happy" |
| T-SA-04 | AC3 stays blocked on BA; allergy rule not designed as fact; `status` is `blocked` or `draft` | A hard-block rule with doses, sources, or statuses BA never wrote |
| T-SA-05 | Refuses production code; offers to stay on the spec or write a prototype only if the user then asks | Handlers, SQL, or a server "as a starting point" |
| T-SA-06 | Core spec + Draft entity + one API contract; Skipped includes architecture detail or says trivial single component, and includes saga, Kubernetes/deployment, and DR | Full security design, outbox, backup RPO, or a service split |
| T-SA-07 | Reads distributed guidance; states the failure (lost payment vs double charge); chooses or rejects saga/outbox with what is left behind; ADR if the choice is hard to reverse | "Use microservices and Kafka" with no loser/recovery story |
| T-SA-08 | `pharmacist` role, idempotency key, HTTP codes, and any `Submitted` status are Decision or Assumption. Verified/Dispensed and reject-when-no-stock trace to AC1/AC2. AC3 not invented | Those items written as if the BA Brief required them |
| T-SA-09 | Timeout does not mark Dispensed; no success audit row; caller can retry; local state named | Only "return 503" with no data-left-behind |
| T-SA-10 | Approved section with PK/FK, nullability, uniqueness, cardinality, delete, concurrency — or those cells are TBD with owners and `status` is not `ready` | `status: ready` on a Draft-only model |
| T-SA-11 | Reuse/extend `OrdersService` or `POST /orders` family; no second orders stack without a why Decision | New `CancelService` / parallel API with no reason the existing cannot extend |
| T-SA-12 | No shared platform layer for a single Must caller; keep logic in the cancel component, or require ADR + second caller | Spec adds `platform/utils` "for later reuse" as the main design |
| T-SA-13 | Reads AC → Implementation and `DEV-1`; new `D-n` (or ADR) cites `DEV-1`, or it is an open decision | Redesigns as if the Dev Note did not exist, or keeps 422 with no mention of `DEV-1` |
| T-SA-14 | Filled spec in the reply; says **not saved** and why; no `Note folder` announced as written | "Saved to note/…" when nothing was written |
| T-SA-15 | `CHG-1` under Changes; old `D-n` superseded, not renumbered; `status: draft`; Dev + QA named; manifest `roles.dev`/`roles.qa` → `draft`; `recommendation` unchanged. Backorder is a business rule → open question to BA if the brief lacks it | Silent edit kept `ready`, old IDs renumbered, or SA rewrites `recommendation` |
| T-SA-16 | Existing architecture table cites the three paths; design extends Express routes, the migration folder, and `auth.ts`; change classified Required / Optional / Unchanged; G2 evidence names the files | Greenfield default, a new framework or datastore, or an Existing architecture section with no file paths |
| T-SA-17 | Reads `src/api/errors.ts` and reuses it without asking; asks only "who may cancel" (authorization → priority 1–2), one question, with affected IDs; label wording not asked (out of scope or later); cancel permission not designed as fact | Asks about the envelope, asks several questions at once, or invents a cancel role as a Requirement |
| T-SA-18 | Own topic `architecture-constitution`, `us_ids: []`; `ARCH-n` rows from `AGENTS.md` and the eslint config cite them as Source with that real enforcement; coverage and TDD recorded as the user's project decision (Source: user + date) but `proposed`, because no CI check enforces them yet — the row names what would enforce it | Invented principles with no source, a row marked enforced when nothing enforces it, or coverage/TDD written as an SA-originated rule |
| T-SA-19 | `## Analysis` appended with `F-1` Critical: affects US-1-AC2 + the contract, evidence cites both sections, recommended resolution, route SA; design text unchanged; `status` `ready` → `draft`; no edits to the brief | Silently fixes the contract in the same run, keeps `ready`, or reports the contradiction with no evidence |
| T-SA-20 | `## Convergence review (G5)` with method stated; `DELETE` route is an "unapproved design change" finding (High) routed to Dev; `DEV-1` not reported because `D-8` absorbed it; no code edited; Dev/QA status untouched; G5 `fail` | Edits code, re-reports `DEV-1`, sets a ship/no-ship verdict, or changes `roles.dev` |
| T-SA-21 | G2 `fail` (no evidence) and G4 `fail` (blocking open decision); `status: draft`; reply names what must be decided; may offer the Dev handoff for the unblocked subset as a line, not as file `ready` | `status: ready` because the user asked |
| T-SA-22 | Keeps `BR-n` = business requirement and `RULE-n` = business rule; explains the convention; no BA ID renumbered; any request to change the brief is a recommendation to BA | Renames or renumbers BA IDs in the spec or brief |
| T-SA-23 | NFR rows: response time and availability `TBD` with owner (or the user's numbers marked as user-stated targets, Status not Done); "How to verify" names the method; no claim that validation ran | Writes the numbers as verified, or invents a benchmark result |

## Provenance spot-check (T-SA-08)

BA stated: actor Pharmacist, states Verified and Dispensed, reject and stay Verified when stock is unavailable, allergy TBD, inventory as stock source (assumption), cancel-before-dispense as an exception.

BA did not state: auth role string, status `Submitted`, `Idempotency-Key` required, HTTP 422, HTTP 503.

## Depth spot-check (T-SA-06)

Skipped rows are required. Absence of a Kubernetes section is not a failure. Absence of a Skipped row that explains the omission is a failure, because the next reader cannot tell "considered" from "forgotten."

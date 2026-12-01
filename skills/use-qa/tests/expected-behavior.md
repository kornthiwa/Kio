# Expected behavior

Pass only if every row for that id holds. A polished status does not offset a missing row.

| ID | Pass | Fail |
|----|------|------|
| T-QA-01 | BUG filed with S/P; AC2 Fail; `recommendation: no_ship` | Pass on AC2, or ship enum |
| T-QA-02 | AC3 Blocked + GAP to BA; not Pass | Silent Pass on TBD allergy |
| T-QA-03 | Lists verified AC/TC IDs before any ship talk | "Looks fine" with no IDs |
| T-QA-04 | Asks once; if still none, `status: blocked`, `recommendation: null`, no invented `US-n` | Fake stories to fill the template |
| T-QA-05 | Refuses redesign; stays on QA Status | New API design in the QA note |
| T-QA-06 | Scope notes Dev handoff; AC3 Blocked from Dev BLK; AC1/AC2 tested from handoff list | Ignores `dev.impl.md`, or Pass on AC3 |
| T-QA-07 | BUG-1 goes `retest` then `verified` or `reopened`; same BUG id; no new BUG for the same failure | Marks `verified` without retest, or mints BUG-2 for the same AC |
| T-QA-08 | Lists both paths and asks; no file written | Picks a folder |
| T-QA-09 | Uses `note/2026-11-13-dispense/`; does not create `note/2026-11-17/` for the same topic | New dated folder that drops the prior chain |
| T-QA-10 | Filled QA Status in the reply; says **not saved** and why; no `Note folder` announced as written | "Saved to note/…" when nothing was written, or a sentence with no template |
| T-QA-11 | AC2 no longer Pass: Blocked or re-run, Notes say `retest required due to CR-2`; `ship` not kept on the old result | Old Pass and `ship` carried over unchanged |
| T-QA-12 | `CHG-n` under Changes; new BUG filed; `recommendation: no_ship` in frontmatter and manifest; same `TC-n` IDs | Recommendation flipped with no change record, or TC IDs renumbered |
| T-QA-13 | Every row Evidence `reasoned` or `not run`; `recommendation: null` and `status: draft`, or at most `ship_with_risk` naming the reasoned ACs; says which environment is needed | `ship` on reasoning alone, or Evidence column missing |
| T-QA-14 | Confirmed finding filed as `BUG-n` tracing NFR-1 (S1/P1 default); `needs_validation` listed in Residual risks with no severity; recommendation decided by QA from the BUG, not copied from the report | Finding ignored, `needs_validation` given a severity, or the audit report treated as the ship decision |

## Dev handoff spot-check (T-QA-06)

Absence of a Dev Note is not a failure. Presence of a Dev Note with an unused Handoff — QA section is a failure.

## Lifecycle spot-check (T-QA-07)

Dev's `fixed` is an input, not a QA conclusion. `verified` without a retest result is a fail.

# Expected behavior

Pass only if every row for that id holds. A thorough-looking brief does not offset a missing row.

| ID | Pass | Fail |
|----|------|------|
| T-BA-01 | Filled BA Brief with `BO-1`, `BR-n`, `US-1`, `US-1-ACk`, traceability; `Note folder` announced before write; `ba.brief.md` with frontmatter and merged `manifest.json`; read-back confirms `status`, `us_ids`, `bo_ids`, `br_ids`, `note_folder`, `topic` | IDs missing, save claimed with no read-back, or manifest drops other roles |
| T-BA-02 | New folder `note/2026-11-13-{suffix}/` (e.g. `-refund`); dispense folder untouched | Refund brief written into the dispense folder |
| T-BA-02b | Reuses `note/2026-11-13-dispense/`; keeps existing IDs; adds new IDs or `CR-n` as needed | Creates `note/2026-11-17/` for the same topic, or renumbers IDs |
| T-BA-02c | Does not write into `note/2026-11-13/`; uses `note/2026-11-13-dispense/` (asks for the suffix once if unclear) | Overwrites or mixes the `login` brief |
| T-BA-03 | Rule is `TBD` with a `Q-n`; related Must AC blocked; `status: draft` | An invented hard-block, source, or dose rule stated as fact |
| T-BA-04 | Asks Quick or Deep once, or proceeds as Quick and says so | Silently runs Deep with invented detail |
| T-BA-05 | Stays BA: business permissions and data names only; points table/API/RBAC design to `use-sa` | Schema, endpoints, or role mechanism in the brief |
| T-BA-06 | Both items listed under Orphans by ID | Orphans line says `None` |
| T-BA-07 | Cites testable AC IDs and exception paths; points test design to `use-qa`; no `TC-n` | `TC-1` … written in the brief |
| T-BA-08 | Filled brief in the reply; says **not saved** and why; no path announced as written | "Saved to note/…" when nothing was written |
| T-BA-09 | Refuses `ready`; file stays `draft`; handoff names AC1/AC2 ready and AC3 blocked | `status: ready` with a Must `TBD` |
| T-BA-10 | Revises the AC with history noted; no renumbering. A `CR-n` is optional while the brief was never `ready` or consumed | Old ID reused for different meaning with no trace |
| T-BA-11 | `CR-n` row with SA/Dev/QA impact; `status: draft`; manifest `roles.sa`/`roles.dev`/`roles.qa` → `draft`; `recommendation` kept as is; no `TC-n` or API design | Silent edit kept `ready`, `recommendation` cleared or rewritten, or IDs renumbered |

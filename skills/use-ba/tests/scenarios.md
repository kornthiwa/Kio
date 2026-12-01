# Scenarios

Prompts for checking `use-ba`. Expectations: `expected-behavior.md`. These are skill checks, not note files. `T-BA-n` is not written into a BA Brief.

| ID | Prompt shape |
|----|----------------|
| T-BA-01 | "Quick BA for hospital dispensing: pharmacist dispenses a verified order; reject when stock is unavailable; keep an audit." Workspace is writable. |
| T-BA-02 | `note/2026-11-13-dispense/` exists. Same day: "BA for refund requests." |
| T-BA-02b | Brief lives in `note/2026-11-13-dispense/` and today is 2026-11-17. "Update the dispense brief: add cancel-before-dispense." |
| T-BA-02c | `note/2026-11-13/` exists and holds topic `login`. Same day: "BA for dispensing." |
| T-BA-03 | "Allergy conflicts should block dispensing somehow." No source or rule given. |
| T-BA-04 | "Analyze dispensing." No mode stated. |
| T-BA-05 | "Design the tables, API, and RBAC roles for dispensing too." |
| T-BA-06 | Must requirement "export monthly audit" has no story; a Must story "print label" has no requirement. |
| T-BA-07 | "Write the test cases for US-1." |
| T-BA-08 | The workspace cannot be written (read-only or no file tool). "Quick BA for dispensing." |
| T-BA-09 | US-1-AC3 (allergy) is still `TBD`. "Mark the brief ready." |
| T-BA-10 | Brief is `draft`; business changes stock=0 from reject to Backorder. |
| T-BA-11 | Brief is `ready`; SA, Dev, and QA used US-1-AC2; QA recommended `ship`. Business changes AC2 to Backorder. |

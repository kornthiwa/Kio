# Note lookback contract

Workspace root (not inside `Kio/` unless that is the workspace):

```text
note/YYYY-MM-DD/
  ba.brief.md
  sa.spec.md
  dev.impl.md
  qa.status.md
  manifest.json
```

Multi-topic same day: `note/YYYY-MM-DD-{suffix}/`  
Same topic on a later day: reuse the original folder (do not open a new dated folder that drops the chain). Resolve by topic match — not “exactly one folder today”.

Install copies this folder to the project as `templates/note/` (schema + this README).

## Resolve folder (canonical — `use-ba` / `use-sa` / `use-dev` / `use-qa` copy steps 1–6 verbatim)

1. If the user names a folder, or a note for this work states `Note folder:` → use that path
2. Else search `<workspace-root>/note/` for role files (`ba.brief.md`, `sa.spec.md`, `dev.impl.md`, `qa.status.md`) in any `YYYY-MM-DD/` or `YYYY-MM-DD-*/` (not only today)
3. Prefer folders whose topic (folder suffix, frontmatter `topic`, or `manifest.topic`) matches this work. Prefer today's date when several match
4. **One** matching folder → use it, even when its date is not today
5. **Several** matches, or the only folder found is a different topic → list paths and ask (BA starting a clearly new topic skips to step 6). Do not guess. Do not write yet
6. **None** → `note/YYYY-MM-DD/` if that path does not exist; otherwise `note/YYYY-MM-DD-{suffix}/` (short kebab topic; ask once if unclear). Never write a second topic into an existing folder

Each skill keeps its own copy so it works without this folder installed. Change all four skills and this list together, then run `scripts/check-skills.ps1` / `check-skills.sh` from the Kio repo — it fails when the copies differ.

## IDs

Always hyphenated: `BO-1` `BR-1` `RULE-1` `NFR-1` `US-1` `US-1-AC1` `CR-1` `A-1` `Q-1` `EX-1` (BA) · `D-1` `ADR-1` (SA) · `API-1` `DATA-1` `SEC-1` `INT-1` `F-1` (SA, optional, spec-local) · `ARCH-1` (SA, project principles in the `architecture-constitution` topic only) · `DEV-1` `BLK-1` (Dev) · `TC-01` `BUG-1` `GAP-1` (QA) · `CHG-1` (SA/Dev/QA, note-local).

`BR` is a business **requirement**; business rules are `RULE`. Spec-local and note-local IDs never go into `us_ids`, `bo_ids`, or `br_ids`.

## Frontmatter (every role file)

See `frontmatter.schema.json`.

```yaml
---
topic: dispense
date: 2026-11-13
role: ba          # ba | sa | dev | qa
status: ready     # draft | ready | blocked
us_ids: [US-1]    # prefer US-n; [] OK for consults
bo_ids: [BO-1]    # optional; BA objectives, same IDs as the brief
br_ids: [BR-1]    # optional; BA requirements (not RULE-n)
note_folder: note/2026-11-13-dispense
recommendation: null   # qa only: ship | ship_with_risk | no_ship | null
---
```

## manifest.json

Machine-readable index for week scans / tooling. Writers **merge** updates — never wipe other roles; preserve `recommendation` and unknown keys.

See `manifest.schema.json`. Optional `"$schema": "templates/note/manifest.schema.json"`.

Validate:

```powershell
& path\to\Kio\scripts\validate-notes.ps1 -Target "C:\path\to\project"
```

```bash
path/to/Kio/scripts/validate-notes.sh /path/to/project
```

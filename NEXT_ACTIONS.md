# Next actions

| # | Action | Owner | Required input | Done criteria |
|---|--------|-------|----------------|---------------|
| 1 | Content-collate the HQ Drive master (v42, modified 2026-12-01) against the GitHub snapshot and record differences | HQ | Drive master content | Difference recorded in manifest/ |
| 2 | Content-collate Drive masters for 16-50 (v79), 51-100 (v81), commercial (v35), CORE (v34) against snapshot indexes | Each division | Drive master content | Per-division difference recorded in divisions/ |
| 3 | Verify PR #1 and branch detail of atelier-hama-automation, and the migration branch of hama-skills-md | HQ | GitHub read access | Current state recorded in manifest/ |
| 4 | Prepare the Windows operator pack for unrecovered machine evidence (S01, queue, claim) | CORE | Existing diagnostics in the snapshot | recovery/ pack ready to hand over |
| 5 | Commercial owner collates current media state per case in the source system (status only is recorded here) | Commercial execution | Current media state | Collation date and status recorded, no case content in this repo |
| 6 | Connect this repository in Codex | Owner (separate) | Repository URL | Owner reports connection complete; until then Codex is recorded as not connected |

Rules: existing STOPs and the research commercial HOLD stay in force.
No new recurring jobs, no re-enabling disabled jobs, no extra paid services.
Unretrieved items are never recorded as completed.

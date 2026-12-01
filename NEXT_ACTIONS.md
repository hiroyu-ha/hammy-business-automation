# Next actions

Done on 2026-12-01: version-level content collation of all five Drive
masters (manifest/collation-details-20261201.md), hash-measured FLEET
and STATUS_ALL collation, source repository state checks, the Windows
operator pack (operations/windows-operator-pack.md), and the
independent review with its fixes applied
(acceptance/tsukkomi-review-20261201.md).

| # | Action | Owner | Required input | Done criteria |
|---|--------|-------|----------------|---------------|
| 1 | Per-business line-level diff: businesses 35/44 intake I/O and claim; businesses 41/45 current state (absent from v79); business 20 production append method, owner, claim | 16-50 division sources | Current source records in the source systems | Each business marked retrieved with evidence, or explicitly not retrieved |
| 2 | Identify the branch carrying the fixed history in hama-skills-md (commits are reachable by SHA; branch name unknown) and confirm whether 4f72bab is its tip | HQ | A tool that can list branches | Branch name and tip recorded in manifest/ |
| 3 | Windows side returns the 11 original records in the operator pack | Windows operator (owner side) | operations/windows-operator-pack.md | Each record verified against its hash, or marked not retrieved |
| 4 | Confirm the recurring jobs' current state in the job system itself (records conflict: 7 enabled at 2026-11-30 02:16 peek, 7 active at the 2026-11-30 checkpoint, 6 active + intensive ended in the 2026-12-01 HQ tail record) | HQ | Job system access | Per-job current state recorded with retrieval date; no job created or re-enabled |
| 5 | Commercial owner collates current media state per case in the source system, including the linked tracking spreadsheet (status only is recorded here) | Commercial execution | Current media state | Collation date and status recorded, no case content in this repo |
| 6 | Per-division isolated round-trip tests (items 17, 18 of the checklist) | Each division | Division sources | Test evidence recorded per division |
| 7 | Connect this repository in Codex | Done 2026-12-01 | Repository URL | Environment hammy-business-automation created and published; clarify task started (ID 6b0eda1f-eff8-83e8-b3d0-cbb87e6bd016). Next: read Codex returns in codex/returns/ and collate them |

Rules: existing STOPs and the research commercial HOLD stay in force.
No new recurring jobs, no re-enabling disabled jobs, no extra paid services.
Unretrieved items are never recorded as completed.

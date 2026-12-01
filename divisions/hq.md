# HQ (1-15)

Status as of 2026-12-01, with evidence. Historical items are labelled.

- Done: GitHub fixed tree vs baseline verified (see manifest/fixed-tree-diff.md).
  64/64 blob SHA match, fixed tree adds the 2 migration files only.
- Done: Drive HQ master metadata retrieved. Name
  20261128_1645_HQ_MASTER_DELTA_v42, version 584, modified 2026-12-01,
  i.e. newer than the GitHub snapshot. Content retrieved 2026-12-01; version-level collation done (see manifest/content-collation-20261201.md). Per-business line-level diff pending.
- Historical (2026-11-30 checkpoint, not a current pass): 7 recurring jobs
  reported active; queue exception type/function/line and current gate
  judgement were still to be returned by the local owner.
- Not retrieved: current instruction version and approvals in the HQ
  master content; queue exception details; B04/B06 current state.
- Next action: collate the HQ Drive master content (v42) against the
  GitHub snapshot START_HERE and HQ_MASTER_INDEX_v16, and record the
  difference. Owner of the source: HQ Drive master (reference in
  manifest/drive-sources.md).
- STOP / rules in force: no new recurring jobs, no re-enabling disabled
  jobs, no duplicate execution. Codex: not connected (owner connects
  separately).

## 2026-12-02 HQ return

See `codex/returns/hq.md` on branch `codex/hq-return` for the read-range
record and full reconciliation. The `feat/initial-handover-index` tip
`0908bedde036df05e8995e4bc038b1403de14b51` does not contain
`codex/sessions/kickoff-hq.md`; the complete kickoff was read from
`codex/build-out` commit `2ac051769019af1029eea4d3e65bd551033b9fb0`.

Correction at source tip `e9d285465edd0edfcb094a947046b0ca3486d224`:
`codex/sessions/kickoff-hq.md` is now present and has been read in full.
The older missing-path observation above applies only to commit `0908bed...`.
The six kickoff-file additions do not change the previously read ordered
handover materials.

- Read-only exact-ID peeks at 2026-12-02 01:14 JST returned six of the
  existing seven jobs enabled and the November intensive disabled. Latest
  run records were completed; delivery status was unknown for all seven.
  No setting was changed.
- The 11 Windows record groups, current business-level claims, commercial
  spreadsheet reconciliation date, job delivery receipts, and private
  Drive/environment round-trip evidence remain not retrieved.
- Existing GitHub file round trips are limited to file/index rereads; they
  do not establish native environment recovery or migration.
- The task-creation record lists six UI-created tasks, with the HQ task
  running at last observation. This HQ reply gives a bounded reading ACK;
  native task-screen state remains unverified. Lane switching, seven-day
  stability, old-chat archive, and successor-HQ acceptance remain
  unverified.
- Five department return branches are now present: `codex/businesses-1-15-return`,
  `codex/businesses-16-50-return`, `codex/businesses-51-100-return`,
  `codex/commercial-return`, and `codex/core-return`. They contain bounded
  reading returns; owner/claim, Windows, commercial reconciliation, job
  receipts, and environment round-trip gaps remain open. The prior
  `codex/build-out` summary was written before these separate branch returns
  were re-collected and is not the latest return index.
- Existing STOP and HOLD50 remain in force. No new or modified job, external
  communication, or production write was made in this return.

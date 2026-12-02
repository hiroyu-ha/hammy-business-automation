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
- Next action: per-business line-level collation against the HQ master
  originals for the items still open: the queue exception cause, the
  B04/B06 purchaser provision (destination, owner, claim), and current
  claim/owner values. The version-level collation of v42 is already
  recorded in manifest/content-collation-20261201.md. Owner of the
  source: HQ Drive master (reference in manifest/drive-sources.md).
- STOP / rules in force: no new recurring jobs, no re-enabling disabled
  jobs, no duplicate execution. Codex: not connected (owner connects
  separately).

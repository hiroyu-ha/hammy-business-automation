# Businesses 16-50

Status as of 2026-12-01, with evidence.

- Done: Drive master metadata retrieved:
  20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md, modified 2026-11-29.
  Content retrieved 2026-12-01; version-level collation done (see manifest/content-collation-20261201.md). Per-business line-level diff pending.
- In the verified GitHub snapshot: references/16-50_index_v17.md and the
  101-row business flow CSV are present with ledger-matching blob SHAs.
- Historical (2026-11-30 checkpoint, not a current pass): business 20
  isolated QA 6/6 and added boundary tests 8/8.
- Not retrieved: current state of businesses 35 and 44 (orders, inputs and
  outputs, claim), the production append method and 2,000-item limit
  current state, resolution of the old chat ID mismatch (requires the
  regular UI, per the checkpoint).
- Next action: content-collate the Drive master v79 against the snapshot
  index v17 and record per-business differences for 20, 35, and 44 first.

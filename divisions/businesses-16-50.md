# Businesses 16-50

Status as of 2026-12-01, with evidence.

- Done: Drive master metadata retrieved:
  20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md, modified 2026-11-29.
  Content retrieved 2026-12-01; version-level collation done (see manifest/content-collation-20261201.md). Per-business line-level diff pending.
- The fixed source files `references/16-50_index_v17.md` and the 101-row
  business flow CSV are in the private source repository
  `hiroyu-ha/hama-skills-md` at commit
  `4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3`. They are source references,
  not copies stored in this public repository.
- Historical (2026-11-30 checkpoint, not a current pass): business 20
  isolated QA 6/6 and added boundary tests 8/8.
- Not retrieved: current state of businesses 35 and 44 (orders, inputs and
  outputs, claim), the production append method and 2,000-item limit
  current state, resolution of the old chat ID mismatch (requires the
  regular UI, per the checkpoint).
- Next action: content-collate the Drive master v79 against the snapshot
  index v17 and record per-business differences for 20, 35, and 44 first.

## 2026-12-02 item 08 source update

- The requested latest refs were fetched and verified: `feat/initial-handover-index`
  at `fe5ba14f1178441a83f56d46c457271a40fcfeaa` and `codex/build-out` at
  `db58aca1504ab9ca9e7384a3999d22c3c266b868`.
- Drive v79 was read; the department folder's newer v87 master was also read
  (2026-12-02 15時枠 JST). v87 contains current B20 non-production analysis
  and says there is no new canonical order I/O/claim evidence for B35/B44.
- All 35 original IDs were cross-referenced against the fixed 101-row source
  CSV. Current per-business sources remain unverified for most IDs. The
  source-by-source access routes and row-level status are recorded in
  `codex/returns/businesses-16-50.md`; acceptance item 08 remains In progress.
- B20 production append API/owner/claim, B35/B44 current intake I/O/claim,
  and B41/B45 current active/ended/dropped status remain unverified. Do not
  infer production readiness, closure, or commercial authority from the
  historical source snapshot or non-production tests.

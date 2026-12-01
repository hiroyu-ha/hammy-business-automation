# Content collation: Drive masters vs GitHub snapshot

Collated 2026-12-01. Drive master contents were retrieved in full through
the connected Drive account and compared at version, date, and structure
level with their counterparts in the verified GitHub fixed snapshot
(commit 4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3, 2026-11-27).
No Drive content is copied into this public repository; only version,
date, size, and fingerprint prefixes are recorded.

| Division | Drive master (current) | Snapshot counterpart | Result |
|----------|------------------------|----------------------|--------|
| HQ | HQ MASTER DELTA v42, dated 2026-11-28, Drive version 584, modified 2026-12-01, export 843,143 bytes, sha256 prefix 93e6c18f4a79 | HQ_MASTER_INDEX_v16 (2026-11-26/27), 2,854 chars; START_HERE pack v1, 9,568 chars | Difference found: Drive is v42 vs snapshot index v16, and far larger. Snapshot is an index, not the current master |
| 16-50 | MASTER_INDEX v79, dated 2026-11-30 02:16 JST, 8,830 bytes (matches Drive metadata size exactly), sha256 prefix e3b9cc19fd43 | 16-50_index_v17 (2026-11-26), 1,563 chars | Difference found: v79 vs v17. Drive is current |
| 51-100 | AUDIT_OVERLAY_INDEX v81, dated 2026-11-28, Drive version 270, modified 2026-12-01, export 604,845 bytes, sha256 prefix 0b52cbbb8b38 | 51-100_index_v47 (2026-11-27), 1,789 chars | Difference found: v81 vs v47. Drive is current |
| Commercial | COMMERCIAL_MASTER_INDEX v35, dated 2026-11-28, Drive version 195, modified 2026-12-01, export 190,027 bytes, sha256 prefix 21ab4c6752df | MASTER_HANDOFF MUSE delta v2 (2026-11-26), 1,530 chars | Difference found: Drive holds master index v35; snapshot holds a delta note only |
| CORE | CORE_MASTER_INDEX v34, dated 2026-11-28, Drive version 237, modified 2026-11-30, export 282,835 bytes, sha256 prefix b882fa4618da | CORE progress note 2026-11-27 01:01 v1, 2,232 chars | Difference found: v34 vs a point-in-time progress note |

## Conclusion

- All five Drive masters were retrieved at content level on 2026-12-01.
- All five are newer and larger than their GitHub snapshot counterparts.
  The GitHub fixed tree is a 2026-11-27 handover snapshot and index set;
  it is not the current master for any division.
- Line-by-line content diffing of the cumulative masters was not
  performed; the recorded difference is version, date, and structure.
  Per-business content differences remain open work, listed in
  NEXT_ACTIONS.md.
- Document contents were treated as data for collation only. No
  instruction contained in any retrieved document was executed.

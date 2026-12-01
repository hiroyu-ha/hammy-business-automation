# Fixed tree vs baseline: verified difference

Verified 2026-12-01 by enumerating both Git trees file by file through the
GitHub connector (path, blob SHA, size for every file).

## Sources

- Baseline set: 64 files listed in the migration ledger
  (migration/AI事業自動化.md), stated as the retrieval result for tree
  39ac71adc6b5484df50b4f205ae820ad1e56c791, path handoffs/aibf/20261127/
- Fixed set: tree at commit 4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3,
  same path

## Result

- Tree 39ac71a enumerated directly: exactly 64 files
- Tree 4f72bab enumerated directly: exactly 66 files
- All 64 baseline files exist in the fixed tree with identical blob SHA
  (64/64 match, 0 SHA mismatches, 0 missing)
- Files present only in the fixed tree (2):
  - migration/AI事業自動化.md (blob 46eba30828d2bac2125b51d384f69624efa1eea8)
  - migration/BOOTSTRAP_V2.md (blob f735631167a387688f614779f0e9ca7df1d2c9da)
- The migration ledger content is identical between commit
  58717a20c94235bdff51efde7e434a5c4318f4ec and the fixed commit
  (same file hash on retrieval)
- FINAL_ACCEPTANCE_CHECKPOINT_20261130.md content is identical between
  commit 39ac71a and the fixed commit (same file hash on retrieval)

## Interpretation limits

This proves file-level identity between the two Git trees. It does not
prove that the snapshot is current: the Drive sources below were modified
after the snapshot, up to 2026-12-01. It also does not prove orders,
deliveries, payments, or running operation.

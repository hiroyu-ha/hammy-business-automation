# CORE

Status as of 2026-12-01, with evidence.

- Done: Drive master metadata retrieved: CORE_MASTER_INDEX_v34,
  version 237, modified 2026-11-30. Content retrieved 2026-12-01; version-level collation done (see manifest/content-collation-20261201.md). Per-business line-level diff pending.
  Recovery runbook (20261129_RECOVERY_RUNBOOK.md) and the generation
  change rules file metadata also retrieved; the rules file size matches
  the GitHub snapshot file of the same name (size match only).
- In the verified GitHub snapshot: the full recovery_0942 set, including
  FLEET, queue, stage0, and gate diagnostics, is present with
  ledger-matching blob SHAs.
- Historical (2026-11-30 checkpoint, not a current pass): one instruction
  item matched on shortened hash and refusal ACK 4/4 with an independent
  display QA; another instruction item had a body-hash declaration
  mismatch, recorded as a separate case.
- Not retrieved: S01 deployed version, original issues, and natural
  two-cycle machine evidence; instruction contract and legitimate issuer
  collation; Windows current source, queue, and claim state.
- Next action: prepare the Windows operator pack (instructions, required
  source records, existing diagnostic references, return format) from
  recovery/ materials, without claiming machine operations that have
  not been evidenced.

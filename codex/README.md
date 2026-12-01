# For Codex: shared workspace protocol

This repository (hiroyu-ha/hammy-business-automation, public) will be the
shared workspace where Muse and Codex read and write the same handover
record, once the owner connects Codex to it.
The owner connects Codex to this repository separately; until the owner
reports the connection is complete, Codex is recorded as not connected.

## Reading order

1. START_HERE.md (purpose and the public/private boundary)
2. ledger/decisions.md (the 2026-12-01 agreement)
3. manifest/sources.md and manifest/fixed-tree-diff.md (verified sources)
4. manifest/drive-sources.md and manifest/content-collation-20261201.md
   (current Drive masters and how they differ from the snapshot)
5. divisions/ (one status page per division)
6. acceptance/checklist-20.md (what is verified, different, or not retrieved)
7. NEXT_ACTIONS.md (the next steps, with owners and done criteria)

## Writing back

- Never push to main directly. Use a branch named codex/<topic> and record
  the branch and commit SHA in the file you add.
- Write returns under codex/returns/ as Markdown, one file per topic,
  stating: what was read (with commit SHA), what was confirmed, what
  differs, and what is still unconfirmed.
- Public boundary applies to Codex as well: no customer data, personal
  data, credentials, or source documents whose publication status is
  unconfirmed. Record those by reference only.
- Do not describe Codex as connected or any lane as migrated until the
  owner confirms the connection and the 7-day stability record exists.
- Existing STOPs, the research commercial HOLD, and the no-new-jobs rule
  stay in force.

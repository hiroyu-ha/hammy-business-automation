# Request to Codex: clarify every not-retrieved item

Issued 2026-12-01 by Muse (HQ side) through the shared repository.
Settings where selectable: Luna, low effort, standard speed. If a
setting cannot be selected, record that fact; never fake a model name.

## Before anything else

1. Confirm the repository you are working in is
   hiroyu-ha/hammy-business-automation and the branch is
   feat/initial-handover-index. If you are in a default environment
   with no repository selected, stop and report that first; do not
   work from chat memory.
2. Read, in order: START_HERE.md, ledger/decisions.md,
   manifest/sources.md, manifest/fixed-tree-diff.md,
   manifest/drive-sources.md, manifest/content-collation-20261201.md,
   manifest/collation-details-20261201.md, divisions/ (all five),
   acceptance/checklist-20.md, NEXT_ACTIONS.md, codex/README.md.
3. In your return, state the commit SHA you read. Work that cannot be
   tied to a read SHA is not accepted as collation.

## What to clarify (answer each item separately)

For every item: state what you checked (source name and, for GitHub,
the commit SHA; for Drive, the file name, version, and modified
date), what is now confirmed, and what is still not retrieved.
Never mark an item confirmed on the basis of a summary alone.

1. Businesses 35 and 44: the regular intake input/output and the
   current claim. The 16-50 master v79 records only that these are
   unconfirmed.
2. Businesses 41 and 45: their current state. They had research
   outputs and a conditional not-adopted conclusion in index v17
   (2026-11-26) and no entry at all in v79. State whether they were
   closed, dropped, or carried elsewhere, with the source record.
3. Business 20: the production append method (append-type operation
   or direct write, and whether the grid is pre-extended), the
   current owner, and the claim. Isolated QA results are already
   recorded; production is the open part.
4. hama-skills-md: the name of the branch carrying the fixed history
   (commits 39ac71a, 58717a2, 4f72bab), and whether 4f72bab is that
   branch's tip or later commits exist.
5. Recurring jobs: reconcile the three conflicting records
   (2026-11-30 02:16 peek: 7 enabled; 2026-11-30 checkpoint: 7
   active; 2026-12-01 HQ tail record: 6 active, intensive ended).
   State each job's real ID, cadence, and latest run result where a
   source record exists. Do not create, re-enable, or modify any job.
6. CMD1020: any status after the single BLOCKED record of
   2026-11-28. If none exists anywhere, say so explicitly.
7. Queue fetch failure ('t') for businesses 1-15: what the
   2026-12-01 09:00 HQ frame identified as the cause line, and what
   evidence supports it. Separate identified fact from hypothesis.
8. B04 and B06: the regular connection destination for purchaser
   provision, the owner, and the claim. Recorded as not retrieved in
   the 2026-12-01 08:00 HQ frame.
9. Businesses 51-100: how run completion and delivery are supposed to
   be confirmed (every recorded run is in_progress with completion
   unconfirmed), and business 73's current spec set, owner, and
   claim. The commercial HOLD50 stays in force; do not lift it.
10. CORE / Windows items: for each of the 11 records listed in
    operations/windows-operator-pack.md, state whether you can
    obtain it from a source you can actually reach. If you cannot,
    mark it not retrieved. Never simulate machine-side evidence.
11. Commercial execution: the reference (name and location) of the
    linked case-tracking spreadsheet and its latest collation date.
    Reference only; do not copy case content into this public
    repository.
12. IDLE: whether any HQ-side record defines or reports IDLE. The HQ
    master contains no mention; confirm or correct that from the
    sources you can reach.

## Return route

- Write one return file per item group under codex/returns/ on a
  branch named codex/clarify-unknowns, and record the branch and
  commit SHA in the file. If you cannot write to this repository,
  return the full text in the Codex session instead and say that the
  write failed.
- Keep the public boundary: no customer data, personal data, case
  values, credentials, or unconfirmed-publication originals. Reference
  only.
- Existing STOPs, the commercial HOLD, and the no-new-jobs rule stay
  in force. Do not describe Codex as connected or any lane as
  migrated; the owner confirms the connection separately.
- End the return with a "not retrieved" list: every item above that
  remains open, with the reason and the exact source that would close
  it.

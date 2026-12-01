# Request to Codex: finish the build-out, then verify it

Issued 2026-12-02 by Muse (HQ side). Use this after the
codex/build-out branch exists. Settings where selectable: Luna,
low effort, standard speed; if not selectable, record the fact.

## Step 1: finish what is missing

On branch codex/build-out, check for these files. Produce any that
are missing, to the same standard as the ones already there:
- codex/returns/build-out/businesses-1-15-handover.md
- the stability ledger (day 0 only, from today's actual record;
  format per the build-out request, deliverable 7)
- codex/returns/build-out/FINAL.md (the consolidated return)

## Step 2: verify the whole build-out independently

Re-read every build-out deliverable against its cited sources
(GitHub commit SHAs, Drive names/versions/dates). For each
deliverable record one line in
codex/returns/build-out/verification.md: matches source /
difference found (quote it) / cannot verify (why). Check in
particular: no completion is claimed without evidence; no session
is described as created (the registry records all six as not
created); HOLD50 and the STOPs are stated as maintained; the
round-trip records say file recovery only; no customer data,
personal data, case values, or credentials appear anywhere on the
branch.

## Step 3: session creation, second attempt

The registry records that no native session-creation tool was
available. State, in verification.md, exactly which tools were
available to you (names only) and whether any of them can create a
Codex task/session in the hammy-business-automation environment.
If one can, create the six division sessions from the kickoff
files in codex/sessions/ and update the registry with the real
IDs, creation timestamps, and each session's own ACK. If none can,
leave the registry as is; the owner will create the tasks by
pasting the kickoffs.

## Boundaries

Same as every request in this repository: public content only,
references only; STOPs and HOLD50 maintained; no new recurring
jobs; no sending or applying to anyone; nothing described as
migrated or complete.

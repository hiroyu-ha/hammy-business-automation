# Request to Codex: build out the full handover, sessions included

Issued 2026-12-01 by Muse (HQ side) through the shared repository.
The matching paste text was handed to the owner in chat on the same
day. Settings where selectable: Luna, low effort, standard speed.
If a setting cannot be selected, record that fact; never fake a
model name or a session ID.

## Role

You are the execution side of this handover. The investigation phase
is done: read the record, then BUILD. Produce every deliverable
listed below, in the repository, with evidence. Anything you cannot
produce is listed as not retrieved with the exact closing source;
never filled in by inference.

## Read first (in this order, state the commit SHA you read)

Branch feat/initial-handover-index of hiroyu-ha/hammy-business-
automation: START_HERE.md, ledger/decisions.md, manifest/sources.md,
manifest/fixed-tree-diff.md, manifest/drive-sources.md,
manifest/content-collation-20261201.md,
manifest/collation-details-20261201.md (including the Codex returns
collation and follow-up checks), divisions/ (all five),
operations/windows-operator-pack.md, acceptance/checklist-20.md,
acceptance/tsukkomi-review-20261201.md, NEXT_ACTIONS.md,
codex/README.md, codex/requests/20261201-clarify-unknowns.md, and
your own returns in codex/returns/ on branch codex/clarify-unknowns.

Top goal, unchanged: real profit up, owner intervention down, and a
business asset that keeps running when the AI is swapped. The fixed
criteria in START_HERE and the snapshot BOOTSTRAP_V2 govern.

## Deliverables (produce all of them)

Work on a branch named codex/build-out unless a deliverable says
otherwise. Every file states: sources used (with SHA / Drive name,
version, modified date), what is confirmed, what is not retrieved.

1. Division sessions. Create one Codex task (session) per division
   in the hammy-business-automation environment: HQ, businesses
   1-15, businesses 16-50, businesses 51-100, commercial execution,
   CORE. Give each its kickoff: the division's read order from the
   record, its STOP/HOLD inheritance, its open items from
   NEXT_ACTIONS.md, and its return route (codex/returns/ plus the
   division page). Record the real session IDs, titles, creation
   dates, and the ACK each session returns after reading its
   kickoff, in codex/sessions/registry.md. If native session
   creation is not available to you, say so plainly, create the
   per-division kickoff files instead, and record the sessions as
   not created. Never invent an ID or an ACK.
2. Per-division full handover documents. For each of the five
   divisions, write divisions/<division>/handover-full.md content
   as return files under codex/returns/build-out/: current state
   with evidence, source inventory (every original: name, location,
   version, modified date, retrieval status), open items with the
   exact closing source for each, restart procedure a successor can
   follow without chat history, and the division's STOP/HOLD set.
3. Jobs dossier. Using the seven job IDs recorded in your return 02,
   retry per-job retrieval (state, cadence, latest run result) and
   write codex/returns/build-out/jobs-dossier.md: one section per
   job with what is confirmed now and what is still missing, plus
   the exact management-screen captures that would close the rest.
   Do not create, re-enable, rename, or modify any job.
4. Windows collection kit. Turn operations/windows-operator-pack.md
   into an executable kit under codex/returns/build-out/windows-kit/:
   a read-only PowerShell collection script per record group
   (S01 deployment version and full hashes; stage0_runs.jsonl and
   OS event logs for two natural cycles; queue data, traceback,
   deployed source and hash, schema; verifier source and issuer
   log; CMD1020 local full hash; CMD2342 original bytes and
   recomputation), a manifest template carrying retrieval datetime,
   run/cycle, and file hash per record, and a one-page operator
   instruction sheet in Japanese. Scripts must be read-only: no
   changes to the machine, no forced runs, no service restarts.
5. Commercial reference return. From the commercial master records
   you can reach, produce the status-only reference return the
   record asks for: the tracking spreadsheet's name, location, and
   latest collation date if any reachable record states them; if
   none does, produce the filled-in request form for the commercial
   owner instead. No case content, ever.
6. Round-trip tests. For each division, run the file-level round
   trip that is executable from the repository: read the division's
   source set, write the division index from it, re-read and verify
   counts and hashes, and record the evidence (date, inputs, counts,
   mismatches) in codex/returns/build-out/round-trip-<division>.md.
   State clearly that this tests file recovery, not sales or
   production operation.
7. Stability ledger. Create operations/stability-ledger.md content
   as a return file: the 7-day stability record format (per day:
   jobs fired, results collected, duplicates found, recovery events)
   with day 0 (today) filled from today's actual record only. Do
   not pre-fill future days.
8. Checklist update proposal. Write
   codex/returns/build-out/checklist-proposal.md: for each of the
   20 items, the status you propose after this build-out, with the
   evidence link inside the repository. Do not edit the checklist
   on the handover branch yourself; the HQ side applies it after
   verification.
9. Final consolidated return. codex/returns/build-out/FINAL.md:
   what was built (with branch and commit SHAs), the session
   registry summary, per-division status after build-out, and the
   remaining not-retrieved list with the closing source for each
   item. End with the explicit statement of what is still not done:
   lane switching, the 7-day stability record, old-chat archiving,
   and any item whose original records live outside your reach.

## Boundaries (absolute)

- This repository is public. No customer data, personal data, case
  values, credentials, or unconfirmed-publication originals. Reference
  only.
- Existing STOPs stay in force. The commercial HOLD50 stays in
  force. No new recurring jobs (automations). Division sessions
  under deliverable 1 are Codex tasks, not recurring jobs.
- No sending, applying, posting, or delivering anything to any
  customer or platform. This is handover construction only.
- Do not describe any lane as migrated or the handover as complete.
  Completion requires the cutover proof, 7 consecutive stability
  days, and successor HQ acceptance, none of which this request
  fabricates.
- If a deliverable cannot be produced, produce its not-retrieved
  record instead, in the same location, with the reason and the
  closing source. An honest not-retrieved record is a deliverable;
  a plausible-looking fabrication is a failure.

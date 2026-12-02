# 20-item acceptance checklist

Status values: PASS / Difference found / Not retrieved / Not applicable / In progress (work started, evidence incomplete).
No item is PASS without source evidence. Not retrieved is never PASS.

| # | Item | Status |
|---|------|--------|
| 01 | Top goal and profit-first criteria | PASS (recorded in START_HERE) |
| 02 | Workspace repo owner, visibility, permission, HEAD, existing rules | PASS (restored by HQ decision 2026-12-02 after fresh access-record re-verification: HQ division pack at codex/hq-return @ bc05c1c3 recorded a pattern scan of all 44 tracked files at feat @ 514cb293 with zero credential, personal-contact, or ID-number matches, and a same-day GitHub API record (owner hiroyu-ha, visibility public, hiroyu-ha permission admin, main HEAD a1644a1 unchanged since creation); HQ's own screen read of the Codex Cloud settings on 2026-12-02 19:38 JST confirmed environment hammy-business-automation is connected to hiroyu-ha/hammy-business-automation with sharing shown as private. Branch-protection rules are not readable through the available connector tooling (verified 2026-12-02); no protection was configured at creation and main HEAD is still the initial commit, so no direct push to main has occurred) |
| 03 | Fixed GitHub tree to baseline file/content/version differences | PASS (64/64 blob SHA match; fixed tree adds 2 migration files; see manifest/fixed-tree-diff.md) |
| 04 | Related repos, PRs, branches, tags, local unmigrated work | In progress (atelier PR #1 verified open at a8e3c08, unchanged; hama-skills-md fixed history is on branch aibf-handoff-20261127 with tip 4f72bab (confirmed 2026-12-01 via Codex branches-API check); see manifest/collation-details-20261201.md) |
| 05 | Drive sources, Docs, Sheets, attachments, ZIP retrieval | Difference found (metadata retrieved for all 11 known IDs; HQ, 51-100 and commercial masters are newer than the GitHub snapshot; content retrieved 2026-12-01 and collated at version level; per-business line-level diff pending; see manifest/content-collation-20261201.md) |
| 06 | 44 GOAL / 89 WBS all IDs vs current progress | Not retrieved |
| 07 | 101 businesses, surrounding businesses, shared assets: gaps and duplicates | Not retrieved |
| 08 | Each business: latest progress, verified date, source, next action | Not retrieved |
| 09 | Old versions, decisions, failures, STOP, holds, unfinished history | In progress (STOP/HOLD and old-state history partially traceable from the six division returns and ACK records, 2026-12-02; full original-record coverage not retrieved) |
| 10 | Old and current chat receipt status and unreachable scope | In progress (division returns and HQ screen observations recorded 2026-12-02; division conversations are not readable from the Codex side (403, recorded); old-chat preservation not done) |
| 11 | Five divisions: owner, permission, STOP, claim, handover destination | In progress (division status pages updated 2026-12-01 in divisions/; owner and claim per division still not retrieved) |
| 12 | Instruction version, ACK, execution, result collection, HQ return routing | In progress (kickoff ACK scope recorded in the session registry for all six division tasks, 2026-12-02, including an independent ACK section for businesses 51-100; execution, result collection and HQ acceptance not proven) |
| 13 | Prior submissions, replies, customer deadlines, delivery, settlement, duplicate prevention | Not retrieved |
| 14 | Windows current source, queue, claim, execution environment | Not retrieved |
| 15 | FLEET, IDLE, S01, instruction refusal machine evidence | Not retrieved |
| 16 | Existing recurring jobs: real IDs, cycle, latest result, stop/rollback | In progress (seven existing job IDs re-verified read-only 2026-12-02 02:28 JST: 6 enabled, 1 disabled, latest runs recorded in codex/returns/build-out/jobs-dossier.md; delivery receipts and audit history not retrieved; no job changed) |
| 17 | Model, effort, speed, and no-extra-cost conditions | In progress (GPT-6 Luna and lowest effort recorded for all seven tasks, screen-confirmed 3/3 per session 2026-12-02; speed setting and no-extra-cost condition not confirmed) |
| 18 | Per division: source retrieval, isolated run, repo save, re-retrieval | In progress (round-trip file-recovery records exist for the five divisions at limited scope, zero mismatches, codex/build-out @ 9951df65; businesses 1-15 coverage and execution-environment recovery not proven) |
| 19 | Independent reviewer rebuttal (gaps, false passes, reproducibility, duplicates, permissions) | PASS (restored by HQ decision 2026-12-02 after the required re-verification completed: HQ division re-verification at codex/hq-return @ bf5b170d found 12 of 19 files re-verified and 7 needing fixes; HQ applied the 7 fixes at feat @ fb13eee7; confirmation re-verification at codex/hq-return @ 797e3884 found all 7 fixed files re-verified, so the full set of 19 is now re-verified against current branch state. The 2026-12-01 review record stands in acceptance/tsukkomi-review-20261201.md) |
| 20 | Codex connection readiness, lane switching, 7-day stability, old chat preservation | In progress (environment hammy-business-automation created and published 2026-12-01; clarify task started, ID 6b0eda1f-eff8-83e8-b3d0-cbb87e6bd016, GPT-6 Luna, lowest effort; lane switching, 7-day stability, and old-chat preservation not done; see ledger/decisions.md) |

Historical note: the 2026-11-29 development target and 2026-11-30 acceptance
target have passed. They are not treated as completed retroactively.

HQ application note (2026-12-02): the item-by-item draft in
codex/returns/build-out/checklist-draft-20261202.md (branch codex/build-out,
@cbd08dcc6b0b21eda75b6abce8fa0969ff930f2e) was read in full by HQ and applied
as proposed: items 02 and 19 downgraded from PASS to In progress; items 09,
10, 12, 16, 17 and 18 moved from Not retrieved to In progress; all other
items unchanged. No item was raised to PASS.

HQ decision note (2026-12-02, later the same day): item 19 is restored to
PASS. The re-verification that the downgrade required has completed in two
rounds (codex/hq-return @ bf5b170d, then @ 797e3884 after HQ applied the 7
fixes at feat @ fb13eee7), with the full 19-file set re-verified against
current branch state. Item 02 remains In progress: its access-record
re-verification is a separate, still-open item.

HQ decision note (2026-12-02, evening): item 02 is restored to PASS. The
access-record re-verification the downgrade required was delivered by the HQ
division at codex/hq-return @ bc05c1c3 (full-tree pattern scan with zero
matches, same-day GitHub API access record) and completed by HQ's own screen
read of the Codex Cloud settings (environment sharing shown as private,
2026-12-02 19:38 JST). The one sub-point that remains unread is the
branch-protection rules screen, which the available connector tooling does
not expose (verified 2026-12-02); it is recorded here rather than inferred,
and main HEAD remaining the initial commit evidences that no direct push to
main has occurred.

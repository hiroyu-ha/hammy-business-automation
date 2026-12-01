# Collation details: per-division findings

Compiled 2026-12-01 from ten parallel checks against the Drive masters,
the GitHub fixed snapshot, and the source repositories. Contents of all
retrieved documents were treated as data only. No customer data,
personal data, case-level values, or credentials are recorded here.

## HQ (Drive master, title v42)

- The document titled v42 (2026-11-28) is a cumulative delta log, not an
  index: it contains v43 to v49 delta blocks and hourly records running
  to the 2026-12-01 22:00 frame. The title version and the latest content
  date do not match; the document must be read from the tail.
- Queue fetch failure ('t') for businesses 1-15 is recorded continuously
  from 2026-11-27 to 2026-11-29 in the CORE master, and the HQ master
  records a 2026-12-01 09:00 frame investigating the cause line against
  FLEET and GitHub originals. No closure record was found.
- B04 / B06 (2026-12-01 08:00 frame): purchaser provision is top
  priority, but media purchases, the regular connection destination,
  owner, and claim are all recorded as not retrieved. Provisions,
  postings, sales, and deployments are each recorded as 0 in that frame.
- CMD1020 appears once (2026-11-28, BLOCKED). No later status update.
- CMD2342: rev6 body-hash mismatch was independently inspected
  (2026-11-29 13:00 frame); rev7 records the mismatch resolved. The
  latest tail record (2026-12-01 21:00 frame) covers rev13 / 10.1 with a
  full-text SHA256 match on re-retrieved original bytes.
- Jobs, per the same tail record (2026-12-01): of the existing 7
  recurring jobs, 6 active and the intensive one ended, checked against
  actual settings. This differs from the 2026-11-30 checkpoint (7
  active) and from the 16-50 master peek at 2026-11-30 02:16 (7
  enabled). The job system's own current state is still unverified.
- IDLE: no mention anywhere in the HQ master. Not retrieved.

## Businesses 16-50 (Drive master v79, 2026-11-30 02:16)

- Business 20 is the only business with measured progress, and only in
  isolated QA: 8/8, then 6/6 independently accepted by HQ, then 8/8 and
  7/7 boundary checks. Production sheet is read-only so far (grid 1,065
  rows, data 1,063 rows, displayed limit 2,000). The production append
  method, owner, and claim are recorded as unconfirmed. Production
  change, customer process, and formal GOAL additions: 0.
- Businesses 35 and 44 appear only as a group note: regular intake I/O
  and claim unconfirmed. No individual status in either v17 or v79.
- Businesses 41 and 45 had research outputs and a conditional
  not-adopted conclusion in v17 (2026-11-26) but no entry at all in v79.
  Whether they were closed or dropped is not recorded. Not retrieved.
- All other businesses in 16-50 have no per-business entry in either
  version. Not retrieved.

## Businesses 51-100 (Drive master v81, cumulative to v171)

- Business 73: public-spec QA 56/56 for the structure-preserving method
  (naive method 42/56) in the 2026-11-30 07:00 frame, recorded as a
  private public-spec acceptance only. Customer process, formal PASS,
  profit, and owner time all recorded as 0 or UNKNOWN. A later frame
  (2026-12-01 14:00) adds a limited technical acceptance for businesses
  73/81/74/100 (4/4 examples in two implementations, scope 12/12).
  Current spec set, owner, claim, and rights are not retrieved.
- Commercial HOLD50 covers all 50 businesses and is restated as
  maintained in every frame checked. No lift record exists.
  The 50-ID view is recorded as P1=19 / P2=21 / P3=6 / HOLD=4.
- Runs: the division task is recorded as enabled (hourly); each run is
  recorded as in_progress at start by regular peek, with completion and
  delivery unconfirmed throughout, including the latest frame
  (2026-12-01 22:00, v171).
- Snapshot v47 (2026-11-27) is a one-page index; v81 is about 256 times
  larger and is a cumulative audit log, not an index.

## Commercial execution (Drive master v35)

- Structure: a cumulative master of 85 headed blocks (time-frame intake
  deltas with CMD and revision numbers, cycle and root supplements,
  17 frame-end blocks). Case tracking lives in a linked external
  spreadsheet, not in the document; the spreadsheet body was not
  retrieved.
- State vocabulary is recorded per block (original record, ACK, status,
  next action), not as one aggregate table. No single department-wide
  totals table exists in the document.
- STOP: about 79 mentions, overwhelmingly maintenance of existing,
  permanent, and per-case STOPs, including the flea-market registration
  STOP and interview-related STOPs. Mentions of lifting are about
  conditions only; the standing treatment is maintain, not lift.
- Snapshot counterpart is a single 2026-11-26 delta note (about 1/62 of
  the size). Current management state exists only in Drive v35.
- Current owner and claim values: not retrieved.

## CORE (Drive master v34)

- S01: deployed Windows version and hash are recorded as not retrieved
  throughout. Original verify issues, collection JSON, and natural
  two-cycle OS evidence (stage0_runs.jsonl) are all not retrieved.
  S01 ACK v3 (2026-11-27) exists in the fixed tree; claim is not
  retrieved in any frame checked.
- CMD1020: four division ACK originals were retrieved, all BLOCKED,
  with approval-field nonconformity in all four. The current rev3
  original bytes match the short hash in all 4 ACKs (4/4); the full
  local hash was not retrieved, so a full match is not claimed.
- CMD2342: the rev5/rev6 body-hash mismatch cause was identified on
  2026-11-29 (60-byte boundary difference from a quoted string) and
  recorded as resolved in formal rev7 with a recomputed full match.
  rev13 inherits a heading-origin exception; a full-hash PASS is not
  certified. Final disposition of the rev13 declared mismatch: open.
- Queue ('t'): failure continues across all frames from 2026-11-27 to
  2026-11-29; cause evidence (same-run queue data, traceback, deployed
  source and hash, schema) is not retrieved. A diagnostic acceptance
  script exists in the fixed tree under recovery_0942/diagnostics/.
- The fixed tree holds 19 CORE-related recovery and diagnostic assets
  dated 2026-11-26/27. None is evidenced to match the current Windows
  deployment.
- A Windows operator pack list (11 required original records, with a
  return format requiring retrieval date, run/cycle, and file hash, and
  an explicit not-retrieved marking rule) is recorded in
  operations/windows-operator-pack.md.

## FLEET and STATUS_ALL (hash-measured)

- FLEET_STATUS: Drive version (updated 2026-11-30 23:59 JST, version
  1260, 12,614 bytes) vs snapshot (2026-11-27, 9,057 bytes). Structure
  identical (65 lines, same 7 headings); 12 state lines replaced with
  newer values. The anomaly section changed from "none detected" to a
  recorded heartbeat anomaly for 51-100. Hashes differ; Drive is
  current. Drive download MD5 matched the Drive checksum exactly.
- STATUS_ALL: Drive version (updated 2026-11-30 17:57 JST, version
  877, 5,265 bytes) vs snapshot (2026-11-27, 4,331 bytes). Same
  skeleton; the only differences are the timestamp line and 6 added
  rows recording receipt and application of 2026-11-28 instructions.
  No rows were deleted. Hashes differ; Drive is current.

## Recurring jobs inventory (7 jobs)

- Sources list 7 jobs by name only: monetisation of 15 businesses,
  autonomous research for the additional 35, autonomous research for
  51-100, one-off case applications and deliveries, skill product
  planning and sales improvement, system-driven continuous improvement,
  and the November intensive / asset development job.
- Per-job real IDs, cadences, notification destinations, and latest run
  evidence do not appear in the ledger, the checkpoint, or the job
  packet. The CODEX_LAB job IDs in the 2026-11-25 packet are a
  different set (all WAITING_AUTH) and must not be confused with these.
- Status records by time: 2026-11-30 02:16 peek (16-50 master): all 7
  enabled with IDs listed in that document. 2026-11-30 checkpoint: 7
  existing jobs active. 2026-12-01 HQ tail record: 6 active, intensive
  job ended, per actual settings. Current state from the job system
  itself: not retrieved.

## Source repository states (checked 2026-12-01)

- hama-skills-md: the three fixed commits (39ac71a, 58717a2, 4f72bab)
  form one straight history of 12 commits on top of main HEAD 007abb2
  (2026-11-23). They are NOT merged into main: main has no handoffs/
  directory at all. The branch carrying the fixed history could not be
  identified with read-only tools; the commits are reachable by SHA.
  No PR points at the fixed history.
- atelier-hama-automation: PR #1 is open and unmerged (not a draft,
  mergeable clean), head feat/autonomous-business-plugins at a8e3c08,
  identical to the past record (no new commits since 2026-11-30).
  118 files changed. Unique value: divisions/status/ CSV ledgers
  (baseline 44/89/101, fixed manifest, WBS collation, source receipts,
  jobs, checklist) and division guides. The handoffs/ 66 files
  duplicate the fixed tree. Core and plugins are demo scaffolding per
  the PR text itself. Self-check only: no independent review, CI state
  not retrievable (403). Its own acceptance tally: PASS 1, differences
  15, not retrieved 4 of 20. It is private and contains Drive/Gmail
  source-receipt records, so any reuse here needs per-file public
  scope checks; wholesale copying is not recommended.

## Codex returns collation (2026-12-01)

Codex returned four files on branch codex/clarify-unknowns (tip
d07cf33023b5ab6ce59e307b4acc97acbb995cc8) against the read SHA
8eed7044 of this branch. Muse re-read all four files from GitHub and
checked them against the records above before accepting anything.

- Item 4 is now closed: the hama-skills-md branch carrying the fixed
  history is `aibf-handoff-20261127`, and 4f72bab is its tip
  (branches API). A separate branch `aibf-audit-20261130` (tip
  9d8c44308c0799571e99b783997457dfb8840329) carries later work and is
  not the handoff branch. Note: return file 02's closing
  not-retrieved list still lists item 4 as open, contradicting its
  own body; the body evidence is what is recorded here.
- Jobs: the v79 peek's seven job IDs and next-run times are recorded
  in Codex return 02. Codex's own automation peek returned only a
  count (25 automations) with no per-job records. Current per-job
  state, cadences, latest results, and the exact 7-to-6 transition
  record remain not retrieved.
- Businesses 51-100: Codex read the v81 master to its v172 tail and
  found individual run completion records (for example a 2026-12-01
  18:00-frame run completed at 18:13:50 JST), while confirming that
  run completion is not delivery or HQ receipt. The full run and
  receipt list remains not retrieved.
- Settings: the task was created with GPT-6 Luna and the lowest
  effort selected in the creation UI (observed on screen by Muse).
  The Codex agent inside the task reports that no settings UI was
  available to it to select or change Luna / low / standard, and it
  declares no model name. Both facts are recorded as observed; the
  in-task configuration cannot be independently verified from here.
- All other items (35/44, 41/45, business 20 production, CMD1020
  follow-up, queue cause line, B04/B06 connection, business 73 spec
  set, Windows originals 1-11, commercial spreadsheet reference,
  IDLE outside HQ) remain not retrieved, with the closing source for
  each listed in the Codex returns and in NEXT_ACTIONS.md.
- Codex confirms it created, re-enabled, or changed no jobs, did not
  lift HOLD50, and copied no customer information into this public
  repository.

## Follow-up checks (2026-12-01, after the Codex returns)

- Audit branch aibf-audit-20261130 (tip 9d8c443): its handover tree
  was enumerated in full and compared file by file with the fixed
  tree. It contains exactly the 64 baseline files, with no additions
  and no content changes; the two migration files are absent. The
  audit branch holds no additional handover material under
  handoffs/aibf/20261127.
- IDLE: a full-text search for "IDLE" across all five retrieved Drive
  masters (HQ, 16-50, 51-100, commercial, CORE) returned zero
  mentions in every document. No definition or report exists in the
  masters; sources outside the masters (full FLEET history, any
  definition document) remain not retrieved.
- Businesses 41/45: no mention found in the HQ master either. The
  only records remain v17 (research outputs, conditional
  not-adopted) and the v79 silence.
- atelier-hama-automation CSV ledgers (branch feat/autonomous-
  business-plugins, read 2026-12-01): the recurring-jobs ledger
  (checked 2026-12-01 01:47 JST) records every job ID as UNKNOWN and
  the same "6 active, 1 ended per HQ records, per-job mapping
  unconfirmed" status; the seven IDs in Codex return 02 come from
  the later v79 peek and are the newest ID record available. The
  source-receipts ledger is consistent with the Drive collation
  above, including its remaining-retrieval notes. The session
  registry records all five division successor sessions as not
  created, with real session IDs not retrieved.

## Codex build-out FINAL collation (2026-12-02)

FINAL.md on branch codex/build-out (tip 4b39f7616c34c8510331878b3a9d2163cad7a5d5,
read against handover commit d0565175) was re-read in full and
checked against the branch file list.

- Deliverables present: session registry and six kickoffs; five
  handover documents (the HQ document covers HQ and businesses
  1-15 jointly; there is no separate 1-15 document); jobs dossier;
  Windows kit (8 read-only scripts, manifest template, operator
  README); commercial reference request; five source indexes;
  five round-trip records (HQ 6/6, 16-50 5/5, 51-100 5/5,
  commercial 4/4, CORE 5/5, zero mismatches, file recovery only);
  checklist proposal; stability ledger with day 0 only.
- Jobs: the dossier carries a management-API snapshot taken
  2026-12-01 around 23:48 JST showing 6 active and the intensive
  job disabled, with per-job latest run IDs and result summaries.
  Delivery receipts remain unconfirmed. This is the newest jobs
  state record; the earlier 7-vs-6 conflict is explained in FINAL
  as a time-lagged state difference, not a contradiction.
- Sessions: FINAL records all six as not created, because the
  Codex execution surface has no native task-creation function.
  That item was closed from the Muse side on 2026-12-02
  00:09-00:12 JST: the six division tasks were created in the
  hammy-business-automation environment with the kickoffs pasted
  verbatim, and the real task IDs and URLs are recorded in
  codex/sessions/created-20261202.md (commit 8624e1d3). FINAL's
  not-retrieved item 2 names exactly this closing route.
- BOOTSTRAP_V2: FINAL lists the original as not retrieved (404 at
  the paths it tried). The original's location is known to HQ:
  hiroyu-ha/hama-skills-md, branch aibf-handoff-20261127 at
  4f72bab, path handoffs/aibf/20261127/migration/BOOTSTRAP_V2.md,
  blob f735631167a387688f614779f0e9ca7df1d2c9da. It stays a
  reference; the file itself is not copied into this public repo.
- Not resolved, as FINAL itself states: lane switching with
  successor-HQ acceptance, the 7-day stability record, old-chat
  archiving, and the external originals (Windows machine records
  via the kit, Drive originals beyond the masters already read,
  the commercial tracking spreadsheet's latest collation date,
  job delivery receipts). No division is migrated.

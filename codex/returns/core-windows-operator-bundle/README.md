# CORE Windows operator bundle and HQ intake checklist

Prepared 2026-12-02 from the fetched handover and kit revisions below. This is a procedure and blank return format only. **No Windows originals have been received or generated in this task.** All 11 required groups remain **Not retrieved** until the owner-side operator supplies evidence through the authorized regular channel.

This directory is the self-contained handoff bundle: `windows-operator-pack.md` is copied verbatim from the pinned feature tip, `windows-kit/` contains the matching eight scripts, original kit README, and kit manifest template from the pinned build-out tip, and this README adds the ordered invocation guide, group-level return template, and HQ intake checklist. The operator-facing summary template below is for the consolidated return; `windows-kit/manifest-template.csv` remains the collector's per-file collection log. HQ can record receipt checks in [hq-intake-manifest-template.csv](hq-intake-manifest-template.csv). Use the applicable templates together.

## Pinned sources and kit contents

- Requirements: `hiroyu-ha/hammy-business-automation`, `feat/initial-handover-index` at `514cb2937abfe97c96c8954e0a4540049bb1ca8c`; `operations/windows-operator-pack.md` blob `9123175be6729ba9072c14ee97a1dd14d8a4828c`.
- Collection kit: `codex/build-out` at `7097875e4d414eb14060a33e357b233c653971cc`. The `windows-kit/` files are unchanged from the previously inspected kit. Its README says the eight scripts have not been run and assert no machine evidence.
- Byte identity in this bundle checked by Git blob SHA for the copied requirements file plus all ten kit files; each matches the corresponding pinned source blob (11/11 files).
- Historical recovery references: private `hiroyu-ha/hama-skills-md`, `aibf-handoff-20261127` at `4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3`, `handoffs/aibf/20261127/recovery_0942/`. These are archived diagnostic tools and historical procedures, not current Windows originals. Do not substitute them for a requested current original.

## Required original records (verbatim checklist)

1. S01 current deployment version and full SHA256 of the deployed file set (full hashes, not shortened values).
2. Original `stage0_runs.jsonl` for two natural cycles (not forced runs).
3. Windows OS event logs for the same two natural cycles.
4. Original verify issues text and diagnostic inputs (collection JSON, event / Action evidence).
5. For queue fetch failure (`t`): the same run's original queue data, full traceback, currently deployed source and its hash, and queue schema.
6. Receiver-side verifier source and deployed version, plus the issuer verification execution log for the CMD1020 issuer refusal.
7. Locally computed full hash of CMD1020 rev3.
8. Current CMD2342 revision original bytes and issuer's recomputed declared and full-text hashes, including heading-origin exception handling.
9. Current claim and local owner identification for S01, queue, and receiver, returned through the regular channel.
10. Mapping between FLEET aggregates and the real jobs / OS processes they summarize.
11. Every returned record carries retrieval datetime, run/cycle association, and file hash. Anything unobtainable is **Not retrieved**, never inferred.

## Non-negotiable handling boundary

- Keep STOP and HOLD50 in force; keep CMD1020 BLOCKED.
- Do not modify or create recurring jobs, start/force cycles, restart services/devices, alter task history, change code, expand permissions, or send externally.
- Use only the owner-authorized device, account, paths, and access level. Do not elevate to administrator unless separately authorized.
- Originals and collection output may contain customer, personal, case, queue, credential, or local path data. Store them only in an access-restricted private destination or approved encrypted medium. Never put originals, raw logs, queue contents, secrets, or identifiable local paths in the public repository.
- Do not claim current operation, deployment, migration, ACK, or completion from a script, test, setting, historical receipt, or aggregate alone.
- If an input, owner, claim, run ID, cycle boundary, task identity, event mapping, or permission is unknown, stop for that item and record **Not retrieved** or **Unable to verify** with the exact reason. Do not guess or silently substitute an archived file.

## Before collection

1. Confirm current owner/claim from the authoritative record and the authorized regular return channel.
2. Confirm actual device/environment, approved access level, exact source paths, repository/ref/HEAD and dirty state where applicable. Do not assume a cloud/Linux session can see Windows files.
3. Select a private output directory outside the source/deployment roots. Ensure writing there will not overwrite originals or earlier evidence.
4. Identify the two already-observed natural cycles from existing source records. Do not create cycles to satisfy the request.
5. Confirm the exact queue `t` run ID and scope; all four queue files must belong to that same run.
6. Confirm the kit files match the pinned `codex/build-out` source before use. Their Git blob IDs are listed in [the CORE return](core.md).

If these preconditions fail, do not continue with affected records; retain the exact local error privately and return its non-sensitive description plus **Not retrieved**.

## Operator execution order

Times are active operator time estimates only; they exclude waiting for natural cycles, access approvals, and troubleshooting. Script commands below are templates for the owner's Windows machine; do not run them in this cloud task. Replace each `<...>` only with the exact value from an authoritative local source. These scripts read/copy/hash evidence and write collection output; they do not establish that the evidence is current or authorized.

```powershell
$Kit = '<local path to pinned codex/returns/build-out/windows-kit>'
$Out = '<approved private output directory>'
New-Item -ItemType Directory -Path $Out -Force | Out-Null

# 1. S01 deployed file inventory and hashes (5–20 min; depends on file count)
& "$Kit\01-s01-deployment.ps1" -DeploymentRoot '<verified S01 deployment root>' -OutputDirectory "$Out\01-s01"

# 2. Original stage0 file and System/Application logs for two already-observed natural cycles
# (10–30 min active; cycle wait excluded)
& "$Kit\02-natural-cycles.ps1" -Stage0RunsPath '<verified stage0_runs.jsonl>' -Cycle1Start '<cycle 1 start with timezone>' -Cycle1End '<cycle 1 end with timezone>' -Cycle2Start '<cycle 2 start with timezone>' -Cycle2End '<cycle 2 end with timezone>' -OutputDirectory "$Out\02-cycles"

# 2a. Optional archived Task Scheduler evidence collector (5–15 min): only if the actual
# task matches its hardcoded identity and the event mapping / read-only Action are confirmed.
# Use the authorized copy of the pinned recovery_0942 assets; never start/register the task.
$Fixed = '<authorized local copy of pinned recovery_0942>'
& "$Fixed\diagnostics\stage0\upstream\Collect-Stage0Evidence.ps1" -HqRoot '<verified local root>' -OutputFile "$Out\02-stage0-task-evidence.json" -Hours <verified integer 1..48>
# Add -ConfirmEventMapping and -ConfirmReadOnlyAction only after independently confirming
# each condition; omit any switch whose condition is not established.
python "$Fixed\diagnostics\stage0\upstream\verify_stage0_evidence.py" "$Out\02-stage0-task-evidence.json"

# 3. Queue original, traceback, deployed source, and schema from the same verified run (10–25 min)
& "$Kit\03-queue-evidence.ps1" -RunId '<verified queue failure run ID>' -QueueDataPath '<same-run queue original>' -TracebackPath '<same-run full traceback>' -DeployedSourcePath '<currently deployed queue source>' -SchemaPath '<applicable queue schema>' -OutputDirectory "$Out\03-queue"

# 4. Receiver verifier, deployed version, and issuer execution log (10–20 min)
& "$Kit\04-verifier-evidence.ps1" -VerifierSourcePath '<receiver verifier source>' -DeployedVersionPath '<receiver deployed version record>' -IssuerExecutionLogPath '<issuer execution log>' -RunId '<verified refusal run ID>' -OutputDirectory "$Out\04-verifier"

# 5. CMD1020 rev3 local original SHA256 only; keep it BLOCKED (2–5 min)
& "$Kit\05-cmd1020-local-hash.ps1" -Cmd1020Rev3Path '<verified local CMD1020 rev3 original>' -OutputDirectory "$Out\05-cmd1020"

# 6. CMD2342 original and issuer-defined body bytes/hash record as separate inputs (10–25 min)
# If the issuer boundary/heading-origin handling is unknown, stop; do not infer it.
& "$Kit\06-cmd2342-recompute.ps1" -CurrentOriginalPath '<verified current CMD2342 original>' -IssuerHashRecordPath '<issuer declared/full-text hash record>' -IssuerDefinedBodyBytesPath '<issuer-defined body bytes>' -OutputDirectory "$Out\06-cmd2342"

# 7. Verify issues, collection JSON, event/Action evidence for one confirmed run/cycle (10–20 min)
& "$Kit\07-diagnostic-inputs.ps1" -VerifyIssuesPath '<original verify issues>' -CollectionJsonPath '<same-run collection JSON>' -EventActionEvidencePath '<matching event and Action evidence>' -RunOrCycleId '<verified run or cycle ID>' -OutputDirectory "$Out\07-diagnostics"

# 8. Current claim/owner records and source-backed FLEET/process mapping (15–30 min)
& "$Kit\08-claim-fleet-mapping.ps1" -ClaimOwnerRecordPath '<current authoritative claim/owner record>' -FleetMappingPath '<source-backed FLEET mapping>' -RetrievedForCycle '<verified retrieval/cycle ID>' -OutputDirectory "$Out\08-claims-fleet"
```

The archived collector reads the existing Task Scheduler Operational log and `stage0_runs.jsonl`; its README requires confirming event IDs/schema and read-only Action before adding confirmation switches. It has a 1–48 hour collection window, does not start a task, and does not prove worker execution, revenue, or current deployment. The build-out kit's `02-natural-cycles.ps1` reads System/Application logs but does not itself prove cycle naturalness or validate Task Scheduler event mapping. If logs are disabled, truncated, outside the window, or ambiguous, report **Unable to verify / Not retrieved**; do not enable or alter logging.

At each step, record errors exactly in the private receipt. Do not retry by starting a job, widening permissions, or changing state. Expected active time for all listed available-record steps is roughly 1.7–4.3 hours including optional 2a; this is a planning estimate, not a completion claim. Natural-cycle wait, access approvals, and troubleshooting are excluded.

## Return format for the Windows operator

Return via the authorized regular/private channel. One manifest row per original file; repeat the group ID when one group has multiple files. `operator_retrieved_datetime_utc` means when the owner-side operator retrieved the source record; it is not the time HQ received the bundle or the Git commit time. For a true static source asset with no execution run, label run/cycle `N/A — static source` with its artifact kind; do not leave the field ambiguously blank. For missing files, leave source path/hash/size blank and set status to `not retrieved`. Keep exact paths and raw content out of the public repository.

```csv
record_group,record_name,source_location_local,operator_retrieved_datetime_utc,run_or_cycle_id,sha256,bytes,collector_script,comparison_target,comparison_result,status,notes
1,S01 deployment manifest,,,,,,,,,,not retrieved,
2,stage0_runs cycle 1,,,,,,,,,,not retrieved,
2,stage0_runs cycle 2,,,,,,,,,,not retrieved,
3,System events cycle 1,,,,,,,,,,not retrieved,
3,Application events cycle 1,,,,,,,,,,not retrieved,
3,System events cycle 2,,,,,,,,,,not retrieved,
3,Application events cycle 2,,,,,,,,,,not retrieved,
4,verify issues,,,,,,,,,,not retrieved,
4,collection JSON,,,,,,,,,,not retrieved,
4,event and Action evidence,,,,,,,,,,not retrieved,
5,queue data,,,,,,,,,,not retrieved,
5,queue traceback,,,,,,,,,,not retrieved,
5,deployed queue source,,,,,,,,,,not retrieved,
5,queue schema,,,,,,,,,,not retrieved,
6,receiver verifier source,,,,,,,,,,not retrieved,
6,receiver deployed version,,,,,,,,,,not retrieved,
6,issuer execution log,,,,,,,,,,not retrieved,
7,CMD1020 rev3 local original,,,,,,,,,,not retrieved,
8,CMD2342 current original bytes,,,,,,,,,,not retrieved,
8,CMD2342 issuer hash record,,,,,,,,,,not retrieved,
8,CMD2342 issuer-defined body bytes,,,,,,,,,,not retrieved,
9,S01 queue receiver claim and owner records,,,,,,,,,,not retrieved,
10,FLEET to jobs/processes mapping,,,,,,,,,,not retrieved,
11,per-file retrieval metadata,,,,,,,,,,not retrieved,
```

For each received file, provide operator retrieval time as ISO 8601 UTC with `Z` or explicit `+00:00`, the source run/cycle ID (or explicit N/A reason for static sources), SHA-256 of the preserved original bytes, byte size, and retrieval status. Do not hash a reformatted/exported copy in place of the original. A generated manifest is metadata, not the source record itself. This format starts with all originals **Not retrieved**; change a row only after the file is actually obtained.

## HQ intake checklist (read-only receipt and hash verification)

HQ performs this only after a private return arrives. It does not approve deployment or release STOP/HOLD.

### A. Secure receipt and inventory

- [ ] Receive in the authorized private channel; do not request or copy raw customer/personal/case data into this public repository.
- [ ] Record receipt datetime UTC, receiving role, channel/reference, package name, and package byte size in the private intake record. Do not publish identities, local paths, customer values, or secrets.
- [ ] Keep separate `operator_retrieved_datetime_utc` (source acquisition) and `hq_received_datetime_utc` (package arrival). A Git commit timestamp or exercise-fetch timestamp is not the original acquisition time; never substitute one for the other.
- [ ] If a container/archive is supplied, calculate its SHA-256 before extraction; extract a copy into restricted storage without executing contents. Preserve the received archive unchanged.
- [ ] Inventory every file and compare it with the operator's manifest. Record missing, extra, duplicate, unreadable, or path-colliding entries. No silent renaming or re-encoding.

### B. File hash and provenance checks

- [ ] For every file, calculate SHA-256 over the exact received bytes using an approved local hash tool. Compare with the operator-declared SHA-256 and record both values, size, and result.
- [ ] If the file is text, do not normalize newlines, encoding, BOM, whitespace, or final newline before hashing. Hash the received bytes first; any viewing/export copy is a separate derivative with its own identity.
- [ ] Compare to a fixed-tree snapshot only if an exact same source artifact/path and expected digest are documented. A tool/source-code hash does not match a run log, payload, deployed build, or current original merely because the file relates to it.
- [ ] Keep algorithms distinct: a raw-file SHA-256 is not a Git blob SHA-1. If the expected value is a Git blob ID, compute/compare using Git's blob-object method separately and label the algorithm. Never compare only prefixes or unlike hash types.
- [ ] A source manifest establishes the listed archived source-file values. It does not establish the hash or provenance of new Windows evidence. Recompute actual received bytes and retain the calculation output privately.

### C. Retrieval time and run/cycle linkage

- [ ] Check every row has retrieval datetime in UTC, nonempty run/cycle association where applicable, source filename/location in the private record, SHA-256, byte size, and collector or retrieval method.
- [ ] For a static source/code/document, explicitly record `run_cycle_status=not_applicable_static_source` and artifact kind. A blank run/cycle field is not equivalent to N/A. For execution/test output, require its actual run/test ID and execution/retrieval time; an embedded source timestamp alone does not identify the output's run.
- [ ] For claim/owner or other non-file records, preserve the source-system export or authorized channel receipt as a file in restricted storage before hashing. If policy forbids a file export/hash, record that limitation and leave the item **Unable to verify** rather than inventing a file hash.
- [ ] Confirm all same-run bundles share one run ID: especially queue data/traceback/deployed source/schema; verifier source/version/issuer log; verify issues/collection JSON/event-Action evidence.
- [ ] For natural cycles, compare stage0 run IDs and recorded boundaries with the event-log time windows. Inspect the source event schema and documented ID mapping; distinguish time-triggered natural instances from manual/forced starts. If this cannot be established from original logs, mark **Unable to verify**.
- [ ] For S01 and receiver deployment records, keep version identity, retrieved bytes, file-set manifest, and current owner/claim together. A historical ACK or receipt is not proof of current deployment.
- [ ] For CMD2342, verify the issuer's body-byte boundary and heading-origin exception evidence are explicit and independently attributable. Do not reconstruct the boundary from a declared hash.
- [ ] For FLEET mapping, require source-backed links from each aggregate to the actual task/process identity and the retrieval snapshot. Similar names or counts are insufficient.

### D. Status decision and return

- [ ] Assign one status per file and per group: `verified` (all required checks pass), `received-unverified` (present but provenance/linkage not yet established), `hash-mismatch` (computed vs declared differs), `not retrieved` (no file obtained), or `partially verified` (only named subrecords pass). Keep mismatch/unknown states visible; never turn them into PASS by inference.
- [ ] For a hash mismatch, preserve both values and the exact file/receipt context. Re-hash a second copy only to rule out a handling error; do not edit the file to force a match. Keep the group on HOLD pending authoritative resolution.
- [ ] For absent, corrupt, unreadable, unlinked, or ambiguous records, mark the affected subrecord **Not retrieved** or **Unable to verify**, state why, and name the source needed to resume. Do not mark the full 11-group pack complete.
- [ ] Return a non-sensitive receipt through the regular/private route: group/file ID, retrieval time, run/cycle, hash-comparison result, status, discrepancy, and next required source. Keep raw files in restricted storage.
- [ ] Check current job state only in its authoritative system and read-only. No job creation, enabling, rescheduling, or configuration update is part of this intake.
- [ ] Maintain STOP, HOLD50, and CMD1020 BLOCKED. Receipt, hash match, test output, or documentation does not authorize execution, deployment, external communication, or a completion claim.

## Current receipt state

No Windows originals arrived in the workspace for this update. The blank rows above remain **Not retrieved**; no source paths, run IDs, timestamps, local owner identities, or file hashes have been invented. The collection scripts remain unexecuted. No machine/job change or external message was made.

HQ's paper exercise of the fixed-tree diagnostic assets is recorded separately in [core-intake-dry-run-20261202.md](../core-intake-dry-run-20261202.md). It verifies the archived assets against their pinned manifest/tree only and does not mark any Windows original retrieved.

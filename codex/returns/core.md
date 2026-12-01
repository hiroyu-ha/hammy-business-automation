# CORE return — 2026-12-02

## Files read and scope

Read directly from `feat/initial-handover-index` at commit `0908bedde036df05e8995e4bc038b1403de14b51`:

| Path | Read scope |
|---|---|
| `codex/sessions/kickoff-core.md` | Not present at the requested path; the complete branch file list was inspected. |
| `START_HERE.md` | Complete file |
| `ledger/decisions.md` | Complete file |
| `manifest/sources.md` | Complete file |
| `manifest/fixed-tree-diff.md` | Complete file |
| `manifest/drive-sources.md` | Complete file |
| `divisions/core.md` | Complete file |
| `operations/windows-operator-pack.md` | Complete file |
| `NEXT_ACTIONS.md` | Complete file |
| `codex/sessions/created-20261202.md` | Complete file; read as supplemental session record, not as a substitute for the missing kickoff file |

The kickoff content was supplied in the initiating chat message. It specifies the reading order above, guardrails, and return destination. The named `codex/sessions/kickoff-core.md` itself was not retrieved from this branch.

## Read-only findings and actions

- `git fetch origin` succeeded with no output. The configured fetch did not create a tracking ref for `feat/initial-handover-index`; `git ls-remote --heads origin` showed the branch at `0908bedde036df05e8995e4bc038b1403de14b51`, and an explicit fetch of that branch succeeded.
- The source tree says the public repository is a references/procedures index, not a place for source document bodies, customer data, personal data, credentials, or internal ledger data.
- The Windows operator pack requires 11 original records. None of those Windows originals was available or retrieved in this workspace. Per its instructions, each remains **Not retrieved**; no hashes, runs, jobs, or claims were inferred.
- `NEXT_ACTIONS.md` action 4 reports conflicting historical job-state records and requires current read-only confirmation in the job system. No job-system access or current job-state evidence was available here, so current state remains **Not retrieved / unconfirmed**. No job was created, changed, enabled, or restarted.
- CMD1020 remains **BLOCKED** as carried in the kickoff. STOP and HOLD50 remain in force. No device operations, forced starts/restarts, external messages, deployment, migration, or completion claims were made.
- `codex/sessions/created-20261202.md` records CORE task ID `6b0ee3d3-1e04-83ee-b427-d61575e21020` and says ACK was received at creation, while also noting that the task had no session-creation evidence of its own. This is a statement in that repository record, not independently verified session-system evidence in this task.

## Outstanding items

1. Windows operator: obtain each of the 11 original records specified in `operations/windows-operator-pack.md`, or return an explicit **Not retrieved** for each. Include retrieval time, cycle/run, and full file hash for any retrieved record.
2. HQ: inspect current recurring-job state in its source job system, read-only, and record per-job evidence and retrieval time. Do not create or re-enable jobs.
3. The referenced current claims and machine evidence remain unverified. No production, deployment, or migration status is asserted.

## ACK scope

ACK: I read the complete contents of the eight available documents in the requested reading order listed above, plus the supplemental session record. I did not read `codex/sessions/kickoff-core.md` because that path is absent from the fetched branch. This ACK attests only to those read scopes; it does not certify operation, deployment, migration, or completion.

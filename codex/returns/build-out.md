# Build aggregation evidence — Patrol 368

## Prior Build report SHA reconciliation

The Patrol 367 completion text reported `7971758d6bad5c1dcc6533fbc8b659d7d4066c7` (39 hexadecimal characters; one `3` is missing). At the start of Patrol 368, `git ls-remote` measured `codex/build-out` as `7971758d6bad5c1dcc6533f3bc8b659d7d4066c7` (40 characters). The fetched branch HEAD was the same full SHA. Its commit is parent `c51fa0ecde5b42e939608457467cb4cbb43b5dd1`, subject `Aggregate patrol 367 lane returns`, and the recorded Patrol 367 body is in `codex/returns/build.md` (blob `3f6aa8bb4e23f8f722549fc38de68feb154b0619`). Conclusion: this is a one-character reporting omission, not a remote/branch divergence; use the full ls-remote SHA above.

## Start-time lane cutoffs

The following six lane tips were measured at start, fetched, and their completion/verification bodies and Git tuples checked. Start-time Build was `7971758d6bad5c1dcc6533f3bc8b659d7d4066c7`.

| Lane / cutoff | Commit — parent; Git time (JST) | Path — blob | Read and reconciliation |
|---|---|---|---|
| HQ P374 verification | `22c27f246745eb1b4220ac0ed4a5cc24a2255ef6` — `f9528b5073b6dcedc2b397d6551bed2ee4842e2f`; 06:22:18 | `codex/returns/hq.md` — `41e782f79950e85691d736248eddff360bfc2241` | Read P374 verification body. Rechecks P373 and historical lane tuples; it does not provide the missing primary correction source or independent business evidence. |
| Businesses 1–15 P385 | `0910a0c746db80c7ae6e7f2dafbfe313fdc67ece` — `d7f288c66dc91865a2bc536de2f1c41df6619a1e`; 06:20:10 | `codex/returns/businesses-1-15.md` — `8b0fbdb1cbfba4f57ad308c9f8067212a015d262` | Read P385 verification body and its P384 parent/blob references. No new source business records or receipts established. |
| Businesses 16–50 P385 equivalent | `8b652cefb294a0a80d81e27bd2f27c9e3db2c22b` — `c671e58eff8c0db7aadeb705401741507ebdc99b`; 06:23:05 | `codex/returns/businesses-16-50.md` — `2dd275e2ea9dc3960d1458e03955b94752d53900` | Read the 41-line verification/cutoff body. It distinguishes Build P366, HQ P373, and other references; P374/P373 numbering and independent HQ verification remain unresolved. |
| Businesses 51–100 alternate P430 equivalent | `9f3238cae9ef706b562ea05ab6c40a471e520244` — `39f0df66a61d681a8ccece6cd8017dc038f3d591`; 06:19:48 | `codex/returns/businesses-51-100.md` — `0f6e51d88cd38e57beeec3ee62d3180fd45019eb` | Read P430 verification of P429. This is the alternative lane only and does not verify the usual lane. |
| Commercial P376 verification | `97821209a4217b39217f288c0116cb04354266e9` — `bc42c50f8c225e5029831b52fab0407dd9f400f8`; 06:20:43 | `codex/returns/commercial-execution.md` — `48cce05b6709c196b80305297f7a767bb3baf102`; `codex/returns/commercial-owner-handoff.md` — `47c0ceff4f6a71c6e9e814a6b43f107d882d59e1`; `divisions/commercial-execution.md` — `329870edf8f5ae0a7df89ad80170f344b70e1042` | Read P376 body and three changed paths. Tracker canonical location, custodian, and official latest-audit evidence remain unavailable. |
| CORE P397 | `fe72483d3b913ae37d236eb1b5267aa64ddd278e` — `b892a2ac6bfe397b80402d9e6adc0b4d3a1d5ebf`; 06:20:53 | `codex/returns/core.md` — `3602e2d7d909cb2ee053d0b8ce7792744e739d66` | Read P397 verification body. No Windows original/receipt or issuer/receiver evidence added; CMD1020 remains BLOCKED. |

The lane commits above are verification/return records. Their public Git references do not establish independent owner/claim, business-original, receipt, or QA evidence.

## Additional cutoffs observed after the requested lane snapshot

At the first start-time measurement, B1 and CORE had already advanced beyond the six requested completion SHAs. They were fetched and read as separate later cutoffs. During subsequent remeasurement, the B51 alternate and commercial refs advanced; those commits were also fetched and read separately.

| Lane / later cutoff | Commit — parent; Git time (JST) | Path — blob | Read and reconciliation |
|---|---|---|---|
| Businesses 1–15 P386 | `f6f28aeda59d889a184ac6dfaab96d4c1b4d3e02` — `0910a0c746db80c7ae6e7f2dafbfe313fdc67ece`; 06:31:01 | `codex/returns/businesses-1-15.md` — `8c7b6e1d4720ec6d43c0ef548879633af9971249` | Read separate P386 verification body; no new primary business evidence is claimed. |
| CORE P398 | `a4920a0c33ab4cc6926a24324283bdfccf2993d7` — `fe72483d3b913ae37d236eb1b5267aa64ddd278e`; 06:31:02 | `codex/returns/core.md` — `028a85ddfc291f273c3f4dab6a73de0024d973af` | Read separate P398 verification body. Windows originals/receipts and issuer/receiver proof remain missing; CMD1020 remains BLOCKED. |
| Businesses 51–100 alternate P431 equivalent | `2bec29d8f8abc072d83f557109922c2f278358c8` — `9f3238cae9ef706b562ea05ab6c40a471e520244`; 06:31:26 | `codex/returns/businesses-51-100.md` — `e5dfb0524c6fdc920982ff4f2a984b4a6134d95e` | Read P431 verification of P430; its body states Build P367 recorded and tuple-checked P429/P430. It remains an alternate-lane record, not evidence for the usual lane. |
| Commercial P377 verification | `843e4cc7c99d2a6b3cc9bb2a54da26c60df3977d` — `97821209a4217b39217f288c0116cb04354266e9`; 06:31:34 | `codex/returns/commercial.md` — `76624e58e45a2f4b008681f6608f8ea2740cf6b2` | Read newly added commercial verification file. It records P376 tuple verification and says the primary tracker/custodian/audit evidence is still unavailable. |

## Unresolved state and controls

P210 cutoff discrepancy and Clarify item 4 remain unresolved. The correction sources, Clarify correction commit/private-ref inventory, current lane owners/claims and business originals/receipts/QA, the usual B51 lane, Windows original records (11 groups), CMD1020 issuer/execution/receiver proof, existing seven-job history/receipts/configuration audit/independent destination duplicate checks, seven-day stability evidence, and the commercial tracker's canonical location/custodian/official audit date remain unavailable or unverified. CMD1020 remains BLOCKED. No missing facts were inferred. STOP/HOLD50 remain in force; no external transmission, application, post, delivery, decision change, or PASS upgrade occurred.

### やりのこしたことは？

- P210 cutoff discrepancy and Clarify item 4 correction evidence remain unresolved.
- Verify lane owners/claims, source business records and receipts/QA, and obtain the usual B51 lane evidence.
- Obtain and reconcile the 11 Windows original groups and CMD1020 issuer/execution/receiver evidence; CMD1020 remains BLOCKED.
- Obtain read-only evidence for the seven jobs, destination-side duplicate checks, and seven consecutive stable days.
- Verify the commercial tracker’s canonical location, custodian, and official audit date.
- Confirm these later cutoffs in a subsequent Build aggregation if not already included there.

## Patrol 369 — Patrol 368 completion body and Build ref verification

The Patrol 368 completion body in this file was read in full. Its reported Build SHA `21036f4d1177ccf0d6042a30e538f0588599153c` matched the start-of-run `git ls-remote` result for `refs/heads/codex/build-out`. The fetched HEAD was the same commit. Git metadata: parent `7971758d6bad5c1dcc6533f3bc8b659d7d4066c7`; subject `Aggregate patrol 368 lane returns`; commit time `2026-12-05T06:34:10+09:00`; path `codex/returns/build-out.md`; blob at that commit `49b5c50a299c4a52c3c6c7e57a6a051c0b519177`. The SHA/path/parent/blob reconciliation is consistent.

The Patrol 368 body records the correction of Patrol 367's malformed 39-character SHA report to the 40-character remote SHA, the six cutoff bodies and four additional cutoffs, and the outstanding evidence list. It explicitly distinguishes public Git tuple checks from independent business evidence, keeps the usual B51 lane unconfirmed, and leaves P210 and Clarify item 4 unresolved. No unsupported status or evidence was inferred in this follow-up.

Start-of-run ref snapshot (SHA observation only; no new lane-body verification in this patrol): HQ `211be120fe77bc45b0519b76fac16509bf37617b`, businesses 1–15 `f6f28aeda59d889a184ac6dfaab96d4c1b4d3e02`, businesses 16–50 `501734486943e886e08d25a8437131b4299303e1`, businesses 51–100 `2bec29d8f8abc072d83f557109922c2f278358c8`, commercial `843e4cc7c99d2a6b3cc9bb2a54da26c60df3977d`, and CORE `a4920a0c33ab4cc6926a24324283bdfccf2993d7`. These refs are recorded only as measured tips; they are not asserted as read or verified cutoff bodies here.

STOP/HOLD50 remain in force. No external transmission, application, post, delivery, decision change, or PASS upgrade. P210 and Clarify item 4 remain unresolved.

### やりのこしたことは？

The Patrol 368 outstanding items remain: P210 correction source; Clarify item 4 correction evidence and private-ref inventory; lane owner/claim, business originals and receipts/QA; usual B51 lane; Windows original records (11 groups) and CMD1020 evidence (BLOCKED); read-only evidence for the seven jobs, destination-side duplicate checks, and seven consecutive stable days; commercial tracker canonical location, custodian, and official audit date. The start-time lane tips above have not been body-verified in this patrol.

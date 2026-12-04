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

## Patrol 370 — Patrol 369 completion and current lane returns

### Prior completion and start-of-run Build comparison

Read the Patrol 369 completion entry in this file. Its report SHA `9e4d9eca0b7acc4024a0e54c6f279eb0eb4cb184` matched start-of-run `git ls-remote` for `refs/heads/codex/build-out`; fetched HEAD matched as well. Commit metadata: parent `21036f4d1177ccf0d6042a30e538f0588599153c`, subject `Record patrol 369 completion reconciliation`, time `2026-12-05T07:02:43+09:00`; path `codex/returns/build-out.md`, blob `7ad9827484a3efb5b5f4f80e8e0b663d08b7849d`. The report SHA, parent and path/blob agree. A text search of the Patrol 369 completion record found none of the Strong-14 terms (Celebrix/SBN/Duskin/NTT West/J-Oil/MJH/PXT); it records SHA/ref reconciliation as the activity, so Strong-14 is non-triggered.

At start, `git ls-remote` measured Build `9e4d9eca0b7acc4024a0e54c6f279eb0eb4cb184`, HQ `cd5b18d3323a08bd5944d412c889942b1760577f`, businesses 1–15 `2d43f5d036f237dcb06dff06347371ae6cd9b835`, businesses 16–50 `9955cc897729e33b34513917f7d6b8512aed9f63`, B51 alternate `9714ee26bc45996bb1e865f7788ea383e81f55df`, commercial `812ce42fd4a7d769528956bde2cc708f0cd9ff53`, CORE `d9fa2835f18398ff48d11b5889ad18bc5c546f00`. These are the six supplied department cutoffs plus Build; each listed department commit was fetched, its body read, and parent/path/blob checked.

| Start cutoff | Commit — parent; Git time (JST) | Path — blob | Read result |
|---|---|---|---|
| HQ P376 | `cd5b18d3323a08bd5944d412c889942b1760577f` — `211be120fe77bc45b0519b76fac16509bf37617b`; 07:03:49 | `codex/returns/hq.md` — `ba21a459dbf1fa0c7bab96666d6c4b17ec9aeede` | P375 body/author metadata were rechecked. It records a remote-vs-local author/committer difference on the same parent/tree/blob and says the identity discrepancy is not resolved. No primary source for P210 or independent business evidence. |
| Businesses 1–15 P387 | `2d43f5d036f237dcb06dff06347371ae6cd9b835` — `f6f28aeda59d889a184ac6dfaab96d4c1b4d3e02`; 07:02:35 | `codex/returns/businesses-1-15.md` — `c202d8e20dbccd67fbe521819b1d98e798c55d54` | P386 completion body/Git tuple rechecked. Records unresolved evidence and labels other lanes SHA-only; does not claim their bodies were verified. |
| Businesses 16–50 P387 equivalent | `9955cc897729e33b34513917f7d6b8512aed9f63` — `501734486943e886e08d25a8437131b4299303e1`; 07:07:15 | `codex/returns/businesses-16-50.md` — `69c0bbff863b467ff4a79e2bf0c8c3071f754ef3` | P386 tuple presence was checked against Build P368/P369 and other lane bodies. Build P368 contains the B16 P385-equivalent tuple, not the P386 SHA; HQ P375/P376 has only SHA-snapshot evidence, explicitly not a body verification. P386 full tuple verification is not established. The P374/P373 numbering difference and independent HQ verification remain unresolved. |
| B51 alternate P432 equivalent | `9714ee26bc45996bb1e865f7788ea383e81f55df` — `2bec29d8f8abc072d83f557109922c2f278358c8`; 07:02:11 | `codex/returns/businesses-51-100.md` — `3350cf7a7e1b67e0077578c4331bfb0551dae7da` | P431 completion-body verification. Alternative lane only; usual B51 lane remains unverified. |
| Commercial P378 record | `812ce42fd4a7d769528956bde2cc708f0cd9ff53` — `843e4cc7c99d2a6b3cc9bb2a54da26c60df3977d`; 07:03:48 | `codex/returns/commercial.md` — `15688c99590cbd33122c45485dec09c84e611eb8` | P377 verification entry. Its heading/subject says P377 while the instruction calls the SHA P378; the numbering difference is preserved, not guessed away. The previous P375/P376 SHA-label mismatch is also retained. Tracker primary evidence remains unavailable. |
| CORE P399 | `d9fa2835f18398ff48d11b5889ad18bc5c546f00` — `a4920a0c33ab4cc6926a24324283bdfccf2993d7`; 07:02:41 | `codex/returns/core.md` — `e66505c9e49dccadbe8cc0aa9f53760eaf926bfe` | P398 body verified. No new Windows original bytes, private manifest/receipt, or independent receipt; CMD1020 remains BLOCKED. |

These public return-record tuples are not independent proof of business originals, owner/claim, or receipt/QA.

### Later cutoffs observed during this review

Remeasurement showed B1, B16, B51 alternate, commercial, and CORE had advanced. Their new commits were fetched and read as separate cutoffs; they do not replace the start-cutoff rows above.

| Later cutoff | Commit — parent; Git time (JST) | Path — blob | Read result |
|---|---|---|---|
| Businesses 1–15 P388 | `c4a5c561f23c51ddbb51679149416c01bb1f27c8` — `2d43f5d036f237dcb06dff06347371ae6cd9b835`; 07:14:56 | `codex/returns/businesses-1-15.md` — `6335088318e65424d2bf3bd6417a01c7f682f75c` | P387 completion-body verification. It continues to report primary-source and receipt/QA gaps. |
| Businesses 16–50 P388 equivalent | `97564f8f38c0c196d660962520703981665ecc2d` — `9955cc897729e33b34513917f7d6b8512aed9f63`; 07:15:28 | `codex/returns/businesses-16-50.md` — `1690d7cd8e57aeec0128d89c738844c72696c691` | Reconfirms P386 is not fully tuple-verified in Build P368/P369 or other listed bodies; P385/P386 collection, P374/P373 source, P381 independent HQ verification remain open. |
| B51 alternate P433 equivalent | `0c52b5fee221ff0af4e8d7b197c59af3df317cfc` — `9714ee26bc45996bb1e865f7788ea383e81f55df`; 07:14:51 | `codex/returns/businesses-51-100.md` — `cf57d5b05aaa85b6b76ee12b82162efad7b0ec9f` | P432 body verification only; not the usual B51 lane. |
| Commercial P379 verification | `973f13a3951c53d8ed8d4c963324f3c0b673d5c4` — `812ce42fd4a7d769528956bde2cc708f0cd9ff53`; 07:15:23 | `codex/returns/commercial.md` — `b0a25728e0e7bd4ba7ef136d7826059273e53223` | Repeats the P378/P377 label discrepancy without changing the source record; canonical tracker, custodian, and official audit date remain unverified. |
| CORE P400 | `cf16c8704d6d0aea74da9a426239587b94125cf6` — `d9fa2835f18398ff48d11b5889ad18bc5c546f00`; 07:15:19 | `codex/returns/core.md` — `60f2f1d1d162538a70eaa76b8b18f7fc584e46b8` | P399 body verification; Windows records/receipts and issuer/receiver proof remain absent, CMD1020 BLOCKED. |

Final read-time `git ls-remote` remained Build `9e4d9eca0b7acc4024a0e54c6f279eb0eb4cb184`, HQ `cd5b18d3323a08bd5944d412c889942b1760577f`, B1 `c4a5c561f23c51ddbb51679149416c01bb1f27c8`, B16 `97564f8f38c0c196d660962520703981665ecc2d`, B51 alternate `0c52b5fee221ff0af4e8d7b197c59af3df317cfc`, commercial `973f13a3951c53d8ed8d4c963324f3c0b673d5c4`, CORE `cf16c8704d6d0aea74da9a426239587b94125cf6`. No additional advancement was observed after reading these later cutoffs.

P210 cutoff discrepancy and Clarify item 4 remain unresolved. The correction sources, private-ref inventory, lane owners/claims, source records/receipts/QA, usual B51 lane, Windows originals (11 groups), CMD1020 issuer/execution/receiver proof, existing seven-job history/receipts/config audits/destination-side duplicate checks and seven-day stability evidence, and commercial tracker canonical location/custodian/official audit date remain unavailable or unverified. STOP/HOLD50 remain in force; no external communication, application, post, delivery, decision change, or PASS upgrade. No missing facts were inferred.

### やりのこしたことは？

- P210 discrepancy and Clarify item 4 correction evidence remain unresolved.
- Obtain the correction sources/private-ref inventory; verify owners/claims, business originals and receipts/QA, and the usual B51 lane.
- Obtain/reconcile Windows originals (11 groups) and CMD1020 issuer/execution/receiver evidence; CMD1020 remains BLOCKED.
- Obtain read-only evidence for the seven jobs, destination-side duplicate checks and seven stable days.
- Verify the commercial tracker's canonical location, custodian and official audit date.
- Resolve the P374/P373 and commercial P378/P377 numbering/author-history discrepancies only if authoritative source records arrive; they remain open pending evidence.

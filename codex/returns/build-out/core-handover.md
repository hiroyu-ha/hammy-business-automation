# 完全引継ぎ: CORE

## 情報源
- GitHub: divisions/core.md (7e464bd1b21e84df48e776ce63e2830c477c0b1f), operations/windows-operator-pack.md (9123175be6729ba9072c14ee97a1dd14d8a4828c), manifest/collation-details-20261201.md (c58a2e8b40d3bdaeb5314897d774084772dc9e83); base/source commit d056517533b0d6d04561c6f731d6b8bea7be0214.
- Drive master: CORE_MASTER_INDEX_v34, v237, modified 2026-11-30 13:04 UTC; status: 全文取得・version-level collation。
- Common Drive references (as applicable):
| HQ master | 20261128_1645_HQ_MASTER_DELTA_v42_E承認入力結合と取引受入 | Drive id `1xJixZFq7rbQ_-zSM5WwGTOIe41MFPcU5bTB6JZ_PJuc` | prior Drive version v584; current metadata did not return version; modified 2026-12-01 14:45:51.859 UTC (re-read 2026-12-02 00:25 JST) | 2026-12-02 00:25 JSTに本文を再取得; current Drive version was not returned |
| Storage folder | AI事業Claude_1~15 | Drive id `1eeNU2cijLwcTHSSQ8U7BF3WQjJQL3Va6` | folder modified 2026-11-24 15:35 UTC | metadata only; children unenumerated |
| Common instructions folder | 00_全事業共通指令ポスト | Drive id `1Lcn27jGgE0fqpHX6Cy1Q_177Q1CXgwtO` | folder modified 2026-11-24 16:56 UTC | metadata only; children unenumerated |
| FLEET_STATUS.md | Drive id `1CkcMxBwjsEdW7wGOf1azxWa3BE0z_NyJ` | v1260; modified 2026-11-30 14:59 UTC | content read/collated 2026-12-01 |
| STATUS_ALL.md | Drive id `1ktUmadk_QlqbUWETDDmdSGHSTDcJ06VI` | v877; modified 2026-11-30 08:57 UTC | content read/collated 2026-12-01 |
| Recovery runbook | 20261129_RECOVERY_RUNBOOK.md | Drive id `1hVrb9l_owqILMDd6_crFWZQKOcJ6Nvku` | v9; modified 2026-11-29 12:21 UTC | metadata only |
| Generation change rules | 00_チャット世代交代規約_v1.md | Drive id `1aaY0v1X9buPKxkNjOhDHairJC3QcaJ-0` | v2; modified 2026-11-25 12:33 UTC | metadata only; 7842-byte size match to snapshot, hash not compared |

## 確認できたこと
S01 deployed version/hash, natural two-cycle logs, queue artifacts and receiver verifier originals remain unavailable. Four CMD1020 ACKs were reported BLOCKED; rev3 short hash match 4/4 is not local full hash. CMD2342 rev7 mismatch resolved historically; rev13 heading-origin exception remains open. Recovery assets are dated snapshot and not proved current deployment.

## 未完了項目と閉じる原票
Windows pack items 1–11, CMD1020 follow-up, queue cause artifacts, full CMD2342 issuer calculations, FLEET process-to-job mapping.
Windows operator actual machine/source and issuer evidence; per record manifest with retrieval datetime, cycle/run, SHA256.

## 再開手順（チャット履歴なし）
1. START_HERE.mdとledger/decisions.mdから公開境界・上位目的・固定判定を確認する。
2. 上記GitHub部門ページとmanifest/drive-sources.mdを読む。Driveは識別子からmaster本文・version・更新日時を直接確認し、末尾と新規deltaを優先する。
3. 既存の担当/claim/STOP/HOLD、対象scope、正規入力/出力先を現行原票で確認する。確認できない間は書込み/送信をしない。
4. 未完了項目表の最初のclose-sourceを読み取りで取得し、結果・run ID・取得日時・hash・不一致を記録する。資料作成やQAを商業完了に数えない。
5. 公開可能な状態要約と参照だけを `codex/returns/` に返し、department pageの更新提案とNEXT_ACTIONSの完了条件を記録する。顧客値/個人情報/原本/credentialsをコピーしない。
6. 次担当はこの文書、現行部門master、未完了表から再開する。Codex接続/移行/切替済とは記載しない。

## STOP / HOLD一覧
- CMD1020: BLOCKED記録を維持、勝手に適用・修正しない。
- 実機変更・強制起動・再起動なし。
- 既存jobを作成/再有効化/改名/変更しない。

## 原票目録 (source manifest snapshot)
| Name | Location | Version | Modified | Retrieval status |
|---|---|---|---|---|
| CORE master | Drive `1BrpchFKp1W1RZNs2oX1LQLAfMwRpYWWL42OINSQflBA` | v237, title v34 | 2026-11-30 13:04 UTC | content retrieved |
| Recovery runbook | Drive `1hVrb9l_owqILMDd6_crFWZQKOcJ6Nvku` | v9 | 2026-11-29 12:21 UTC | metadata only |
| Windows operator originals | owner-side Windows sources listed in operations/windows-operator-pack.md | n/a | not retrieved | not retrieved; machine-side original sources required |

## Complete Drive source register (all 11 known IDs from manifest/drive-sources.md)
| Name and location | Version | Modified | Retrieval status |
|---|---|---|---|
| HQ master — `20261128_1645_HQ_MASTER_DELTA_v42_E承認入力結合と取引受入` (id `1xJixZFq7rbQ_-zSM5WwGTOIe41MFPcU5bTB6JZ_PJuc`) | prior v584 / title v42; current version not returned | 2026-12-01 14:45:51.859 UTC (re-read 2026-12-02 00:25 JST) | Full text retrieved; tail through 22:00 frame |
| Storage folder — `AI事業Claude_1~15` (`1eeNU2cijLwcTHSSQ8U7BF3WQjJQL3Va6`) | folder | 2026-11-24 15:35 UTC | Metadata retrieved; children unenumerated |
| Common instructions folder — `00_全事業共通指令ポスト` (`1Lcn27jGgE0fqpHX6Cy1Q_177Q1CXgwtO`) | folder | 2026-11-24 16:56 UTC | Metadata retrieved; children unenumerated |
| FLEET — `FLEET_STATUS.md` (`1CkcMxBwjsEdW7wGOf1azxWa3BE0z_NyJ`) | v1260 | 2026-11-30 14:59 UTC | Full content retrieved/collated 2026-12-01 |
| STATUS_ALL — `STATUS_ALL.md` (`1ktUmadk_QlqbUWETDDmdSGHSTDcJ06VI`) | v877 | 2026-11-30 08:57 UTC | Full content retrieved/collated 2026-12-01 |
| 16–50 master — `20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md` (`11jhMwlE3ctfTHZhEbHZYpwWMyVcsF-Xq`) | Drive v2 / title v79 | 2026-11-29 17:44 UTC | Full content retrieved 2026-12-01 |
| 51–100 master — `20261128_1010_AUDIT_OVERLAY_INDEX_CROSS_PORTFOLIO_SYNC_SHARED_LESSONS_v81` (`1ENyvkezDJJZXmyDb0-S3u7_0_kyyLqnF-a8lNvCH_xY`) | prior v270 / title v81; current version not returned | 2026-12-01 15:15:57.243 UTC (re-read 2026-12-02 00:25 JST) | Full text re-read 2026-12-02 00:25 JST; available body tail to v173; Drive version not returned in current metadata |
| Commercial master — `20261128_1705_COMMERCIAL_MASTER_INDEX_v35` (`1QwTCbSz_D0F5a0HfUohAc9-_t5einhc-DlfeYHhusC4`) | v195 / title v35 | 2026-12-01 12:00 UTC | Full content retrieved; external sheet body not copied |
| CORE master — `CORE_MASTER_INDEX_v34` (`1BrpchFKp1W1RZNs2oX1LQLAfMwRpYWWL42OINSQflBA`) | v237 / title v34 | 2026-11-30 13:04 UTC | Full content retrieved |
| Recovery runbook — `20261129_RECOVERY_RUNBOOK.md` (`1hVrb9l_owqILMDd6_crFWZQKOcJ6Nvku`) | v9 | 2026-11-29 12:21 UTC | Metadata only |
| Generation-change rules — `00_チャット世代交代規約_v1.md` (`1aaY0v1X9buPKxkNjOhDHairJC3QcaJ-0`) | v2 | 2026-11-25 12:33 UTC | Metadata only; 7842-byte size match only, no hash comparison |

## 未取得事項
この文書に「未取得」とした内容を完了扱いにしない。閉じる情報源は各未完了項目に記載した。
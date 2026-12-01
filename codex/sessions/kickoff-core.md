# 部門キックオフ: CORE

セッション作成機能が利用できる環境では、この本文を最初の指示として読み、読み終えた証跡だけをACKしてください。このファイルはセッション作成そのものではありません。

## 読む順序
START_HERE.md → ledger/decisions.md → manifest/sources.md → manifest/fixed-tree-diff.md → manifest/drive-sources.md → divisions/core.md → operations/windows-operator-pack.md → NEXT_ACTIONS.md。

## 引き継ぐ制約
STOP継承: 実機に変更なし、強制起動/再起動なし、既存job変更なし。CMD1020 BLOCKEDを維持。

## 未完了項目
NEXT_ACTIONS 3: Windows operator pack各原票を取得またはNot retrievedと返す。NEXT_ACTIONS 4 job状態照合はread-only。

## 返却先
codex/returns/ と divisions/core.md。証跡なしに稼働・配備・ACKを認定しない。

## 開始時の確認
実利益を増やし本人介入を減らし、AIを交換しても動く経営資産にする。START_HEREとBOOTSTRAP_V2の固定判定に従う。原票と現在のclaimを照合し、単なる記録・テスト・設定を本番成果にしない。顧客情報・個人情報・案件値・認証情報を公開repoに書かない。Codex接続、移行、切替完了を推測しない。

## 情報源
Historical Drive metadata checked 2026-12-01: 20261128_1645_HQ_MASTER_DELTA_v42_E承認入力結合と取引受入 (v584, modified 2026-12-01 12:43 UTC); 20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md (Drive v2/title v79, modified 2026-11-29 17:44 UTC); 20261128_1010_AUDIT_OVERLAY_INDEX_CROSS_PORTFOLIO_SYNC_SHARED_LESSONS_v81 (v270/title v81, modified 2026-12-01 13:11 UTC); 20261128_1705_COMMERCIAL_MASTER_INDEX_v35 (v195/title v35, modified 2026-12-01 12:00 UTC); CORE_MASTER_INDEX_v34 (v237/title v34, modified 2026-11-30 13:04 UTC). Source manifest: manifest/drive-sources.md blob 11460abb7e9d177a36b2107784d78a8da9849d29 at source SHA d056517533b0d6d04561c6f731d6b8bea7be0214. Current metadata re-read 2026-12-02 00:25 JST: HQ title 20261128_1645_HQ_MASTER_DELTA_v42_E承認入力結合と取引受入, modified 2026-12-01 14:45:51.859 UTC; 51–100 title 20261128_1010_AUDIT_OVERLAY_INDEX_CROSS_PORTFOLIO_SYNC_SHARED_LESSONS_v81, modified 2026-12-01 15:15:57.243 UTC; current Drive version fields were not returned. Current 51–100 body tail reaches v173.

## 情報源・確認・未取得
Sources: GitHub hiroyu-ha/hammy-business-automation feat/initial-handover-index @ d056517533b0d6d04561c6f731d6b8bea7be0214; Drive records named in the source manifest. Confirmed facts are source-backed; unlisted details remain not retrieved.
Confirmed: this kickoff states the source-backed routing and guardrails listed above.
Not retrieved: a native Codex session ID, creation timestamp, or ACK. Record only when produced by the session system.

## Canonical source reference
The BOOTSTRAP_V2 original is in private repository hiroyu-ha/hama-skills-md, branch aibf-handoff-20261127 at 4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3, path handoffs/aibf/20261127/migration/BOOTSTRAP_V2.md, blob f735631167a387688f614779f0e9ca7df1d2c9da. This locator is recorded by HQ in feat/initial-handover-index at 0908bedde036df05e8995e4bc038b1403de14b51. The source is private and is not copied here; this task has not read its text. Consult it through authorized private access when a decision depends on its exact content.

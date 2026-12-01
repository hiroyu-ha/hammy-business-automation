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
Drive masters checked 2026-12-01: 20261128_1645_HQ_MASTER_DELTA_v42 (v584, modified 2026-12-01 12:43 UTC); 20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md (Drive v2/title v79, modified 2026-11-29 17:44 UTC); 20261128_1010_AUDIT_OVERLAY_INDEX_v81 (v270/title v81, modified 2026-12-01 13:11 UTC); 20261128_1705_COMMERCIAL_MASTER_INDEX_v35 (v195/title v35, modified 2026-12-01 12:00 UTC); CORE_MASTER_INDEX_v34 (v237/title v34, modified 2026-11-30 13:04 UTC). Source manifest: manifest/drive-sources.md blob 11460abb7e9d177a36b2107784d78a8da9849d29 at source SHA d056517533b0d6d04561c6f731d6b8bea7be0214.

## 情報源・確認・未取得
Sources: GitHub hiroyu-ha/hammy-business-automation feat/initial-handover-index @ d056517533b0d6d04561c6f731d6b8bea7be0214; Drive records named in the source manifest. Confirmed facts are source-backed; unlisted details remain not retrieved.
Confirmed: this kickoff states the source-backed routing and guardrails listed above.
Not retrieved: a native Codex session ID, creation timestamp, or ACK. Record only when produced by the session system.

## Canonical source gap
The fixed-tree BOOTSTRAP_V2.md is named as controlling guidance, but its private GitHub path was attempted at commit 4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3 and returned 404 to this task. Do not invent its requirements; request the source file from the owner/HQ before decisions that depend on details beyond START_HERE.md.

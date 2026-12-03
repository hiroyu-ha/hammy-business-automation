# 事業51–100 代替レーン返却追記 — 巡回292（最小要旨）

- 開始時に `git ls-remote` で先端を再実測後にfetch。P291完了報告SHA `a98069e32a9b47fbdf65710207600ec0cf72aaef` と一致。同commitの返却本文を実読し、blob `efb6af04d2a64458248415e21112398beeac2e21` を照合。
- HQ268 `9ca1a245fadc67ed2667b59ca89ccfd3191b2e07` を実読。P291本文・親P290・blobの独立照合を確認。P291記載のHQ266は当部門P291開始時の実測値。HQ268側の開始時実測はHQ267で、両観測のcutoffを区別する。
- 構築259 `a4e1a2ba004a13d60e477cc3c9cb3f53ce8a80e7` を実読し、代替P290の収載を確認。P291の集約収載は未確認。元レーンの独立ref・返却本文は未着・未取得。
- P210 cutoff表の不一致は訂正要・未解消。訂正commitまたは適用範囲と時刻付き独立原典は未取得。

## 原票照合
- **B63/B86** overlay管理者の採否・適用イベントから対象版を特定。B63はv54/v69/v78とdoc_convert同版QA/受入、B86はv40→v41→v43とsemantic QA/独立受入を対象版・イベントID・判定IDで突合。
- **B96/B97** B96はindex v43・audit v26・queue v34の行対応を18追補IDと結び、採否・適用・実行・受入の各原票を照合。B97はv50のrevision/hash・適用イベントIDを権限付き受入台帳の受入IDと突合。
- **B73** 現行API・解決済み参照、adapter commit/依存関係、配備hash/statusを保管元の記録で結び、同一環境・配備のI/O・QA/受入を照合。
- **item08** portfolio台帳のB51〜B100全50行を事業別一次記録へ事業ID・版・確認日で突合し、正規locator・実名custodianを行ごとに確認。
- 各管理者の正規保管先を読み取り専用で参照する。現owner/claimはowner registerの有効期間・受諾記録で突合。今回確認できたのはGit文書。5事業の業務原票・現行owner/claim・QA/受入とitem08全50件の一次記録・正規locator・実名custodianは未取得。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げ・全文ファイル更新なし。

**やりのこしたことは？** 後続集約でのP291収載確認、5事業とitem08全50件の原票取得・照合、P210訂正原典、元レーンの独立ref・返却本文の確認。

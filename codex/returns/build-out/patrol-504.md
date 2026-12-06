# 巡回504 — 6レーン返却とblob訂正の時系列照合

## 前回完了本文と開始先端

作業開始時の `git ls-remote` `codex/build-out` 実測先端 `638a185db6f4f36b4e158ff36f734d8acce5bc04` は巡回503報告SHAと一致した。巡回503 commitのparentは `e16499a8042473b0ac3a3c1c90e8096e3401c7e2`、subject `Aggregate patrol 503 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。`codex/returns/build-out/patrol-503.md` tree blobと再hashは `be5c7cef3a303d0e724f74786289512c3e700fab` で一致した。本文を実読した。

開始時に実測した6レーンSHAは依頼記載の締切SHAと全件一致した。各commitの本文・parent・author/committer・subject・変更pathを確認し、pathのtree blobと本文再hashも一致。各commitは対応返却文書1件のみを変更。

## 締切6件のGit実体

| lane | commit | parent | subject | path | blob（tree = 再hash） |
|---|---|---|---|---|---|
| HQ | `fb204961f89e51c028b6d120c48a8f964d687a15` | `2ab335eef48d6dd443f4cdd6e2482e37b61795ec` | `Record HQ patrol 510 verification` | `codex/returns/hq.md` | `c7b02d4582b62e8c0854439ceacb7623094a2d0f` |
| 事業1–15 | `1262aee66b0424b4803d335fa570667c534d1333` | `ff2f403ce3c73d5f1d5ee2bd5f4ec20066818184` | `Record patrol 520 P466 follow-up` | `codex/returns/businesses-1-15.md` | `f95dbcd255e46bf695dbf5993c3fdc4dcd8cc289` |
| 事業16–50 | `70f604b759db40ec50c9b821bf6423c412bf0f1a` | `ce2cbd741b8b491cacc75e9cf210c06ad5626188` | `Record patrol 521 self-review` | `codex/returns/businesses-16-50.md` | `71de2f476dace5072741cd75c9c24185583a570a` |
| 事業51–100（代替） | `b43a019630c49c265e8ac023957f3b82305e5cc0` | `ff4a63fdd16743e110d27c2818ca196ec94484f2` | `Record businesses 51–100 patrol 566 verification` | `codex/returns/businesses-51-100.md` | `7f9f7bc1ca3e610e8a1fe68ea8823996b4c76a70` |
| 商業 | `bc1fd05c4b199fcb924b2402c1db2312a7d6e320` | `8b47e28bdd3e25aa35388f81effc40dcdd4f1fe7` | `Record patrol 511 reconciliation` | `codex/returns/commercial.md` | `7b40509297f1f844ce2e380b25f26ab983129555` |
| CORE | `b08387a634dc71ae730b8c62d7eff3ad8ea1eac0` | `81fd6bed902c894918a5e1dc7a56b4439ffe2eb4` | `Record patrol 533 evidence reconciliation` | `codex/returns/core.md` | `82ca0079622d29d455181c249975f8fbddf0c643` |

author/committerはいずれも `LPアトリエハマ <lpatorieham@gmail.com>`。

## 本文照合と前回後着ref

- HQ P510はP509本文とBuild P502のGit実体を照合。独立業務原票・owner/claim・receipt/QAの裏付けは未確認。
- 事業1–15 P520はP466/HQ差の追跡を継続。HQ P510本文でP466完全SHAは確認できず、HQ側直接確認は未解決。別lane参照をHQの証拠に読み替えない。
- 事業16–50 P521はP520自己点検。P427/P454/P466のHQ独立証跡・原典は未確認のまま。
- 事業51–100代替P566はP565本文とBuild P502を照合。P502の時点でBuild P501 P563欄のblob訂正記録がなかったこと、P564の構築収載が確認されたこと、P565はP502締切後refとして本文未照合だったことを記載。
- 商業P511はP510本文を照合。商業P386は未検証、正規tracker・custodian・公式照合日と業務原票は未取得。
- CORE P533はP532自己点検。Windows原票群1–11は全件 `Not retrieved`、CMD1020は `BLOCKED`。「取得5群／未取得6群」の根拠も未取得。

巡回503で分離されていたHQ `fb204961f89e51c028b6d120c48a8f964d687a15` とB51代替 `b43a019630c49c265e8ac023957f3b82305e5cc0` は今回の締切refとして本文を読み、commit/parent/path/blobも照合した。

## P501 blob訂正とP566記載の時系列

代替P566 commitのcommitter時刻は `2026-12-06T14:17:19+09:00`。Build P503 commit `638a185db6f4f36b4e158ff36f734d8acce5bc04` のcommitter時刻は `2026-12-06T14:19:36+09:00`。P566は先に作成され、Build P503はその後にP563 blob訂正を追記した。従って、P566の「Build P502本文では訂正記録なし」と、P503の「訂正記録を追加」は異なる時点・異なるBuild cutoffを述べており、矛盾ではない。

P501の歴史的表は遡及変更しない。訂正記録はP503本文に存在し、P563実tree blob `2f2c796e0d61181059aff41dbe65eedeb8a8c8ca`、親P562 blob `5cc03f93323d4c1623028dd5592abf3119979add` と明記されている。Build P502本文は訂正を含まず、P566の観測と一致。今回、P502とP503の本文をGit objectから再確認した。

## 読了後refと維持事項

読了後 `git ls-remote` ではBuild `638a185db6f4f36b4e158ff36f734d8acce5bc04`、HQ `fb204961f89e51c028b6d120c48a8f964d687a15`、B1 `1262aee66b0424b4803d335fa570667c534d1333`、B16 `70f604b759db40ec50c9b821bf6423c412bf0f1a`、商業 `bc1fd05c4b199fcb924b2402c1db2312a7d6e320`、CORE `b08387a634dc71ae730b8c62d7eff3ad8ea1eac0` は不変。B51代替のみ `a39fb3ef868e5a808a13f11d4f021b82ae680647` へ進んだ。SHAのみ記録し、本文未読・未検証で分離する。

STOP・HOLD50維持。対外送信なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決。未取得は推測で補っていない。

**やりのこしたことは？（巡回504）** 読了後B51代替refの本文照合、P210とClarify項目4の訂正原典、P391/P390・SHA出所差・P466/HQ差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・tracker証跡、Windows原票群1–11/CMD1020、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。

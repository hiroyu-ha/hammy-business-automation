# 巡回609 — 656分の返却照合

## 前回完了本文・開始時先端

巡回608完了本文 `codex/returns/build-out/patrol-608.md` を実読した。報告SHA `a4a81c8ec76d83132ecce8a0e7b2ad8580a7b136` は開始時 `git ls-remote origin refs/heads/codex/build-out` 実測値と一致し、fetch後HEADも一致。

開始時の実測lane先端はHQ `1cea8a930d7dd9553636402113c202474d04291b`、事業1–15 `a1a95e2e969368860f8539077cdf8a5d572de431`、事業16–50 `a6fecb7aaac656f7eb4646f3b3d22229391e4f9f`、代替 `200e3a4ef4d02c22f9d7b193b8b3959d5022dfdd`、商業 `14a37ad99a8e76371fa2d8902a9aa3aa34c9c1c5`、CORE `d5b3f8e86f1553bc12bd74cffde41e277f5c8a93`。依頼に示された6 SHAのうち、代替 `7798dde39bcefba2cbc2c90878410084ab8cddd7` は開始時点でP672相当 `200e3a4e…` のparentとなっていた。依頼対象P671本文を照合し、加えてls-remote時点で既に存在したP672完了commitの本文も照合した。P672は独立の追加cutoffとして扱い、未完了の作業中差分は混ぜていない。identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

## commit・parent・変更path/blob・再hash

commit raw object、parent、変更path、tree blob、blob内容を照合・再hashした。下記すべて一致し、各commitは対応する返却ファイル1件のみを変更。

| lane / 対象本文 | commit SHA = raw再hash | parent | 変更path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P615 | `1cea8a930d7dd9553636402113c202474d04291b` | `ea41ce6ce9cc1a12062f3ed9dcc854d83d64083f` | `codex/returns/hq.md` | `fc8973e032c438dce2e63da1d2f3325e72cc600b` |
| 事業1–15 P625 | `a1a95e2e969368860f8539077cdf8a5d572de431` | `760a262c37cc631615f5dfd33e5c893e75d0ee1c` | `codex/returns/businesses-1-15.md` | `70b89165e3e9c9b8b6e263ffaddccc89c49407bb` |
| 事業16–50 P626相当 | `a6fecb7aaac656f7eb4646f3b3d22229391e4f9f` | `a4948aa30faa1726a8de6bd7cfa309f0700dd747` | `codex/returns/businesses-16-50.md` | `629beeb5472b805dddd09dac271a1b217b9e414d` |
| B51代替 P672相当（開始時実先端） | `200e3a4ef4d02c22f9d7b193b8b3959d5022dfdd` | `7798dde39bcefba2cbc2c90878410084ab8cddd7` | `codex/returns/businesses-51-100.md` | `b0e1110e34b4f2fc07b01f7b41159db235b90f58` |
| 商業 P616 | `14a37ad99a8e76371fa2d8902a9aa3aa34c9c1c5` | `897f3722a655519033c67815baeb21318010b8bf` | `codex/returns/commercial.md` | `deaeb46136520736ad96386b0659bcda9973bdd9` |
| CORE P638 | `d5b3f8e86f1553bc12bd74cffde41e277f5c8a93` | `0b3c8359cc97facba6054046f8b4d3c7422d5e76` | `codex/returns/core.md` | `b6db9603aa96ad680ea40f51d4ff1410699e025d` |

代替P671 `7798dde39bcefba2cbc2c90878410084ab8cddd7` も本文・parent `78687de87fd1da005fc58b9e604b1fbe2535221b`・path `codex/returns/businesses-51-100.md`・blob `e918685bb4257f68885e44f6b3d63ac3e2a63451` を照合し、commit/blob再hash一致。P672の直接親として履歴上もつながる。

## 本文の確認範囲

- **HQ P615:** 巡回614/Build P607の検証と `eb2d7409…` のGit上の由来を記録。P210等の訂正原典、独立画面capture・通信記録はNot retrieved。
- **事業1–15 P625:** Drive/Gmailの接続範囲ではB04価格決裁原票、owner/claim・編集権限receipt、現任責任者、保管/提示担当と取得経路はNot retrieved/UNKNOWN。¥980は表示値で決裁証拠ではなく、価格決定・照会送信なし。
- **事業16–50 P626相当:** 事業20 E15/U15には345行由来の旧表示と346行の取消済み記録が併存。owner claim、承認key/crosswalk、範囲承認、custodian、正規locator、U1/U2原票・receipt・入金証拠はNot retrieved/UNKNOWN。本番修正なし。P613見出し番号差は独立原文なしで未解決。
- **B51代替 P671/P672相当:** goal-reset/42承認原文、14原票、6対象割当、現任者台帳はNot retrieved。宛先確定0/6はUNKNOWN。外部送信・到達0件との記録。
- **商業 P616:** P386承認対象一覧、対象別原票・locator、実担当者と権限、scope一致の公式照合event/日付、進行中件数、同一取引IDの入金原票は未取得/UNKNOWN。0件とは推定しない。
- **CORE P638:** goal-reset/34正式原典・個人custodianは未取得/UNKNOWN。Windows原票30行・11群すべてNot retrieved、記入済receipt 0、CMD1020 BLOCKED。

## `eb2d7409…` の出所再確認

`eb2d740928672400c4e8bd166ed7078d58583f07` のcommit raw再hashはSHAに一致。parent `b0b98ad11c563b3c7c32a8196fd5c9849f3a8603`、subject `Record patrol 607 post-push HQ movement`、author LPアトリエハマ、時刻2026-12-07 17:00:58 +0900。4変更pathはBuild集約本文、patrol-607、registry、stability ledger。Build履歴上の後続commitの祖先であり、一時的にpush先端として観測された巡回607追記commitというGit上の出所は確定。画面capture/通信原記録は未取得のため、原画面での観測経路は独立確定していない。転記誤りの証拠もない。

## 読了後のref移動・未解決事項

再読了後の `git ls-remote` でHQ `34643c142ef9391005b18e69c5c53d96ddf9bb70`、事業1–15 `d572899052e76f08371727962d6e4e11ea8dae1c`、商業 `e3fff9fb3a1951f3fbe62fe63478176c025ea897`、CORE `5fbb5fc8f228348aa3919ff5b2a5e35678e9977d` への前進を観測。4件ともSHA-only・本文未読・未検証として次巡回へ分離。事業16–50 `a6fecb7aaac656f7eb4646f3b3d22229391e4f9f` と代替 `200e3a4ef4d02c22f9d7b193b8b3959d5022dfdd` は変化なし。Build `a4a81c8ec76d83132ecce8a0e7b2ad8580a7b136`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d`。

P210 cutoff表不一致とClarify項目4、商業P386、事業16–50 P613番号差、B51元タスク独立read log/観測差は未解決。業務原票、権限、receipt/QA、同一取引ID入金、本人労力証跡も未取得/UNKNOWN。STOP・HOLD50維持。対外送信・応募・投稿・納品、定期job変更、判定変更・PASS格上げなし。

## やりのこしたことは？（巡回609）

P210とClarify項目4の原典、B04原票/担当者、事業20 key/crosswalk・U1/U2原票、P386承認一覧と取引証跡、CORE Windows原票・receipt、B51独立read logの取得。読了後に進んだHQ・事業1–15・商業・COREの4 ref本文照合も残る。

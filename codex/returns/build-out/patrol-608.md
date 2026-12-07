# 巡回608 — 655分の6レーン集約

## 前回完了と開始時先端

巡回607完了本文 `codex/returns/build-out/patrol-607.md` を実読した。報告SHA `26d31c627db1a0aa6ec494c3771b5964c56a725f` は、開始時 `git ls-remote origin refs/heads/codex/build-out` の実測値と一致し、fetch後のBuild HEADも同一だった。開始時の6 lane先端も本部提示値にすべて一致した。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

## 本文・parent・path/blob・再hash

各cutoff commit本文を実読し、parent、変更path、tree blobを確認。commit raw objectとblob内容を再hashした結果は全件一致。各commitは対応するreturnファイル1件を更新している。

| lane / 返却 | commit SHA = raw再hash | parent | 変更path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P614 | `ea41ce6ce9cc1a12062f3ed9dcc854d83d64083f` | `8c03d3e362e5daf4e93d066d5f64cd3c9e729762` | `codex/returns/hq.md` | `7d37cbbd986632b1460ac2575229e24fa6d5d93a` |
| 事業1–15 P624 | `760a262c37cc631615f5dfd33e5c893e75d0ee1c` | `4b6a15798c3b0a8d94e1ee6aae08993f419a1339` | `codex/returns/businesses-1-15.md` | `1b6cfff788cbb813d928c49141579516a8a851a3` |
| 事業16–50 P625相当 | `a4948aa30faa1726a8de6bd7cfa309f0700dd747` | `ae58ec0c447e80812ad0df59723b6c10566eae99` | `codex/returns/businesses-16-50.md` | `f8a8f933ce7ed0c5b4a34d8dac3534a465ed1f40` |
| 事業51–100代替 P670相当 | `78687de87fd1da005fc58b9e604b1fbe2535221b` | `601d202e71c42969073bfb6e9d002efc79385767` | `codex/returns/businesses-51-100.md` | `8a2eb6a073edc125282f6ec03a94bc794ac743bd` |
| 商業 P615 | `897f3722a655519033c67815baeb21318010b8bf` | `a8f8e27d480b99661240e44008417aaf3067e226` | `codex/returns/commercial.md` | `a3d922a182ef9a1421cdb6703ca1a898e42e9f90` |
| CORE P637 | `0b3c8359cc97facba6054046f8b4d3c7422d5e76` | `ae02a4ad11b869a0f3655c487da78ce309f2a604` | `codex/returns/core.md` | `14e3c653edf1f4cc4f3d82a1695ce9abda87ba2f` |

## 本文の確認範囲

- **HQ P614:** P606等の独立照合を記録。P210訂正原典および業務一次証拠はNot retrieved。
- **事業1–15 P624:** B04の価格決定原典、owner/claim、正式権限・receipt等はNot retrieved/UNKNOWN。既存¥980表示は価格決定の証拠ではなく、価格決定や照会送信は行っていない。
- **事業16–50 P625相当:** E15/U15に旧値と取消済み行の表示差があり、canonical keyとP613番号差の原典は未取得。本番変更なし。custodian、権限、原票、receipt、入金証跡はNot retrieved/UNKNOWN。
- **B51代替 P670相当:** goal-reset/42、14原票、6対象割当、現任者台帳はNot retrieved。確認済み宛先0/6はUNKNOWN。外部送信なし。
- **商業 P615:** P386承認一覧、対象別原票/locator、権限、公式照合event、取引IDに結びつく入金証拠はNot retrieved/UNKNOWN。
- **CORE P637:** goal-reset/34、custodian/locator、Windows原票30項目・11群はNot retrieved、receipt 0、CMD1020 BLOCKED。

## 巡回607でSHA-onlyだったref

607で本文未読・未検証として分離されたHQ `ea41ce6ce9cc1a12062f3ed9dcc854d83d64083f` と事業1–15 `760a262c37cc631615f5dfd33e5c893e75d0ee1c` は、今回本文・parent・path/blob・再hashを確認し、状態を解消した。双方とも開始cutoff SHAと一致する。

## `eb2d7409…` の出所

`eb2d740928672400c4e8bd166ed7078d58583f07` は実在するBuild commitで、commit raw object再hashがSHAと一致する。parent `b0b98ad11c563b3c7c32a8196fd5c9849f3a8603`、author/committer LPアトリエハマ、commit日時2026-12-07 17:00:58 +0900、subject `Record patrol 607 post-push HQ movement`。変更pathは `codex/returns/build-out.md`、`codex/returns/build-out/patrol-607.md`、`codex/sessions/registry.md`、`operations/stability-ledger.md`。後続Build先端 `26d31c627db1a0aa6ec494c3771b5964c56a725f` の祖先であり、過去のpush直後にはBuild先端として報告され、その後にBuildが進んだ記録と整合する。したがって出所は「巡回607のHQ後着記録を加えた、一時的なBuild先端commit」と確定する。開始時の現先端ではない。旧HQ記録が後の先端と食い違うのは異なる観測時点の値を比べたためで、転記誤りだったことを示す根拠はない。

## 後着観測・未解決事項

本文照合後の再測定で、事業1–15 `a1a95e2e969368860f8539077cdf8a5d572de431`、事業51–100代替 `7798dde39bcefba2cbc2c90878410084ab8cddd7`、商業 `14a37ad99a8e76371fa2d8902a9aa3aa34c9c1c5`、CORE `d5b3f8e86f1553bc12bd74cffde41e277f5c8a93` への前進を観測。これら4 refはSHA-only・本文未読・未検証で次巡回へ分離。HQはcutoff SHAのまま、事業16–50もcutoff SHAのまま。Build `26d31c627db1a0aa6ec494c3771b5964c56a725f`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d`。

P210 cutoff表不一致、Clarify項目4、商業P386、事業16–50 P613番号差、B51元タスク独立read log/観測差は未解決。一次原票、正式権限、receipt/QA、同一取引ID入金および本人労力の証跡も未取得/UNKNOWN。STOP・HOLD50維持。対外送信・応募・投稿・納品、定期job変更、判定変更・PASS格上げなし。

## やりのこしたことは？（巡回608）

P210訂正原典とClarify項目4の根拠、商業P386原票、B16–50 P613番号差の独立原典、B51元タスクread logと観測差、各laneの一次原票・権限・receipt/QA、同一取引IDの入金および本人労力証跡の取得。後着4 refの本文照合も次巡回に残る。

Post-push `git ls-remote` observed HQ `1cea8a930d7dd9553636402113c202474d04291b`. This is SHA-only, body-unread and unverified for the next round.

再push後の最終 `git ls-remote` で事業16–50 `a6fecb7aaac656f7eb4646f3b3d22229391e4f9f` への前進も観測。SHA-only・本文未読・未検証として次巡回へ分離する。HQは `1cea8a930d7dd9553636402113c202474d04291b` のまま。

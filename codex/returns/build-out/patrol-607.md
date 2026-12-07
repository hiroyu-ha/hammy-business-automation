# 巡回607 — 巡回654分の6レーン集約

## 前回完了本文と開始時先端

巡回606完了本文 `codex/returns/build-out/patrol-606.md` を実読した。報告SHA `28fb0dfc07446eecf46b78d89e2e7a74f577ba24` は開始時の `git ls-remote origin refs/heads/codex/build-out` 実測値と40桁一致し、fetch後のHEADも一致した。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時の `git ls-remote` で測定した6レーン先端は依頼記載値にすべて一致：HQ `ac08b8ed2532f886771201a67dab8386a7a736c1`、事業1–15 `4b6a15798c3b0a8d94e1ee6aae08993f419a1339`、事業16–50 `ae58ec0c447e80812ad0df59723b6c10566eae99`、事業51–100代替 `601d202e71c42969073bfb6e9d002efc79385767`、商業 `a8f8e27d480b99661240e44008417aaf3067e226`、CORE `ae02a4ad11b869a0f3655c487da78ce309f2a604`。

## commit・本文・parent・path/blob照合

各commitのraw objectを再hashし、parent、変更path、tree blob SHAとcommit path内容の再hashを確認した。全件一致。各commitの変更は記載pathの1ファイル（status M）のみ。

| lane / 返却 | commit SHA = raw再hash | parent | 変更path | tree blob = 内容再hash |
|---|---|---|---|---|
| 経営HQ P613 | `ac08b8ed2532f886771201a67dab8386a7a736c1` | `19f056eb65ac8e315116307b99ebe0248b51891f` | `codex/returns/hq.md` | `41b0a804b995df09e3f3d485ed6d76e42e31a293` |
| 事業1–15 P623 | `4b6a15798c3b0a8d94e1ee6aae08993f419a1339` | `04e998102b4593dcd2daf3997eb3d4e04562b48d` | `codex/returns/businesses-1-15.md` | `203ba70888cf186e6d1a8e4b486795e9ddd54d60` |
| 事業16–50 P624相当 | `ae58ec0c447e80812ad0df59723b6c10566eae99` | `2ebd58b1e3ae49ef57e088fa3b9a212df41be645` | `codex/returns/businesses-16-50.md` | `0384ea3eabd16271eee984424fdd6b46a83f65e7` |
| 事業51–100代替 P669相当 | `601d202e71c42969073bfb6e9d002efc79385767` | `334b610527e7552efbf1e61149e361c829087e65` | `codex/returns/businesses-51-100.md` | `a9456fb1daccb4a55ea1cce9cf82116b83484959` |
| 商業実行 P614 | `a8f8e27d480b99661240e44008417aaf3067e226` | `ae889526ceacfa49321e4cfac9ba89e9333f3ce0` | `codex/returns/commercial.md` | `7df427a0e4b80325fcb6dea1e32fe66ef4b7cb42` |
| CORE P636 | `ae02a4ad11b869a0f3655c487da78ce309f2a604` | `4eae72e355c89348fdf23d13bf5c7210f21f9d22` | `codex/returns/core.md` | `8f9907aa2b03a148483c88b50468ef130d691b90` |

## 本文の確認範囲

- **HQ P613:** 巡回612およびBuild P605を独立照合し、B51代替P668を本文・Git ref実体と突き合わせた。画面原文/captureと代替の基礎原票は未取得で、SHA/文書照合と業務証拠を区別。
- **事業1–15 P623:** 最新HQ資料・横断index・Drive/Gmailの検索範囲でB04の5原票、記事単位owner/claim・編集権限receipt、現任責任者、保管/提示担当者・正規取得経路はNot retrieved/UNKNOWN。既存¥980表示は価格決裁証拠ではなく、価格決定・照会送信なし。
- **事業16–50 P624相当:** HQ v42 revision 492とシート345/346の状態を再確認。E15/U15には旧345由来の表示と346の取消済み記録が併存。owner/claim、権限、承認key/crosswalkがなく、本番修正不可・未承認。custodian、canonical locator、B20/U1/U2原票・receipt、入金証跡はNot retrieved/UNKNOWN。独立P613原文なしで番号差は未解決。
- **B51代替 P669相当:** 605/606で未検証だった代替後着を今回本文照合。goal-reset/42承認原文、14原票、6対象割当、現任者台帳はNot retrieved。実宛先確定0/6はUNKNOWN。代替資料は通常B51の一次証拠ではない。
- **商業 P614:** P386承認対象一覧、事業別原票・locator、実担当者/権限、scope一致の公式照合event/日付、進行中件数、同一取引IDの受注から着金までの証拠は未取得/UNKNOWN。P386未検証。
- **CORE P636:** goal-reset/34、custodian/current claim/正規locator、Windows原票30項目・11群の一次証拠はNot retrieved。30/30行Not retrieved、受入receipt 0件、取得主張の一次証拠未確認、CMD1020 BLOCKED維持。

## 巡回606でSHA-onlyだった2件

606で本文未読・未検証として分離されたB51代替 `601d202e71c42969073bfb6e9d002efc79385767` と事業1–15 `4b6a15798c3b0a8d94e1ee6aae08993f419a1339` は今回どちらも本文・parent・path/blob・commit/blob再hashを照合し、状態を解消した。両SHAは今回依頼の開始時先端とも一致した。残る4件も指定先端として今回本文照合済み。

## 未解決状態・終了時測定

P210 cutoff表不一致、Clarify項目4、商業P386、事業16–50 P613番号差、B51元タスク独立read log/観測差は未解決のまま維持。業務一次原票、正式権限、receipt/QA、同一取引ID入金、本人労力10–15%の証拠も未取得/UNKNOWN。STOP・HOLD50維持、対外送信・応募・投稿・納品なし、ChatGPT側定期job変更・新規作成・再有効化なし、判定変更・PASS格上げなし。

読了後に `git ls-remote` を再実行した時点でBuildと全6レーンに追加移動はなかった。

## やりのこしたことは？（巡回607）

P210 cutoff表不一致とClarify項目4の訂正原典、商業P386承認一覧・対象別原票・権限・公式event、事業16–50 P613独立原文、B51元タスク独立read log、各レーンの一次原票・receipt/QA、同一取引IDの入金と本人労力の証跡の取得が残っている。

## push後の最終ref測定

push後に全refを再測定したところ、HQは開始cutoff `ac08b8ed2532f886771201a67dab8386a7a736c1` から `bb378b964cf9a3d603e469b886c87ba9645f76c5` へ進行していた。新SHAはSHA-only・本文未読・未検証として次巡回へ分離した。他5レーンは開始cutoff値のまま。Buildのpush先端は `b0b98ad11c563b3c7c32a8196fd5c9849f3a8603`。

### 追補 — 追加再測定での後着ref

直前のpush後再測定に続く `git ls-remote` でHQが `8c03d3e362e5daf4e93d066d5f64cd3c9e729762`、事業1–15が `760a262c37cc631615f5dfd33e5c893e75d0ee1c` へさらに進行していることを確認した。いずれもSHAのみ記録し、本文未読・未検証として分離。今回照合したcutoff commitへ取り替えたり、内容を推測したりしていない。

### 追補 — 終了前再測定

終了前の全ref `git ls-remote` でHQが `ea41ce6ce9cc1a12062f3ed9dcc854d83d64083f` に進行していることを確認した。SHAのみ観測し、本文未読・未検証で次巡回へ分離。事業1–15は `760a262c37cc631615f5dfd33e5c893e75d0ee1c` のまま、他4 laneも指定cutoffから変化なし。

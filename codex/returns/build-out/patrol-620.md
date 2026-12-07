# 巡回620 — 667分6レーン集約

## 前回完了・開始時先端

巡回619本文 `codex/returns/build-out/patrol-619.md` を実読した。前回報告SHA `e07d80d06eae1f7c3a19f2223b3c9636f84baf73` は今回開始時の `git ls-remote` Build先端と一致し、fetch後のBuild HEADも一致。作業開始時にGit identity `LPアトリエハマ <lpatorieham@gmail.com>` を設定した。

開始時の `git ls-remote` 実測値（これをcutoffとして使用）:

| ref | SHA |
|---|---|
| `codex/build-out` | `e07d80d06eae1f7c3a19f2223b3c9636f84baf73` |
| `codex/hq-return` | `ce5a62824c87847f991252fbd97a0d13da9b54b6` |
| `codex/businesses-1-15-return` | `606e869f265fba128955eded75a069f39a635454` |
| `codex/businesses-16-50-return` | `cab00b3e47b8d84a3576fb288b489a8e0845c330` |
| `codex/businesses-51-100-return` | `427e412bb09a4646d748aae5e22c0b280c909273` |
| `codex/commercial-return` | `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b` |
| `codex/core-return` | `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` |

依頼記載のBuild先端と実測値は一致した。指定された6 lane SHAも開始時実測と一致。

## commit / parent / path / blob・再hash

各返却本文を実読し、commit raw objectを再hash、parentと変更pathを照合した。表のGit tree blob SHAとblob内容の再hashは全件一致。各commitの変更pathは返却ファイル1件。

| lane / return | commit | parent | changed path | blob SHA = 内容再hash |
|---|---|---|---|---|
| 経営HQ P626検証 | `ce5a62824c87847f991252fbd97a0d13da9b54b6` | `5aa4120e1fcebf5f6c1fdf631f7016fad1c4c919` | `codex/returns/hq.md` | `d3a9bf4abf6b0e247653819fc3dec0e80c8eb34e` |
| 事業1–15 P636 | `606e869f265fba128955eded75a069f39a635454` | `82d62b8231b5ec43df4f1a1840b6cf827f80798c` | `codex/returns/businesses-1-15.md` | `dff65ca7772cfc5c29116d07dcfa5eee772a384b` |
| 事業16–50 P636相当 | `cab00b3e47b8d84a3576fb288b489a8e0845c330` | `87664356559e7dea15d3c93cf61452229f2a00be` | `codex/returns/businesses-16-50.md` | `8e60651737702d2d3b43db0be43818162120c0b3` |
| B51代替 P682相当 | `427e412bb09a4646d748aae5e22c0b280c909273` | `821a22ea7db07ae193b9eb0a7f5e309af90f22db` | `codex/returns/businesses-51-100.md` | `9e3e8b4dab864a29986f57f2c76870adcc97f1e5` |
| 商業 P627 | `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b` | `be12175f0e18d5285cd2c579487833153442f3ec` | `codex/returns/commercial.md` | `2e8ab9ba55ce58d05bdcc251f88186aa0f8bdc42` |
| CORE P649 | `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` | `73974a8a3389e6cc6ce7389638352ee781a62047` | `codex/returns/core.md` | `d26a85c2754e4db446cec8c5925e7ee7e6834943` |

## 本文照合と前回後着5件

- **HQ P626検証:** P618 aggregateと後着ref記録を独立照合。P613専用本文・正規SHAは未特定。実在 `3dab5fb…d801f56c` はaggregate-label、申告 `…d891f56c` はobjectなし。P210・Clarify4原典未取得。
- **事業1–15 P636:** Drive/Gmail接続範囲の確認でB04個別決裁・価格承認者・現任責任者・owner/claim receipt・編集権限receipt・保管/提示担当はNot retrieved/UNKNOWN。¥980は決裁と扱わず、送信なし。
- **事業16–50 P636相当:** HQ v42 rev494、部門index v101、対象sheetと入力行を確認。E15/U15の旧表示、行346同一取引の取消/再予約未成立、347別取引、参照範囲・同日tie-break差が残る。custodian、承認key/crosswalk、U1/U2原票、権限/receipt、同一ID入金はNot retrieved/UNKNOWN。本番修正は不可・未承認。P613番号差、P210、Clarify4は未解決。
- **B51代替 P682相当:** P681本文を親として記録し、`goal-reset/42`承認本文・14原票・6割当・現任台帳は未取得。宛先確定0/6はUNKNOWNで不存在を意味しない。外部送信・到達なし。
- **商業 P627:** 参照した内部資料は追跡資料であって承認一覧・業務原票・権限の一次記録ではない。P386対象一覧、事業別原票/locator、担当権限、公式照合event/日付、取引母集団・件数、同一ID入金は未取得/UNKNOWN。検索0件は不存在の証明でなく、P386未検証。
- **CORE P649:** `goal-reset/34`正式原典、個人custodian/current claim/locatorは未取得/UNKNOWN。Windows原票30行・11群は未取得、受入receipt記入済み0件。「取得済み2」「取得5群」の一次証跡は未確認、CMD1020 BLOCKED。

巡回619で後着SHA-onlyとして分離された5件（HQ `ce5a6282…`、事業1–15 `606e869f…`、事業16–50 `cab00b3e…`、商業 `dfcd9d6d…`、CORE `d538f7d2…`）は、今回の指定cutoffとして本文・parent/path/blob・commit/blob再hash照合を行い、未検証状態を解消した。B51代替 `427e412b…` も今回の指定最新先端として同様に確認。

## P613独立完了本文の特定

Build全履歴のsubject検索で `patrol 613` を再確認した。実在するBuild側 `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はparent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` のcommit。申告SHA `3dab5fb…d891f56c` はobject不在。tracked path/historyに独立 `codex/returns/build-out/patrol-613.md` は見つからず、部門返却の `Record patrol 613 ...` subjectはBuild独立完了本文の証拠ではない。独立P613本文と正規SHAはNot retrieved/UNKNOWN、未解決を維持する。

## 読了後のref測定

読了後の `git ls-remote` はBuild `e07d80d06eae1f7c3a19f2223b3c9636f84baf73`、HQ `ce5a62824c87847f991252fbd97a0d13da9b54b6`、事業1–15 `606e869f265fba128955eded75a069f39a635454`、事業16–50 `cab00b3e47b8d84a3576fb288b489a8e0845c330`、B51代替 `427e412bb09a4646d748aae5e22c0b280c909273`、商業 `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b`、CORE `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` を返した。今回読了後のref移動なし。

初回push後の再測定でHQ `ec3da885189cb8a6d6c5d5b4019266be640b2495`、事業1–15 `b12ee54b63267681101b415ab63376c0224b0492`、B51代替 `fea697b2a19e713489cefbb06e6a4bb483a6975a`、商業 `32a3083e407936bfd2d869213de369ef770ddf33` への前進を確認。いずれもSHAのみ・本文未読・未検証として次巡回へ分離する。事業16–50とCOREは不変。Buildは `8d174866f2f8119895a401e1b86b2904c4e7f977`。

2回目のpush後測定で事業16–50 `77a8ba7b2927b49b8195ea19403457f6b0226c44`、CORE `61bf4f1d44fe4e8524b80c138cd2c0921cd16326` へ前進。両方SHAのみ・本文未読・未検証で分離する。HQ、事業1–15、B51代替、商業は前回記録値から不変。Buildは `a9b81c4c1d81073737245758c539a2693c6c9b75`。

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。未取得は推測で補っていない。

### やりのこしたことは？

- P613独立Build完了本文と正規SHAを特定する。
- P210 cutoff表不一致、Clarify項目4、事業16–50 P613番号差の一次根拠を取得する。
- B51元タスク独立read log、各laneの原票・権限・receipt/QA、同一取引ID入金、本人労力の一次証拠を取得する。
- 初回push後に進んだHQ `ec3da885189cb8a6d6c5d5b4019266be640b2495`、事業1–15 `b12ee54b63267681101b415ab63376c0224b0492`、B51代替 `fea697b2a19e713489cefbb06e6a4bb483a6975a`、商業 `32a3083e407936bfd2d869213de369ef770ddf33` の本文を次巡回で照合する。
- 2回目のpush後に進んだ事業16–50 `77a8ba7b2927b49b8195ea19403457f6b0226c44` とCORE `61bf4f1d44fe4e8524b80c138cd2c0921cd16326` の本文を次巡回で照合する。

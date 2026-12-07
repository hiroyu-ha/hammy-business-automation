# 巡回623 — 670分6レーンと後着refの照合

## 前回完了・開始時先端

巡回622本文 `codex/returns/build-out/patrol-622.md` を実読した。前回報告SHA `eef7464803e1e62081f082b125ed94d37295fe87` は開始時 `git ls-remote` の `codex/build-out` 実測値と一致し、fetch後HEADも同じ。Git identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

| ref | 開始時 `git ls-remote` 実測 | 依頼記載SHA |
|---|---|---|
| `codex/build-out` | `eef7464803e1e62081f082b125ed94d37295fe87` | 一致 |
| HQ | `8ff793e169a58bbb29faf36a8d5d699ea0c834f2` | 一致 |
| 事業1–15 | `3698dd8dfe7b3d8a71437d390ee44055a11017cd` | 一致 |
| 事業16–50 | `aaf827404b71be3a904200379cb16ca5e590045e` | 一致 |
| 事業51–100代替 | `8e9290d9ab1f813b38afdcbd384b68d66c656731` | 一致 |
| 商業 | `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3` | 一致 |
| CORE | `23548f753fa8b3088fd461ec41e7e4a0fe227d46` | 一致 |

## commit・parent・変更path/blob・再hash

各raw commitを `git cat-file commit | git hash-object -t commit --stdin` で再hash。commit/tree、parent、subject、pathを確認し、tree blob SHAとblob内容の再hashを比較した。表のすべてが一致。

| lane / 対象 | commit | parent | subject / changed path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P629後着ref記録 | `8ff793e169a58bbb29faf36a8d5d699ea0c834f2` | `b3c4c2e28efbc8ea433d16c46c1d0c1327bdbcb9` | Record patrol 629 post-push ref movements / `codex/returns/hq.md` | `6c0d413f1684c7817071290b7cca42e0151d91d2` |
| 事業1–15 P639 | `3698dd8dfe7b3d8a71437d390ee44055a11017cd` | `e0406e7bfb25762893bf7012a3cf428b33a317a7` | Record patrol 639 seven-division B04 evidence status / `codex/returns/businesses-1-15.md` | `89696b498a671656fc7d2215221c328fb49be712` |
| 事業16–50 P639相当 | `aaf827404b71be3a904200379cb16ca5e590045e` | `2bdbde17665278e8c03ef1c047ff6c693e4b917d` | Record patrol 639 source availability and row mapping / `codex/returns/businesses-16-50.md` | `9314d81f57d8d76c0675c12c272eb299529bac51` |
| B51代替 P685相当 | `8e9290d9ab1f813b38afdcbd384b68d66c656731` | `6e2dc9ef4c57484be7fd273e4a9e6737ecb899e0` | Record patrol 685 prerequisite source availability / `codex/returns/businesses-51-100.md` | `7de1dd55539b951b149b7f7c42b6b829dceab1e2` |
| 商業 P630 | `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3` | `e6e906ff237ab39beab6e7d3b783a3ff123338f3` | Record patrol 630 P386 evidence availability / `codex/returns/commercial.md` | `73624047409242c25f79e69af4d4633b144fdcdf` |
| CORE P652 | `23548f753fa8b3088fd461ec41e7e4a0fe227d46` | `ab2475207e246f671ee6487c1e7981486ceded7a` | Record patrol 652 evidence status / `codex/returns/core.md` | `a56534eed4c2016f340b064d32ee408556446bdb` |

HQ P629独立検証本文commit `b3c4c2e28efbc8ea433d16c46c1d0c1327bdbcb9` も再読・照合した。parent `197a3ee78e7f00f8195a7f7d708bc6dc8c173033`、subject `Record patrol 629 independent verification`、path `codex/returns/hq.md`、raw commitとblob `238b63276457f12c8b79b71acf53bc075db2036d` の再hash一致。指定HQ SHA `8ff793e…` はその子commitで、P629後のref移動（commercial/CORE更新）を記録しており、P629検証本文commitは親 `b3c4c2e…`。commit上の役割差を維持する。

## 本文照合と未取得境界

- **HQ:** P629本文と後着ref記録を確認。Build P621の独立照合、P628後着ref追跡、P613 statusが記録される。HQのP629本文は今回の追加ref `f4e2…`（商業）と `23548…`（CORE）をSHA-onlyで記録していたので、両方の本文を本巡回で確認した。
- **事業1–15 P639:** B04の5原票（個別価格決裁票、承認者、現任責任者、owner/claim receipt、編集権限receipt）と保管/提示担当者・正規取得経路はNot retrieved/UNKNOWN。表示価格を決裁扱いせず、対外照会・価格・判定変更なし。
- **事業16–50 P639相当:** 表示名と入力行の対応はB16「ランサーズ」341行、B20「Kolabtree」231行として記録。確認範囲ではB20の表示差なし。一方、既知のE15/U15差はB15「シュフティ」に帰属し、claim/権限/key/crosswalk等未確認のため本番修正不可・未承認。原典・custodian・U1/U2・同一取引ID入金はNot retrieved/UNKNOWN。P613見出し差、P210、Clarify4は未解決。
- **B51代替 P685相当:** `goal-reset/42`本文、原票14件、6本への割当、現任者台帳はNot retrieved。実宛先確定0/6はUNKNOWN、送信・到達なし。P466記載差、P210、Clarify4は未解決。
- **商業 P630:** P386承認一覧、各事業原票・locator・権限、照合event/正規日、取引母集団と件数、同一取引IDの実入金はNot retrieved/UNKNOWN。取引0件とは扱わない。内部register等は一次原票ではなく、P386未検証。
- **CORE P652:** goal-reset/34正式原典、個人custodian/claim/locatorはUNKNOWN。Windows原票は11群30行すべてnot retrieved、記入済receiptは0件。「取得済み2」「取得5群」を示す一次証跡なし。CMD1020 BLOCKED。

これは各laneの記録内容とGit履歴の整合性確認であり、業務上の申告を外部一次証跡で独立検証したことを意味しない。

## 巡回622後着refの解消

巡回622の読了後記録にSHA-onlyで残ったHQ `8ff793e…`、事業1–15 `3698dd8…`、事業16–50 `aaf82740…` の本文・parent・path/blobを今回確認し、未検証状態を解消した。各SHAは今回の開始cutoffと一致。

## P613独立Build完了本文・正規SHAの確認

Buildの tracked tree に `codex/returns/build-out/patrol-613.md` はなく、Build path/historyでも専用レポートは見つからなかった。Buildに存在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はparent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` の集約commit。raw objectの再hashは同SHA。誤記として過去に示された `…d891f56c` はcommit objectとして存在しない。

HQ側にP613見出しの独立検証commit `ac08b8ed2532f886771201a67dab8386a7a736c1`（parent `19f056eb65ac8e315116307b99ebe0248b51891f`、`Record patrol 613 independent verification`、path `codex/returns/hq.md`）を確認した。本文は「Build P605独立照合」を扱うHQ記録であり、Build専用P613完了本文の特定にはならない。Build P613専用本文および正規SHAの対応は引き続き**未解決**。

## 本文読了後のref

本文照合後の `git ls-remote` はBuild `eef7464803e1e62081f082b125ed94d37295fe87`、HQ `8ff793e169a58bbb29faf36a8d5d699ea0c834f2`、事業1–15 `3698dd8dfe7b3d8a71437d390ee44055a11017cd`、事業16–50 `aaf827404b71be3a904200379cb16ca5e590045e`、代替 `eb795be55fca6c9a47f030a5a53292c242d26971`、商業 `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3`、CORE `23548f753fa8b3088fd461ec41e7e4a0fe227d46`。代替は読了後に `8e9290d…` から `eb795be…` へ進行したためSHAのみ記録、本文未読・未検証として分離。他laneは読了時の検証済みSHAから不変。

初回push後の再測定では事業1–15 `c659155f9d47adc064cdad3011d1f3fdce3d1132`、事業16–50 `897914b4d11c602eba14e4da99b098c0485e5aef`、商業 `1d2d92bcd7daa059eccac74d59b5d761d21cada7`、CORE `bcb19626e04fad56c43e513edb9f2de642c3c63a` へ進行。4件ともSHA-onlyで本文未読・未検証として次巡回へ分離。Build先端は `c7a7242388e31f19870bf426359a67adec82b303`、HQ `8ff793e169a58bbb29faf36a8d5d699ea0c834f2` と代替 `eb795be55fca6c9a47f030a5a53292c242d26971` は直前測定から不変。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。未取得事項は推測で補わない。

### やりのこしたことは？

- Build P613専用完了本文と正規SHAを一次記録から特定する。
- P210 cutoff表不一致、Clarify項目4の訂正原典、事業16–50 P613見出し番号差の根拠を取得する。
- B51元タスク独立read logと新後着ref `eb795be55fca6c9a47f030a5a53292c242d26971` の本文を確認する。
- 各laneの業務原票・権限・receipt/QA、P386承認資料、同一取引IDの実入金、本人労力の一次証跡を取得する。

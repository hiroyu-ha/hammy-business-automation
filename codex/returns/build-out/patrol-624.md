# 巡回624 — 671分6レーン照合、P613/P620 Git実在調査

## 前回完了・開始時先端

巡回623完了本文 `codex/returns/build-out/patrol-623.md` を実読した。報告SHA `d7ef9b7706b03b448792512ebefc0622fa0471b2` は、作業開始時の `git ls-remote origin refs/heads/codex/build-out` と一致した。開始時に7 refsを実測してからfetchした。Buildと6レーンの指定cutoffはすべて実測と一致。

| ref | 開始時 `git ls-remote` 実測SHA | 結果 |
|---|---|---|
| `codex/build-out` | `d7ef9b7706b03b448792512ebefc0622fa0471b2` | 前回報告と一致 |
| `codex/hq-return` | `e5b80b09baf1757d1e3921fd53c68c81fa4b1db9` | 指定cutoffと一致 |
| `codex/businesses-1-15-return` | `c659155f9d47adc064cdad3011d1f3fdce3d1132` | 指定cutoffと一致 |
| `codex/businesses-16-50-return` | `897914b4d11c602eba14e4da99b098c0485e5aef` | 指定cutoffと一致 |
| `codex/businesses-51-100-return` | `eb795be55fca6c9a47f030a5a53292c242d26971` | 指定cutoffと一致 |
| `codex/commercial-return` | `1d2d92bcd7daa059eccac74d59b5d761d21cada7` | 指定cutoffと一致 |
| `codex/core-return` | `bcb19626e04fad56c43e513edb9f2de642c3c63a` | 指定cutoffと一致 |

作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。初回コミット前に `git log` で署名表示を確認する。

## 671分の返却本文・commit・parent・path/blob・再hash

各返却本文とcommit差分を実読した。raw commit objectのSHA再計算、parent、subject、変更path、tree blob SHAとblob bytesの再hashを確認し、すべて一致。

| lane / 内容 | commit | parent | subject / changed path | blob SHA = bytes再hash |
|---|---|---|---|---|
| HQ・P630後着ref記録 | `e5b80b09baf1757d1e3921fd53c68c81fa4b1db9` | `432da8db9e1d718e0a600e451e0261027010e2cc` | `Record patrol 630 post-push ref movement` / `codex/returns/hq.md` | `84a810f60b2eeefe0148fb9e05a92b65cadf2476` |
| 事業1–15・P640 | `c659155f9d47adc064cdad3011d1f3fdce3d1132` | `3698dd8dfe7b3d8a71437d390ee44055a11017cd` | `Record patrol 640 B04 source delta check` / `codex/returns/businesses-1-15.md` | `2f5a261106ad5e21ab9cd76375a30e32859fea4f` |
| 事業16–50・P640相当 | `897914b4d11c602eba14e4da99b098c0485e5aef` | `aaf827404b71be3a904200379cb16ca5e590045e` | `Record patrol 640 source availability and B20 status` / `codex/returns/businesses-16-50.md` | `920d1159f8a519ae8bd6bcc26ccc39984e35d0f4` |
| 事業51–100代替・P686相当 | `eb795be55fca6c9a47f030a5a53292c242d26971` | `8e9290d9ab1f813b38afdcbd384b68d66c656731` | `Record patrol 686 prerequisite source availability` / `codex/returns/businesses-51-100.md` | `3faa5568796825858c6bf93ddced9d0c7510a05b` |
| 商業・P631 | `1d2d92bcd7daa059eccac74d59b5d761d21cada7` | `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3` | `Record patrol 631 P386 evidence availability` / `codex/returns/commercial.md` | `73ceda61444954bc94ab93b22bad728ad9292533` |
| CORE・P653 | `bcb19626e04fad56c43e513edb9f2de642c3c63a` | `23548f753fa8b3088fd461ec41e7e4a0fe227d46` | `Record patrol 653 evidence status` / `codex/returns/core.md` | `f08aaabe14e6e37b2bd4106977ea8d6b4dee6013` |

### 本文上の状態と役割

- **HQ:** 指定commitはP630の独立検証本文そのものではなく、親 `432da8db9e1d718e0a600e451e0261027010e2cc`（`Record patrol 630 independent verification`）に対する後着ref移動記録。親本文はP622 Build照合、P621後着commit、P613差分を記載する。HQ P630本文と後着ref記録を区別して登録した。
- **事業1–15:** P640の差分確認本文。確認範囲でB04固有の決裁票、正式locator、承認者・現任責任者、owner/claim・編集権限receipt、保管提示担当は引き続きNot retrieved/UNKNOWN。価格表示を決裁扱いせず、対外照会・価格・判定の変更なし。
- **事業16–50:** P640相当本文。B20「Kolabtree」の表示行対応は取得したが、承認済stable key/crosswalkではない。B20の確認対象セルに表示差はなく、B15のE15/U15差は別件として維持。custodian、canonical、B20承認key、U1/U2原票・receipt、入金証跡はNot retrieved/UNKNOWN。613見出し番号差、P210、Clarify4は未解決。
- **事業51–100代替:** P686相当の前提資料可否本文。`goal-reset/42`承認済み本文、14原票、6本への割当、現任者台帳は未取得。証跡に基づく実宛先確定は0/6（UNKNOWN）で、不存在や送信済みを意味しない。STOP/HOLD50維持。
- **商業:** P631のP386証跡可否本文。承認済み対象一覧、原票/locator、担当者権限、公式照合event・日付、取引件数・基準snapshot、同一取引IDの実入金証拠はいずれも未取得/UNKNOWN。取引0件とは扱わず、P386未検証を維持。
- **CORE:** P653証跡状況本文。goal-reset/34正式原典、custodian、原票/receiptは未取得。Windows原票30行は未取得、記入済receipt 0件。「取得済み2」「取得5群」の一次証跡未確認、CMD1020 BLOCKED。

ここで確認したのはGit上の返却本文・履歴・blobの整合性であり、業務主張を外部一次資料で独立検証したこと、運用安定性、収益達成、PASS判定を示すものではない。

## 巡回623で分離された後着4 ref

P623本文でSHA-only・未読として分離された事業1–15 `c659155f…`、事業16–50 `897914b4…`、商業 `1d2d92bc…`、CORE `bcb19626…` は、本巡回の開始cutoffで本文・parent・path/blob・raw commit/blob再hashを照合済みに更新した。B51代替 `eb795be…` も今回cutoffの指定対象として同様に照合した。

## P620 ref/object実在調査

P620の記録をcommit履歴とobjectとして追跡した。

| commit | parent | subject | 変更path | blob SHA = 内容再hash |
|---|---|---|---|---|
| `8d174866f2f8119895a401e1b86b2904c4e7f977` | `e07d80d06eae1f7c3a19f2223b3c9636f84baf73` | `Aggregate patrol 620 lane returns` | `codex/returns/build-out.md`; `codex/returns/build-out/patrol-620.md`; `codex/sessions/registry.md`; `operations/stability-ledger.md` | `ad59ab438fab8af771c5113b7d233d7e920fc498`; `5673a85b0dfe19b6177a616b240d19566d759631`; `d8e59752f581431cae6c74d5d54863f11348ad36`; `1675af8a3a6b37a3cc4ad2c2dbd3f01e8980d7d6` |
| `a9b81c4c1d81073737245758c539a2693c6c9b75` | `8d174866f2f8119895a401e1b86b2904c4e7f977` | `Record patrol 620 late lane movements` | same four paths | `4d51f1229403002221f72d6fa258ddb28d66811c`; `cd8fbe5beff26c6a132b5170fd5f8bcad2dd1d43`; `b99cd97c6a6f70d69131401ccbf38d0c1b2663f6`; `9633b42010c46435d117a7936da4e95e03862ecf` |
| `7ae701ea47da42882cf24f35b75d6d3f4012ba13` | `a9b81c4c1d81073737245758c539a2693c6c9b75` | `Record patrol 620 B16 and CORE movements` | same four paths | `305c17a19eb96a1ef3857a7640a375de2aea14bb`; `b3371a5f7675428751679a8424dc2e216d759534`; `d6856c715f78c70614809f560e6a5fc757f95172`; `028294b70061140ffc2d077df8aeacbc6027bd0b` |

3 commit objectの再hash、parent、subject、変更path、全blobの再hashが一致し、初回P620集約 `8d174866…` は `origin/codex/build-out` の祖先として現在のBuild履歴に存在する。P620の返却本文 `patrol-620.md` もその集約commitに追加され、後続2件のref移動記録に更新されている。したがって**P620集約commit/記録のGit実在は確認済み**。ただし3件はBuild履歴上のcommitであり、これらを別名の独立ブランチrefが存在する証拠とは扱わない。P620で報告された各レーン業務事実をGit照合だけで独立立証するものでもない。

## P613独立Build完了本文・正規SHA

Build履歴とtracked treeで `codex/returns/build-out/patrol-613.md` を検索したが見つからない。申告されていた `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はGit commit objectとして存在しない。実在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はraw hash再計算一致、parent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` であり、`patrol-612.md` とBuild集約記録等を更新したaggregate-label commit。HQ側のP613見出し記録もBuild P605独立照合を扱い、Build専用P613完了本文の代替にはならない。よって独立完了本文と正規報告SHAの対応は**未特定・未解決**のまま維持する。

## 読了後のref測定

本文照合後の `git ls-remote` ではBuild/HQ/B1–15/B16–50/COREは開始cutoffから不変。B51代替は `d7fc980ca047608bad5b01f7ff3fa2523ec18c9d`、商業は `75e7e8edb24bfa5837329735ce321740f800064e` へ進んでいた。両者はこの測定時点ではSHAのみ記録し、後着本文・object・parent・blob未読/未検証として分離する。これらを本巡回で検証済みの内容に混ぜない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致、Clarify項目4、事業16–50のP613見出し差は未解決のまま保持。未取得を推測で補っていない。

### やりのこしたことは？

- P613専用Build完了本文と正規SHAの対応は未特定。
- P210 cutoff表不一致、Clarify項目4の訂正原典、事業16–50のP613見出し番号差の根拠は未取得。
- B51元タスク独立read log、各laneの業務一次原票・権限・receipt/QA、P386承認・取引証跡、同一取引IDの実入金、本人労力の一次証跡は未取得/UNKNOWN。
- 読了後のB51代替 `d7fc980ca047608bad5b01f7ff3fa2523ec18c9d` と商業 `75e7e8edb24bfa5837329735ce321740f800064e` はSHAのみ確認、本文未読・未検証。

## 初回push後に観測したref前進（SHAのみ）

2026-12-07 20:55 JST頃のpush後 `git ls-remote` でBuildは `60bc07033e4abcb06c9415769a32d38de80763b5` と一致。開始cutoff・本文読了時からさらに進んだ4レーンはSHAのみ記録し、本文・commit・parent・path/blob未読/未検証として分離する。B51代替と商業は前節の読了後SHAから変化なし。

| ref | push後観測SHA | 状態 |
|---|---|---|
| `codex/build-out` | `60bc07033e4abcb06c9415769a32d38de80763b5` | push SHAと一致 |
| `codex/hq-return` | `753d5656b269466c61081fa38ab1930932c9ed07` | SHAのみ・本文未読・未検証 |
| `codex/businesses-1-15-return` | `ffacbbbd9e8033eb36dfc1fd26710eadd10e3356` | SHAのみ・本文未読・未検証 |
| `codex/businesses-16-50-return` | `c028ae3b1f0959541f58555de695b273ea82bfe0` | SHAのみ・本文未読・未検証 |
| `codex/businesses-51-100-return` | `d7fc980ca047608bad5b01f7ff3fa2523ec18c9d` | 前節のSHAのみ状態を維持 |
| `codex/commercial-return` | `75e7e8edb24bfa5837329735ce321740f800064e` | 前節のSHAのみ状態を維持 |
| `codex/core-return` | `48def8d9751e7929cc0caea9e1d3d08bb10edf9c` | SHAのみ・本文未読・未検証 |

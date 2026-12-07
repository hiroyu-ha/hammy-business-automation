# 巡回622 — 669分6レーン照合

## 前回完了・開始時先端

巡回621本文 `codex/returns/build-out/patrol-621.md` を実読した。前回報告SHA `4af749d347f5a9ecd39e191161279c8888587a91` は開始時 `git ls-remote` の `codex/build-out` と一致。fetch後HEADも一致した。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時 `git ls-remote` 実測値（fetchより前）:

| ref | 実測SHA | 指示記載値との関係 |
|---|---|---|
| `codex/build-out` | `4af749d347f5a9ecd39e191161279c8888587a91` | 一致 |
| `codex/hq-return` | `197a3ee78e7f00f8195a7f7d708bc6dc8c173033` | 一致 |
| `codex/businesses-1-15-return` | `e0406e7bfb25762893bf7012a3cf428b33a317a7` | 一致 |
| `codex/businesses-16-50-return` | `2bdbde17665278e8c03ef1c047ff6c693e4b917d` | 一致 |
| `codex/businesses-51-100-return` | `8e9290d9ab1f813b38afdcbd384b68d66c656731` | 指定 `6e2dc9ef…` の後続 |
| `codex/commercial-return` | `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3` | 指定 `e6e906ff…` の後続 |
| `codex/core-return` | `23548f753fa8b3088fd461ec41e7e4a0fe227d46` | 指定 `ab247520…` の後続 |

指定SHAのうち4件（HQ・事業1–15・事業16–50・CORE）は開始時実測と一致。後続3件も開始時点で取得されていたため、それぞれ指定SHAと実測先端の双方を照合した。

## commit・parent・変更path/blob・再hash

各commit raw objectを `git cat-file commit | git hash-object -t commit --stdin` で再hashし、SHA・parent・subject・変更pathを確認した。tree中の変更blob SHAとblob内容の再hashが表の全件で一致。

| lane / 対象 | commit | parent | subject / path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P628後着記録 | `197a3ee78e7f00f8195a7f7d708bc6dc8c173033` | `3f75a1652b1379c16b95005ca01acd4ba3a54f9a` | Record patrol 628 post-push ref movements / `codex/returns/hq.md` | `cc2780a706d6367c0b6bfbbacab69a2e1dae1a69` |
| 事業1–15 P638 | `e0406e7bfb25762893bf7012a3cf428b33a317a7` | `b12ee54b63267681101b415ab63376c0224b0492` | Record patrol 638 B04 source status / `codex/returns/businesses-1-15.md` | `475632970a14cc51c7746f7884e6f3cfdd5d6559` |
| 事業16–50 P638相当 | `2bdbde17665278e8c03ef1c047ff6c693e4b917d` | `77a8ba7b2927b49b8195ea19403457f6b0226c44` | Record patrol 638 source availability and display gate / `codex/returns/businesses-16-50.md` | `644c725cc135fee5d98557aa286287592e535d0f` |
| B51代替 P684相当 | `6e2dc9ef4c57484be7fd273e4a9e6737ecb899e0` | `fea697b2a19e713489cefbb06e6a4bb483a6975a` | Record patrol 684 approval evidence and recipients / `codex/returns/businesses-51-100.md` | `56fc0e8d84410dbda310daa53968da3354400012` |
| 商業 P629 | `e6e906ff237ab39beab6e7d3b783a3ff123338f3` | `32a3083e407936bfd2d869213de369ef770ddf33` | Record patrol 629 P386 evidence availability / `codex/returns/commercial.md` | `c4bf354771f2a4100fff7c5e12c8df33607367d6` |
| CORE P651 | `ab2475207e246f671ee6487c1e7981486ceded7a` | `61bf4f1d44fe4e8524b80c138cd2c0921cd16326` | Record patrol 651 evidence status / `codex/returns/core.md` | `e7189026ff331429d51c47abfe383424a9820a9a` |
| B51代替 P685相当（開始時後続） | `8e9290d9ab1f813b38afdcbd384b68d66c656731` | `6e2dc9ef4c57484be7fd273e4a9e6737ecb899e0` | Record patrol 685 prerequisite source availability / `codex/returns/businesses-51-100.md` | `7de1dd55539b951b149b7f7c42b6b829dceab1e2` |
| 商業 P630（開始時後続） | `f4e2e79df22b5bc807401ec7bc39409c4e9f5cb3` | `e6e906ff237ab39beab6e7d3b783a3ff123338f3` | Record patrol 630 P386 evidence availability / `codex/returns/commercial.md` | `73624047409242c25f79e69af4d4633b144fdcdf` |
| HQ P629検証（開始時後続） | `b3c4c2e28efbc8ea433d16c46c1d0c1327bdbcb9` | `197a3ee78e7f00f8195a7f7d708bc6dc8c173033` | Record patrol 629 independent verification / `codex/returns/hq.md` | `238b63276457f12c8b79b71acf53bc075db2036d` |
| CORE P652（開始時後続） | `23548f753fa8b3088fd461ec41e7e4a0fe227d46` | `ab2475207e246f671ee6487c1e7981486ceded7a` | Record patrol 652 evidence status / `codex/returns/core.md` | `a56534eed4c2016f340b064d32ee408556446bdb` |

HQの巡回628本文commit `3f75a1652b1379c16b95005ca01acd4ba3a54f9a` も親 `ec3da885189cb8a6d6c5d5b4019266be640b2495`、subject `Record patrol 628 independent verification`、path `codex/returns/hq.md`、raw commit再hash一致を確認。blob `6677da88180af47c9355796d7f7c37b35ebf3ac4` の内容再hashも一致した。依頼のHQ SHA `197a3ee…` はこの本文の直接子で、HQ本文に記録されたP628後着ref移動commitである。両者の役割を区別して台帳へ反映した。

## 本文照合結果

- **HQ:** P628独立検証commit `3f75a165…` とその子 `197a3ee…` を照合。子commitはP628 push後のref移動記録で、独立完了commitそのものではない。開始時にさらにP629検証 `b3c4c2e…` へ進行済みで、その本文も実読・照合した。
- **事業1–15 P638:** Drive/HQ資料を照合した記録では5原票、承認者・現任責任者、owner/claim・編集権限receipt、保管/提示担当者と正規経路は未取得/UNKNOWN。価格変更・照会送信なし。
- **事業16–50 P638相当:** 事業20原典・custodian・承認key/crosswalk・U1/U2・権限・receipt・同一取引ID入金は未取得/UNKNOWN。E15/U15本番修正は不可・未承認。P613見出し差、P210 cutoff表不一致、Clarify項目4は未解決。
- **B51代替 P684相当:** `goal-reset/42`承認本文、原票14件、6本への割当、現任者台帳はNot retrieved。証跡による実宛先確定0/6はUNKNOWNであり、対外送信・到達の主張なし。P685相当の後続本文も実読し、同じ未取得状態を確認。
- **商業 P629:** P386承認一覧、原票/locator/権限、scope照合eventと正規照合日、進行中取引の母集団・件数、同一取引IDの入金証跡は未取得/UNKNOWN。P386未検証、取引0件とは扱わない。P630後続本文も実読し状態継続を確認。
- **CORE P651:** goal-reset/34正式原典、個人custodian・claim・locatorはUNKNOWN。Windows原票11群30行は全件not retrieved、記入済receipt 0。CMD1020 BLOCKED。P652後続本文も実読し取得状態の継続を確認。

これはGit上のcommit・記録本文の整合性確認で、そこに記された業務上の主張を独立の一次証跡で検証したことを意味しない。

## P613独立本文・正規SHAの探索

Build履歴で `codex/returns/build-out/patrol-613.md` のpath/historyを検索したが該当なし。Buildに実在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はparent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` の集約commitで、raw commit再hash一致。依頼文に過去記載された `…d891f56c` はobjectとして取得できず、実在SHA末尾は `…d801f56c`。

HQ履歴にはcommit `ac08b8ed2532f886771201a67dab8386a7a736c1`（parent `19f056eb65ac8e315116307b99ebe0248b51891f`、`Record patrol 613 independent verification`、`codex/returns/hq.md`）と「巡回613 — Build P605独立照合」の本文がある。raw commit再hashとblob `41b0a804b995df09e3f3d485ed6d76e42e31a293` 再hashは一致した。これはHQ側のP613記録で、その本文が独立照合する対象はBuild P605。したがってBuild側P613専用完了本文・正規報告SHAの対応を確定する証拠ではない。P613の専用本文/SHA対応は未解決、推測で補わない。

## 読了後の先端

本巡回では、開始時にすでに先行していたB51代替・商業・HQ・COREの指定/後続commit本文を読んで照合した。これらの後続は開始時後続として上表に区分した。これから集約commitをpushした後、再度 `git ls-remote` を取り、読了後に新たに進んだrefはSHA-only・本文未読・未検証として追記する。

本文読了後・push前の `git ls-remote` でHQ `8ff793e169a58bbb29faf36a8d5d699ea0c834f2`、事業1–15 `3698dd8dfe7b3d8a71437d390ee44055a11017cd`、事業16–50 `aaf827404b71be3a904200379cb16ca5e590045e` への進行を観測した。これら3件はSHAのみの確認で本文未読・未検証として分離する。ほかのrefは直前に実読・照合したSHAから不変。Buildは引き続き `4af749d347f5a9ecd39e191161279c8888587a91`。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期job変更・新規作成・再有効化なし。判定変更・PASS格上げなし。

### やりのこしたことは？

- Build P613専用完了本文と正規SHAの対応を一次記録から特定する。
- P210 cutoff表不一致、Clarify項目4の訂正原典、B16–50 P613見出し差の根拠を取得する。
- B51元タスク独立read log、各レーン原票・権限・receipt/QA、P386承認と取引原票、同一取引IDの実入金、本人労力の一次証跡を取得する。
- 未取得事項はUNKNOWN/Not retrievedとして維持し、STOP/HOLD50・判定を変更しない。

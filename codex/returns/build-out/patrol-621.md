# 巡回621 — 668分6レーンと後着refの照合

## 前回完了・開始時先端

巡回620完了本文 `codex/returns/build-out/patrol-620.md` を実読した。報告SHA `7ae701ea47da42882cf24f35b75d6d3f4012ba13` は今回開始時 `git ls-remote` のBuild先端と一致し、fetch後HEADも同じ。作業開始時Git identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時 `git ls-remote` 実測:

| ref | SHA |
|---|---|
| `codex/build-out` | `7ae701ea47da42882cf24f35b75d6d3f4012ba13` |
| `codex/hq-return` | `ec3da885189cb8a6d6c5d5b4019266be640b2495` |
| `codex/businesses-1-15-return` | `b12ee54b63267681101b415ab63376c0224b0492` |
| `codex/businesses-16-50-return` | `77a8ba7b2927b49b8195ea19403457f6b0226c44` |
| `codex/businesses-51-100-return` | `fea697b2a19e713489cefbb06e6a4bb483a6975a` |
| `codex/commercial-return` | `32a3083e407936bfd2d869213de369ef770ddf33` |
| `codex/core-return` | `61bf4f1d44fe4e8524b80c138cd2c0921cd16326` |

Buildの依頼開始時SHAと実測は一致し、指定6レーンもすべて開始時実測と一致した。

## commit・parent・path/blob・再hash照合

6件の本文を実読。commit raw object再hashはcommit SHAと一致し、各parentと変更pathを確認。tree blob SHAとblob内容の再hashも全件一致。

| lane / return | commit | parent | path | blob SHA = 内容再hash |
|---|---|---|---|---|
| 経営HQ P627検証 | `ec3da885189cb8a6d6c5d5b4019266be640b2495` | `ce5a62824c87847f991252fbd97a0d13da9b54b6` | `codex/returns/hq.md` | `6a62dc6e7cefc12b80b35343f888394f2043d9e5` |
| 事業1–15 P637 | `b12ee54b63267681101b415ab63376c0224b0492` | `606e869f265fba128955eded75a069f39a635454` | `codex/returns/businesses-1-15.md` | `36119fab7e467882bec856e83f76747e5e8c8028` |
| 事業16–50 P637相当 | `77a8ba7b2927b49b8195ea19403457f6b0226c44` | `cab00b3e47b8d84a3576fb288b489a8e0845c330` | `codex/returns/businesses-16-50.md` | `7a51d9665482f9d1580062cc3f4a446eb0e32e3c` |
| B51代替 P683相当 | `fea697b2a19e713489cefbb06e6a4bb483a6975a` | `427e412bb09a4646d748aae5e22c0b280c909273` | `codex/returns/businesses-51-100.md` | `766a85cc597dc4d9d99e2e216479ac232e168eda` |
| 商業 P628 | `32a3083e407936bfd2d869213de369ef770ddf33` | `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b` | `codex/returns/commercial.md` | `5c8b5564e8eaa4777990f6f792ed040a12503e67` |
| CORE P650 | `61bf4f1d44fe4e8524b80c138cd2c0921cd16326` | `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` | `codex/returns/core.md` | `d8c7c3da63207aeb0d4d73a1d3e5051683434d1b` |

## 本文実読と後着6ref

- **HQ P627検証:** 指定Build SHA `e07d80d…` のraw object・parent・変更4 path/blobを再確認。これはP619 aggregateではなく後着記録commitで、P619 aggregate `e39ba389…` とparent chainで区別される。P613の実在aggregate-label `3dab5fb…d801f56c` とobject不在の申告 `…d891f56c` も確認したが、P613専用本文/正規SHAの対応は未解決。
- **事業1–15 P637:** 更新後HQ v42、横断index v81、Drive/Gmail確認範囲ではB04の個別価格決裁、承認者、現任責任者、owner/claim・編集権限receipt、保管/提示担当者と正規経路はNot retrieved/UNKNOWN。¥980は決裁ではなく、価格変更・照会送信なし。
- **事業16–50 P637相当:** HQ v42 rev495とindex v101、対象シート・入力行を確認。E15/U15旧表示、345/346の同一取引386567の取消・再予約未成立、347別取引、参照範囲とgrid終端の不一致、同日tie-breakなしが継続。承認済みkey/crosswalk、custodian、U1/U2原票、権限/receipt、同一ID入金はNot retrieved/UNKNOWN。本番修正は不可・未承認。P613番号差、P210、Clarify4は未解決。
- **B51代替 P683相当:** `goal-reset/42`本文、14原票、6割当、現任者台帳は未取得。実宛先確定0/6はUNKNOWNで不存在を示さない。外部送信・到達なし。
- **商業 P628:** 参照した内部資料は追跡資料で、承認一覧・業務原票・権限の一次記録ではない。P386対象一覧、原票ID/locator、権限、照合event/最新日、取引母集団・件数、同一ID入金は未取得/UNKNOWN。検索0件は不存在証明ではなく、P386未検証。
- **CORE P650:** `goal-reset/34`正式原典・個人custodian/current claim/locatorは未取得/UNKNOWN。Windows原票30行/11群は未取得、記入済receipt 0件。「取得済み2」「取得5群」の一次証跡なし。CMD1020 BLOCKED。

巡回620で読了後・push後のSHA-onlyとして分離した6ref（HQ `ec3da885…`、事業1–15 `b12ee54b…`、事業16–50 `77a8ba7b…`、B51代替 `fea697b2…`、商業 `32a3083e…`、CORE `61bf4f1d…`）は今回すべて指定cutoffと一致し、本文とGit実体を照合した。

## P613独立完了本文の探索

Build履歴の `patrol 613` subject検索を再実施。Build側に実在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はparent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` のaggregate-label commit。申告SHA `3dab5fb…d891f56c` はobject不在。Build tracked path/historyに `codex/returns/build-out/patrol-613.md` はなく、各laneのP613 subjectは独立Build完了本文の証拠にならない。本文と正規SHAはNot retrieved/UNKNOWN、未解決を維持する。

## 読了後のref測定

読了後の `git ls-remote` は開始時のBuildおよび6 lane先端とすべて一致し、読了後移動なし。

初回push後の測定で事業1–15 `e0406e7bfb25762893bf7012a3cf428b33a317a7`、B51代替 `6e2dc9ef4c57484be7fd273e4a9e6737ecb899e0` への前進を観測。SHAのみ・本文未読・未検証として次巡回へ分離する。Buildは `cc1efe986359e774168339aca1c8d6a26ece57aa`。他laneは今回の測定で開始cutoffから不変。

2回目のpush後測定では事業16–50 `2bdbde17665278e8c03ef1c047ff6c693e4b917d` への前進を観測。SHAのみ・本文未読・未検証で次巡回へ分離する。他laneは前回観測から不変。Buildは `64b4e1a29604da7628c1553108d817b0b8780c5a`。

3回目のpush後測定で商業 `e6e906ff237ab39beab6e7d3b783a3ff123338f3` への前進を観測。SHAのみ・本文未読・未検証で次巡回へ分離する。他laneは前回観測から不変。Buildは `8a06f31cd92988432ee47c04ae19e28469199a05`。

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。未取得は推測で補っていない。

### やりのこしたことは？

- P613独立Build完了本文と正規SHAを特定する。
- P210 cutoff表不一致、Clarify項目4、事業16–50 P613番号差の一次根拠を取得する。
- B51元タスク独立read log、各laneの原票・権限・receipt/QA、同一取引ID入金、本人労力の一次証拠を取得する。
- 初回push後に進んだ事業1–15 `e0406e7bfb25762893bf7012a3cf428b33a317a7` とB51代替 `6e2dc9ef4c57484be7fd273e4a9e6737ecb899e0` の本文を次巡回で照合する。
- 2回目のpush後に進んだ事業16–50 `2bdbde17665278e8c03ef1c047ff6c693e4b917d` の本文を次巡回で照合する。
- 3回目のpush後に進んだ商業 `e6e906ff237ab39beab6e7d3b783a3ff123338f3` の本文を次巡回で照合する。

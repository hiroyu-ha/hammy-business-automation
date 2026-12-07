# 巡回619 — 666分6レーン返却と後着refの照合

## 前回完了・開始先端

巡回618完了本文 `codex/returns/build-out/patrol-618.md` を実読した。報告先端 `7b9feba62e34114bf128c3c5c6c7d83811cf8944` は今回開始時 `git ls-remote` のBuild先端と一致し、fetch後HEADも同じだった。作業開始時のGit identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時 `git ls-remote` 実測（開始先端はこの実測値のみを採用）:

| ref | SHA |
|---|---|
| `codex/build-out` | `7b9feba62e34114bf128c3c5c6c7d83811cf8944` |
| `codex/hq-return` | `5aa4120e1fcebf5f6c1fdf631f7016fad1c4c919` |
| `codex/businesses-1-15-return` | `82d62b8231b5ec43df4f1a1840b6cf827f80798c` |
| `codex/businesses-16-50-return` | `87664356559e7dea15d3c93cf61452229f2a00be` |
| `codex/businesses-51-100-return` | `427e412bb09a4646d748aae5e22c0b280c909273` |
| `codex/commercial-return` | `be12175f0e18d5285cd2c579487833153442f3ec` |
| `codex/core-return` | `73974a8a3389e6cc6ce7389638352ee781a62047` |

依頼に記載されたBuild先端と開始時実測は一致。前回巡回618が後着・未検証として分離した6件のうち5件は今回開始先端と同一。B51代替だけは後着 `821a22ea7db07ae193b9eb0a7f5e309af90f22db` からさらに `427e412bb09a4646d748aae5e22c0b280c909273` へ進んでいたため、旧後着と現先端の両方を照合した。

## commit / parent / path / blob・再hash

対象6レーン最新先端と、618で後着として分離され今回本文確認したB51代替の先行commitを照合。raw commit object再hash、parent、changed path、tree blob SHAとblob内容再hashは全件一致。

| レーン / 記録 | commit | parent | path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P625検証 | `5aa4120e1fcebf5f6c1fdf631f7016fad1c4c919` | `7a9cbc59eb958872544b8897acebf43ce7f9198a` | `codex/returns/hq.md` | `30cda38afb9de096509c131caa0af56e79831942` |
| 事業1–15 P635 | `82d62b8231b5ec43df4f1a1840b6cf827f80798c` | `81da93a4d202a048f1ad1cfa9dbfe575b39d574a` | `codex/returns/businesses-1-15.md` | `fdbb80145720be360b50f265c0783fd1ae468d95` |
| 事業16–50 P635相当 | `87664356559e7dea15d3c93cf61452229f2a00be` | `06a4373b9dd8571e84e42faa468dab904c885a94` | `codex/returns/businesses-16-50.md` | `f3f011c94df03b1171be64f019411c566f248cf2` |
| B51代替 P682相当 | `427e412bb09a4646d748aae5e22c0b280c909273` | `821a22ea7db07ae193b9eb0a7f5e309af90f22db` | `codex/returns/businesses-51-100.md` | `9e3e8b4dab864a29986f57f2c76870adcc97f1e5` |
| 商業 P626 | `be12175f0e18d5285cd2c579487833153442f3ec` | `f205831691df2075fd3a1bc6d61a3bb570a31de2` | `codex/returns/commercial.md` | `947b276b52e0e13684083a6326b2af80f2ecea72` |
| CORE P648 | `73974a8a3389e6cc6ce7389638352ee781a62047` | `e9316378d5f5aa825c090c0c376754d34805d7a5` | `codex/returns/core.md` | `0399bef93d81966b496b08c935d112f4b7e2431b` |
| B51代替 P681相当（前回後着） | `821a22ea7db07ae193b9eb0a7f5e309af90f22db` | `5e3c67b4160c7ff58958516d9de3b1b1f8a32a20` | `codex/returns/businesses-51-100.md` | `cfd6e2fc2d41b7c6b25419cda0fe8877ca537a3d` |

## 本文照合

- **HQ P625:** 618/617 Build照合の記録を確認。P613専用本文はなお未特定。実在する `3dab5fb…d801f56c` はaggregate label、申告 `…d891f56c` はobjectなし。P210/Clarify4等の根拠不足も維持。
- **事業1–15 P635:** 接続済みDrive/Gmail等の確認範囲でB04個別決裁票、承認者・現任責任者、owner/claim receipt、編集権限receipt、保管・提示担当と正規経路はNot retrieved/UNKNOWN。¥980表示は承認ではなく、価格決定・照会送信なし。
- **事業16–50 P635相当:** HQ v42 rev494、index v101、実シートを再確認。E15/U15の345行由来表示は古く、346行は同一取引386567の取消・再予約未成立、347行は別取引。custodian、canonical locator、承認key/crosswalk、U1/U2原票、権限/receipt、同一ID入金はNot retrieved/UNKNOWN。E15/U15本番修正は不可・未承認。P613番号差、P210、Clarify4も未解決。
- **B51代替 P681相当（前回後着）:** `goal-reset/42`承認本文、原票14件、6割当、現任者台帳は未取得。実宛先確定0/6はUNKNOWNで不存在の証拠ではない。外部送信・到達なし。
- **B51代替 P682相当（開始時最新）:** P681を親とし、未取得原票・現任者台帳と0/6 UNKNOWNの状態を維持。証跡の追加なし。
- **商業 P626:** P386承認対象一覧、各事業原票ID/版/hash/locator、権限scope、公式照合event/日付、取引母集団・件数、同一ID入金は未取得/UNKNOWN。検索0件は不存在や取引0件の証明ではなく、P386未検証を維持。
- **CORE P648:** `goal-reset/34`正式原典・個人custodian/current claim/locator未取得。Windows原票30行・11群は未取得、記入済receipt 0件。「取得済み2/5群」の一次証跡なし。CMD1020 BLOCKED。

このため、巡回618の後着6ref（HQ `5aa4120e…`、事業1–15 `82d62b82…`、事業16–50 `87664356…`、B51代替 `821a22ea…`、商業 `be12175f…`、CORE `73974a8a…`）はすべて本文確認済み。B51代替の最新 `427e412b…` も追加で本文確認し、親子関係を確認した。

## P613独立完了本文の探索

Build全履歴の `patrol 613` subject検索を再実施。実在するBuild側commitは `3dab5fb5229ce241b1543faaf92e82b7d801f56c`（parent `76b5d552875220022725e36d2e94fc600836b9ad`、`Aggregate patrol 613 lane verification`）。申告された `3dab5fb…d891f56c` はobject不在。Build tracked path/historyに `patrol-613.md` はない。履歴には各レーンの `Record patrol 613 ...` があるが部門返却であり、独立Build完了本文とは確認できない。独立本文・正規報告SHAはNot retrieved/UNKNOWN、未解決を維持。

## 読了後のref移動

本文照合後の `git ls-remote` で事業1–15は `606e869f265fba128955eded75a069f39a635454`、商業は `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b` へ前進。SHAのみ観測し本文未読・未検証として次巡回に分離する。Buildは開始時 `7b9feba62e34114bf128c3c5c6c7d83811cf8944` のまま。HQ、事業16–50、B51代替、COREも今回の測定ではそれぞれ開始cutoffの値から移動なし。

初回push後の追加 `git ls-remote` でHQ `ce5a62824c87847f991252fbd97a0d13da9b54b6`、事業16–50 `cab00b3e47b8d84a3576fb288b489a8e0845c330`、CORE `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` へ前進を観測した。SHAのみ・本文未読・未検証として分離する。直前のpush後cutoff以降の移動であり、本報告の本文照合対象に含めない。Buildは `e39ba389693bc57da07d3441b9122e5fd4634fd8`。

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。未取得を推測で補っていない。

### やりのこしたことは？

- P613独立Build完了本文と正規SHAの特定。
- P210 cutoff表不一致、Clarify項目4、B16 P613番号差の原典取得。
- B51元タスク独立read log、各laneの原票・権限・receipt/QA・同一取引ID入金・本人労力の一次証拠取得。
- 読了後に進んだ事業1–15 `606e869f265fba128955eded75a069f39a635454` と商業 `dfcd9d6def5951ee4b6f3e2048d7919b8c75655b` の本文照合。
- 初回push後に進んだHQ `ce5a62824c87847f991252fbd97a0d13da9b54b6`、事業16–50 `cab00b3e47b8d84a3576fb288b489a8e0845c330`、CORE `d538f7d2086e4bae523e34310ab77b89d5ce8f6a` の本文照合。

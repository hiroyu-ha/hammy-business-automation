# 巡回618 — 665分6レーン返却の照合

## 前回完了・開始時先端

巡回617の完了記録 `codex/returns/build-out/patrol-617.md` を実読した。巡回617の初回aggregate SHAは `8d16182b79bd65cf0fe68e78c3c83768a518abc4`。同記録の後続追記には、HQ・代替・商業・CORE・事業1–15のref進行が記録され、Build先端は `bc2d52ef38288d43ec77e8a7732ed7454486aa0a` に到達している。今回開始時の `git ls-remote` 実測Build先端 `bc2d52ef38288d43ec77e8a7732ed7454486aa0a` は巡回617記録の最新Build先端と一致し、fetch後HEADも一致した。`bc2d52e` は `8d16182` の子孫（中間にP617後着ref記録commitあり）。開始cutoff値は実測値を使用した。

作業開始時のGit identity：`LPアトリエハマ <lpatorieham@gmail.com>`。開始時clean。

開始時 `git ls-remote`（Build、各return ref）:

| ref | 実測SHA |
|---|---|
| `codex/build-out` | `bc2d52ef38288d43ec77e8a7732ed7454486aa0a` |
| `codex/hq-return` | `7a9cbc59eb958872544b8897acebf43ce7f9198a` |
| `codex/businesses-1-15-return` | `81da93a4d202a048f1ad1cfa9dbfe575b39d574a` |
| `codex/businesses-16-50-return` | `06a4373b9dd8571e84e42faa468dab904c885a94` |
| `codex/businesses-51-100-return` | `5e3c67b4160c7ff58958516d9de3b1b1f8a32a20` |
| `codex/commercial-return` | `f205831691df2075fd3a1bc6d61a3bb570a31de2` |
| `codex/core-return` | `e9316378d5f5aa825c090c0c376754d34805d7a5` |

依頼に示された開始時Build SHAと実測値は一致。6 laneの依頼SHAも開始時実測値と一致した。

## Commit / parent / path / blob照合

各commit本文を読み、親commit・変更pathを確認した。各commit raw objectの再hashはcommit SHAと一致。表のblobはtreeから得たblob SHAとblob内容の再hashが一致した。

| lane / 完了記録 | commit SHA | parent | 変更path | blob SHA = 内容再hash |
|---|---|---|---|---|
| 経営HQ P624検証 | `7a9cbc59eb958872544b8897acebf43ce7f9198a` | `89499dd22be0377a5e82e4b3ecd6cdca003490c4` | `codex/returns/hq.md` | `e015221e63ef752d74a61be335ec7df0c31cadfe` |
| 事業1–15 P634 | `81da93a4d202a048f1ad1cfa9dbfe575b39d574a` | `266d3d8cf9aea43a399809398109dbc857177ab1` | `codex/returns/businesses-1-15.md` | `4b14fa5b1ea0f80368a8a094402376f0895d9166` |
| 事業16–50 P634相当 | `06a4373b9dd8571e84e42faa468dab904c885a94` | `83681c7d8efe21c62edd6b316dbb3babea6076a9` | `codex/returns/businesses-16-50.md` | `c0cf0d7da95ab0ee313cf28cdedec82224fd9571` |
| 事業51–100代替 P680相当 | `5e3c67b4160c7ff58958516d9de3b1b1f8a32a20` | `88d3a90ff4d084e1539628ce65ed1ec060465a4b` | `codex/returns/businesses-51-100.md` | `07d57964da549948dc1f37a3a7683c074d4b05b1` |
| 商業 P625 | `f205831691df2075fd3a1bc6d61a3bb570a31de2` | `b1a09337ac8599cf85a30e05bbfd4b2b801094ca` | `codex/returns/commercial.md` | `f16656c3cbbf2c66261b444f06928e2ed3534731` |
| CORE P647 | `e9316378d5f5aa825c090c0c376754d34805d7a5` | `a972e354222e0d71ccbcac2c477b7dbdf4642109` | `codex/returns/core.md` | `bb2dfd9948711e970310bef548f47b739d28ddcc` |

全6件で本文・parent・変更path・blob・commit/blob再hashの照合が一致した。各変更は表記の返却記録1ファイル。

## 本文実読と前回SHA-only分

- **HQ P624:** P616の独立照合とP613本文探索状況を記録。Build上の `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はP613独立完了本文ではなくaggregate label。申告SHA `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はobject不在。P613独立本文は未特定。
- **事業1–15 P634:** B04の価格決裁、承認者、現任責任者、claim/owner receipt、編集権限receipt、保管・提示担当と正規取得経路がNot retrieved/UNKNOWN。¥980表示は承認証拠ではなく、価格決定・照会送信なし。
- **事業16–50 P634相当:** HQ v42 rev494、index v101、実シートの記録。E15/U15表示の由来行345は古い。行346は同一取引386567の取消済で再予約なし、347は別取引。原典・custodian・key/crosswalk・U1/U2・権限・receipt・同一ID入金はNot retrieved/UNKNOWN。配備変更なし。P613見出し差は未解決。
- **事業51–100代替 P680相当:** `goal-reset/42`、14原票、6割当、custodian台帳は未取得。実宛先確定0/6は全てUNKNOWNで、不存在を意味しない。対外送信・納品なし。
- **商業 P625:** P386の承認一覧、事業原票/locator、owner権限、公式照合event/date、取引母集団/件数、同一ID入金はNot retrieved/UNKNOWN。Drive検索0件は不存在や取引0件の証明ではない。
- **CORE P647:** `goal-reset/34`正式原典・個人custodian/current claim/locator未取得。Windows原票30行、11群、receiptは未取得。CMD1020 BLOCKED維持。「2/5群取得」主張の一次証跡なし。

巡回617でSHA-only・未読に分離されたHQ `7a9cbc59…`、事業1–15 `81da93a4…`、B51代替 `5e3c67b4…`、商業 `f2058316…`、CORE `e9316378…` は今回cutoffで本文・Git tupleを照合し、未検証状態を解消した。事業16–50 `06a4373b…` も今回依頼の完了分として照合した。

## P613本文探索と未解決事項

Build履歴のP613検索で、実在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c`（parent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification`）を確認した。`…d891f56c` はcommit objectとして存在しない。Buildの追跡ファイル名にも独立 `patrol-613` 本文は見当たらず、各部門のP613記録はBuild独立完了本文の代替にできない。したがって、独立P613完了本文と正規SHAの特定は継続未解決。

P210 cutoff表不一致、Clarify項目4、B16のP613見出し番号差、B51元タスクの独立read logは未解決/Not retrieved。部門返却に記載の原票・権限・receipt・取引ID入金・労力証跡も未取得のまま。STOP/HOLD50維持。外部送信・応募・投稿・納品、定期job変更、新規作成・再有効化、判定変更、PASS格上げなし。

## 読了後のref移動（SHA-only）

本文読了後の再測定でB51代替は `821a22ea7db07ae193b9eb0a7f5e309af90f22db`、商業は `be12175f0e18d5285cd2c579487833153442f3ec` に進んでいた。いずれもSHAのみ観測し本文未読・未検証として分離する。他4 laneは開始cutoffから移動なし。これら後着本文は次巡回対象。

上記記録をpushした後の `git ls-remote` 再測定で、HQ `5aa4120e1fcebf5f6c1fdf631f7016fad1c4c919`、事業1–15 `82d62b8231b5ec43df4f1a1840b6cf827f80798c`、CORE `73974a8a3389e6cc6ce7389638352ee781a62047` への追加前進を観測した。これらもSHAのみ・本文未読・未検証として分離する。Buildはこのpushで作成した `c57f60ea757dbb1bb3261be0b0714d950d928039`。事業16–50は `06a4373b9dd8571e84e42faa468dab904c885a94`、B51代替 `821a22ea7db07ae193b9eb0a7f5e309af90f22db`、商業 `be12175f0e18d5285cd2c579487833153442f3ec` のまま。

2回目のpush後測定では事業16–50も `87664356559e7dea15d3c93cf61452229f2a00be` に前進。SHAのみ・本文未読・未検証で分離する。残る測定値は前回から不変、Buildは `3471ffbbf4819beb9e1bf98d526fe7fba12e43f8`。

### やりのこしたことは？

- P613独立完了本文と正規SHAを特定する。
- P210 cutoff不一致・Clarify項目4・B16番号差の原典を取得する。
- B51独立read log、各lane原票・権限・receipt、同一取引IDでの入金、本人労力の一次証跡を取得する。
- 読了後に進んだB51代替 `821a22ea7db07ae193b9eb0a7f5e309af90f22db` と商業 `be12175f0e18d5285cd2c579487833153442f3ec` の本文を次巡回で照合する。
- 追加測定で進んだHQ `5aa4120e1fcebf5f6c1fdf631f7016fad1c4c919`、事業1–15 `82d62b8231b5ec43df4f1a1840b6cf827f80798c`、CORE `73974a8a3389e6cc6ce7389638352ee781a62047` の本文を次巡回で照合する。
- 2回目のpush後に進んだ事業16–50 `87664356559e7dea15d3c93cf61452229f2a00be` の本文を次巡回で照合する。

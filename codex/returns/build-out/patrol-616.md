# 巡回616 — 巡回663分6レーン返却照合

## 前回完了本文・開始時先端

巡回615完了本文 `codex/returns/build-out/patrol-615.md` を実読した。前回報告Build SHA `61cb76438a7bcaa9615b52f7e268b5e190419474` は、開始時の `git ls-remote` 実測値と一致した。fetch後のBuild先端も一致。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時の本部実測はBuild `61cb76438a7bcaa9615b52f7e268b5e190419474`、HQ `05993130a240c19a37038ab447d1e79659694b86`、事業1–15 `65010561eb527e75572fcd1475232423d3b7b686`、事業16–50 `f349c89630d85cf5528d4f9b8750e4596320bc8f`、事業51–100代替 `88d3a90ff4d084e1539628ce65ed1ec060465a4b`、商業 `138ae879b29f35c7bad240b21983b8eb4c718ca7`、CORE `a48c9b96e2325a41378540bac1149a089c6c7dc3`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d`。

依頼された6 SHAのうち5件は開始時ref先端と一致した。代替レーンは依頼値 `ef27717ef386dad94df1322d1cb4d16827de88e6` に対し開始時refが `88d3a90ff4d084e1539628ce65ed1ec060465a4b` で不一致。依頼されたef277 commitは本文照合したが、開始時refの88d3は依頼cutoff後のSHAとして本文を開かず、SHA-only・未検証で分離した。88d3がef277の子孫かどうかは今回調べておらず、推定しない。

## 6件のcommit・parent・path/blob照合

各commit raw objectを再hashし、parentと変更pathを確認。返却ファイルのtree blob SHAとblob内容の再hashも比較した。下表の6件すべて一致。

| lane / return | commit SHA | parent | changed path | blob / content rehash |
|---|---|---|---|---|
| HQ P622検証 | `05993130a240c19a37038ab447d1e79659694b86` | `68ab90027aba684f366f7394322013bd05d9fe44` | `codex/returns/hq.md` | `8a6879adce0a025296b6b044818117e4ecfa6cb4` |
| 事業1–15 P632 | `65010561eb527e75572fcd1475232423d3b7b686` | `3bde16d00fc510eb582c23283532171ca93733e5` | `codex/returns/businesses-1-15.md` | `6a94b214291dbd608089b1f20c74f47a8b4395d9` |
| 事業16–50 P632相当 | `f349c89630d85cf5528d4f9b8750e4596320bc8f` | `2f5ae5c2f084d957b6a87fc50e93d85c219f29a8` | `codex/returns/businesses-16-50.md` | `dce098936275e05748dc526860bee47ebc8eb687` |
| 事業51–100代替 P678相当 | `ef27717ef386dad94df1322d1cb4d16827de88e6` | `afe60b5fb64ea14186c0c548c5e321e8ad7e0187` | `codex/returns/businesses-51-100.md` | `72b60d1a140f97558a93c08a5f0f3ef01b3b2d1e` |
| 商業 P623 | `138ae879b29f35c7bad240b21983b8eb4c718ca7` | `24eb27451c65cba4d2879285f8e88cf1a82f51de` | `codex/returns/commercial.md` | `c82b02a1f8ebe3055c5a9b94987b582272009573` |
| CORE P645 | `a48c9b96e2325a41378540bac1149a089c6c7dc3` | `d822947b01ce34cda226e2ed36be535399072cb3` | `codex/returns/core.md` | `e37798542046528fe8daa7a717321d2e7132d202` |

各commit SHA再hashとblob再hashは表記値に一致。

## 本文実読と証拠の境界

- **HQ P622検証:** 指定された `95e01…` と `Aggregate patrol 613 lane verification` の実在commitを区別して追跡している。P613独立本文は依然未特定。P210 cutoff表とClarify項目4の訂正原典は未取得。
- **事業1–15 P632:** B04の個別価格決裁票、価格承認者、現任責任者、owner/claim receipt、編集権限receipt、保管・提示担当者と正規取得経路はNot retrieved/UNKNOWN。¥980表示は決裁と扱わず、価格決定・照会送信なし。
- **事業16–50 P632相当:** HQ v42 revision 493、MASTER_INDEX v101、実シートを再確認。E15/U15には345行由来の取消後に古い表示が残り、346行は同一取引386567の旧枠取消済・再予約未成立、347行は別取引。custodian、canonical locator、B20 key/crosswalk、U1/U2原票、権限・receipt・同一取引入金はNot retrieved/UNKNOWN。修正配備不可・未承認。P613見出し差は未解決。
- **事業51–100代替 P678相当 (ef277):** `goal-reset/42`承認本文、14原票、6本への割当、現任者台帳は未取得。証跡で確定した実宛先は0/6（UNKNOWN）。対外送信・実到達先なし。P466差、P210、Clarify項目4は未解決。
- **商業 P623:** 接続済み資料の再確認でP386承認一覧、5事業の原票対応、実担当者/権限、公式照合event・日付、進行中取引の母集団と内訳、同一取引IDの入金証拠は未取得。検索結果0件を資料不存在や取引0件とは解釈せず、P386未検証のまま。
- **CORE P645:** goal-reset/34の正式原典、個人custodian/claim/locatorは未取得。Windows原票30行すべてnot retrieved、11群未取得、受入receipt記入済み0件。「取得済み2」「5群」の一次証拠は未確認、CMD1020はBLOCKED維持。

## 巡回613独立本文の特定継続

Build全履歴のsubject検索で実在したBuild側の `Aggregate patrol 613 lane verification` は `3dab5fb5229ce241b1543faaf92e82b7d801f56c`（parent `76b5d552875220022725e36d2e94fc600836b9ad`）のみ。前回記録のとおり申告された末尾 `…d891f56c` はGit objectとして存在しない。tracked objectsのパス検索でも独立 `patrol-613.md` は確認できない。履歴上の他laneに `Record patrol 613 ...` のsubjectはあるが、それらは各laneの返却であり、Buildの独立完了本文である根拠にはならない。今回も新たな独立本文や正規報告SHAは特定できず、未解決を維持する。

## 読了後のref移動・SHA-only分離

本文照合後の `git ls-remote` で事業1–15、HQ、商業の前進を観測。いずれも今回cutoff本文の読了後に進んだrefで、SHAのみ・本文未読・未検証として次回へ分離する。開始時に依頼cutoffから先行していた代替88d3も分離対象。

| lane | verified/requested cutoff | later SHA-only tip |
|---|---|---|
| 事業1–15 | `65010561eb527e75572fcd1475232423d3b7b686` | `266d3d8cf9aea43a399809398109dbc857177ab1` |
| HQ | `05993130a240c19a37038ab447d1e79659694b86` | `89499dd22be0377a5e82e4b3ecd6cdca003490c4` |
| 商業 | `138ae879b29f35c7bad240b21983b8eb4c718ca7` | `b1a09337ac8599cf85a30e05bbfd4b2b801094ca` |
| 事業51–100代替 | 指定 `ef27717ef386dad94df1322d1cb4d16827de88e6`; 開始時refは不一致 | `88d3a90ff4d084e1539628ce65ed1ec060465a4b` (開始時測定で既に先行) |

測定時点で事業16–50 `f349c89630d85cf5528d4f9b8750e4596320bc8f`、CORE `a48c9b96e2325a41378540bac1149a089c6c7dc3`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d` は開始cutoffから不変。

## 維持事項・残件

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期job変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P613独立本文/SHA対応、P210 cutoff表不一致、Clarify項目4、B16 P613見出し差、B51独立read log、B04/P386/COREの原票・権限・receipt、同一取引ID入金、本人労力の一次証拠は未解決またはNot retrieved/UNKNOWN。

**やりのこしたことは？** 新たに進んだHQ・事業1–15・商業および代替88d3の本文照合。P613独立完了本文と正規SHA、P210/Clarify4の原典、B16見出し差の根拠、B51独立read log、各レーンの原票・権限・receipt、同一取引ID入金・労力の一次証拠を取得する。

## push後の最終確認

push後の `git ls-remote` でBuild先端 `fe2886e139d9d08281aff9fdc82dfa4d6afe073b` を確認した。lane先端も本文読了後測定から不変（HQ `89499dd22be0377a5e82e4b3ecd6cdca003490c4`、事業1–15 `266d3d8cf9aea43a399809398109dbc857177ab1`、事業16–50 `f349c89630d85cf5528d4f9b8750e4596320bc8f`、代替 `88d3a90ff4d084e1539628ce65ed1ec060465a4b`、商業 `b1a09337ac8599cf85a30e05bbfd4b2b801094ca`、CORE `a48c9b96e2325a41378540bac1149a089c6c7dc3`）。この最終測定で新たなref移動はなし。作業ツリーclean。

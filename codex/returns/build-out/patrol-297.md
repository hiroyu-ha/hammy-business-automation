# 巡回297 集約（2026-12-04 JST）

## 前回完了本文・先端照合

巡回296完了本文 `codex/returns/build-out/patrol-296.md`（blob `668341395fc23fb00e597e9b9afa2ed1c03011b0` at Build P296）と報告先端 `78e70c8f92ae50b14ceb9f6a4636cde5672926e6` を確認した。本巡回開始時の `git ls-remote origin refs/heads/codex/build-out` は同SHAで一致。巡回296 commit parentは `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357`、author/committerはLPアトリエハマ <lpatorieham@gmail.com>。

本部指示に記された過去の基準cutoff（HQ P302、B1 P316、B16 P313、B51代替P351、商業P314、CORE P324）に対し、この実行環境で開始時に再測定した先端はすでに後続へ進んでいた。実測値を正として、P303/P317/P314/P352/P315/P325を本巡回開始cutoffとして実読し、前段cutoffは歴史的な比較点として扱った。

事業1–15 P316として指示文に記載された `181eeff8b5eb7bda6e1b4c2f7cae02fc5ba4eafb` は、fetchしたref内にGit objectとして存在せず（`git cat-file -t`でobject infoなし）。実測B1 P317 `8acf75b93a142ca7a15734fd12398d3aea229ed4` のparentは `181eeff8c24a7a584b8bd27d2edad3c1abb8a963` であり、こちらがB1 P316としてbranch履歴に存在する。指示記載のSHAを推測で訂正せず、実測のtip・parentを根拠に区別して記録する。

## 実測し実読したcutoff

開始時に `git ls-remote` で先端を再測定してからfetchし、tip commit・parent・対象文書blobと本文を照合した。文書参照の確認は、業務原票・画面完了・receipt/QAの独立証拠とは異なる。

| レーン / 開始時cutoff | commit / parent | 実読path — blob | 本文の確認範囲 |
|---|---|---|---|
| Build P296 | `78e70c8f92ae50b14ceb9f6a4636cde5672926e6` / P295 `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357` | `codex/returns/build-out/patrol-296.md` — `668341395fc23fb00e597e9b9afa2ed1c03011b0` | 前回集約の開始・後着cutoff、P210/Clarify等の未解決記録、証拠の境界を実読。 |
| HQ P303 | `2e1bdcff20a69e4b5075ce376ad7403e8ae48e03` / P302 `ea63436eaa4544181f68cbf50314b444112c2489` | `codex/returns/hq.md` — `55df4a7e196ce60a7aeda26272db192f5ea9b694` | P302完了・部門cutoff表と未取得項目を実読。Build P295等、各ref記録は独立した別cutoffとして確認。 |
| 事業1–15 P317 | `8acf75b93a142ca7a15734fd12398d3aea229ed4` / P316 `181eeff8c24a7a584b8bd27d2edad3c1abb8a963` | `codex/returns/businesses-1-15.md` — `1ea67958969d6e7ee5c9aa10bfacc0a177c6fe33` | P315/P316履歴、B51代替P352の後着参照と未取得証跡を実読。P316の指示記載SHAとの差も親で照合。 |
| 事業16–50 P314 | `dd59b9860e4a5245a61369ea704d8de0a22adf6b` / P313 `bd1008233be0130f4d34c5971757c7eb824a5252` | `codex/returns/businesses-16-50.md` — `ff26eb915bc333c33b467c726d2560607f115966` | P313完了とP312後続の収載状況、未取得事項を実読。本文記載の開始時以後のrefは未確認のまま区別。 |
| 事業51–100代替P352 | `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5` / P351 `5f94ba817d279776fd2da56a76a106a8265eb393` | `codex/returns/businesses-51-100-alt.md` — `eb381b65502d423b367d801c7a6bfe1dd1adbdee` | P351 tuple・Build P295/HQ P302/B1 P316/Commercial P314/CORE P324の文書参照と残件。通常laneの証拠ではない。 |
| 商業P315 | `4c7eabae82509c75c8ad85a99e6627a343f8718b` / P314 `5b21f2cd0f61cf94d9d5f7ca509426d19b485beb` | `codex/returns/commercial-execution.md` — `b87da22b792b095ac6fc4b6973f898ebd829b3c0`; `codex/returns/commercial-owner-handoff.md` — `e2a4662b9903efb5013f7796fa5dfb3aa9de8d6f`; `divisions/commercial-execution.md` — `2bd6af46b3c14968398612a411ac4f7ba7a10f7e` | P313/P314等の文書参照、tracker正規情報・公式照合日・原票の未取得を実読。 |
| CORE P325 | `d13eb3512b9f8f9c2f624c42b9367da07c09261f` / P324 `c5f9eaa6e8a19d54342cb60cfcc764be982d52a8` | `codex/returns/core.md` — `fb21cb89b14bb34e59940028976be05b1c5ca972` | Windows受入kitの固定手順・空様式、実原票未到着、CMD1020等の残件を実読。 |
| Clarify固定ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` / parent `ccc8589c4e5fc772719e2d57dea8f46864193343` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | ref/blob不変。項目4訂正commitとprivate全ref一覧は未取得。 |

### 各cutoffの内容と未取得の線引き

- HQ P303本文は、P302からの親子関係とBuild・各部門refのcutoff表を記録し、P210訂正原典、Clarify #4、owner/claim、業務原票・receipt/QA等を未取得として継続している。
- B1 P317はP352への記述を更新し、B51代替文書内ではB1 P315/P314の完全SHAが未確認であると修正。B51通常laneの確認ではない。
- B16 P314はP312の後続cutoff収載を確認する文書であり、既読範囲ではP312完全tupleの収載差と後続ref未確認を明記。B16 P314本文自身が開始cutoff以後の再測定・追加fetchを行っていないと記録しているため、その先を独立に確認したとは扱わない。
- B51 P352は代替laneでの文書参照を更新するのみ。通常lane P300、件数の根拠、業務原票・監査証跡・訂正原典は未取得。
- Commercial P315は既知cutoffとtracker関連未取得項目を更新。正規tracker/custodian/ACL、assignment/claim、公式照合日fieldとlatest audit原票は未取得のまま。
- CORE P325は`core-windows-send-set/README.md`を回収手順・空様式、Windows原票11群未到着と説明し、`windows-kit/manifest-template.csv`をテンプレート、status `not retrieved`と記録。改訂受入チェックリスト、HQ手順、取得経路表、受入記録様式、群1/7/10確認表も様式として照合している。これらは実機原票やprivate channel受領の証拠ではない。受領数を新規に独立計測していない。

## 未解決事項・判定

- P210 cutoff表不一致と既知参照差は未解決。訂正原典・権威時点記録は未取得。
- Clarify項目4の訂正commitとprivate ref全件inventoryは未取得・未解決。
- 各部門の現owner/claim、業務原票、receipt/QA、事業51–100通常laneの現行ref/本文/証跡は未取得。代替laneを通常laneの証拠にしない。
- Windows原票11群とCMD1020のissuer ACK・execution・receiver証跡は未取得。CMD1020 `BLOCKED`維持。
- 既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合・7日安定記録は未取得。
- 商業trackerの正規所在・custodian/ACL・公式照合日field・latest audit原票は未取得。
- 前回指定の別画面完了状態は、Git本文の読了で確認済みと扱っていない。

P210とClarify項目4は未解決のまま。判定変更・PASS格上げなし。STOP・HOLD50維持。対外送信・応募・投稿・納品なし。job・queue・runner・モデル・設定変更なし。未取得を推測で補っていない。

**やりのこしたことは？（巡回297）** P210等の訂正原典と権威時点記録、Clarify項目4の訂正commit/private ref一覧、各部門のowner/claim・業務原票・receipt/QA、B51通常lane、Windows原票11群とCMD1020証跡、既存7 jobの履歴・receipt・監査・独立重複照合・7日安定記録、商業tracker正規情報・公式照合日、指定別画面の完了状態を取得・照合すること。

## 作業中に到着した別cutoff

push前の再測定でHQ P303からP304、B51代替P352からP353へ進んでいたため、両refをfetchし別cutoffとして本文を実読した。

| lane / 後着cutoff | commit / parent | 実読path — blob | 確認結果 |
|---|---|---|---|
| HQ P304 | `001e5b0f9ee87f645fe793a317675814f19bc7ba` / P303 `2e1bdcff20a69e4b5075ce376ad7403e8ae48e03` | `codex/returns/hq.md` — `7f83737e97fbb5eb03643f8818748f2344ec016b` | P303完了本文と各cutoff表、Build P296へのB16 P314収載確認の不足を実読。P210、Clarify項目4、画面・原票等は未解決のまま。 |
| B51代替P353 | `e41404fbf6533b6e7cbff28e2e9017bdc3dcfc71` / P352 `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5` | `codex/returns/businesses-51-100-alt.md` — `5437b7587db2f476f6a26bab484b0582408ff749` | P352のparent・path/blob参照と未取得事項を再記録。B51通常lane、件数根拠、業務原票・監査証跡等は未取得。代替laneは通常laneを証明しない。 |

HQ P304本文は、Build P296ではB16 P313がcutoffで、B16 P314 SHA/blobは未収載であること、商業P314は別レーンの完全tupleとして収載されていることを明記する。B16 P314の完全SHA `dd59b9860e4a5245a61369ea704d8de0a22adf6b` とblob `ff26eb915bc333c33b467c726d2560607f115966` は、Build P296に存在しない。Commercial P315の本文も、Build P296で確認したのは商業P314 tupleで、B16 P314収載とは異なると照合している。このcutoff差は未解消の不一致として保持し、どの文書にも訂正を加えたと推測しない。

後着本文を読了後の再測定で得たref先端はBuild `78e70c8f92ae50b14ceb9f6a4636cde5672926e6`、HQ P304 `001e5b0f9ee87f645fe793a317675814f19bc7ba`、B1 P317 `8acf75b93a142ca7a15734fd12398d3aea229ed4`、B16 P314 `dd59b9860e4a5245a61369ea704d8de0a22adf6b`、B51代替P353 `e41404fbf6533b6e7cbff28e2e9017bdc3dcfc71`、Commercial P315 `4c7eabae82509c75c8ad85a99e6627a343f8718b`、CORE P325 `d13eb3512b9f8f9c2f624c42b9367da07c09261f`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。開始cutoffから前進した後着はHQとB51代替のみ。

**やりのこしたことは？（追記）** Build P296におけるB16 P314収載差の後続Build cutoffでの確認と原典照合。P210・既知参照差の訂正原典、Clarify #4訂正commit/private ref inventory、owner/claim・業務原票・receipt/QA、B51通常lane、Windows/CMD1020、7 job証跡、商業tracker正規情報、指定別画面完了状態の取得・照合。

## さらに後着したCORE P326

再測定でCORE P325からP326へ前進したため、commit `2c311ba78b8a589e6628b8815632af9ffbf882fe`（parent `d13eb3512b9f8f9c2f624c42b9367da07c09261f`）をfetchして本文を実読した。`codex/returns/core.md`のblobは `961751ef1cbe45a0372c220dc19ee392a9e0c9d2`。P326本文はWindows原票11群・private manifest/receiptが未到着、テンプレートは`not retrieved`、独立受領数・群別照合は未実施と再記録。担当者・claim・権威source locatorも未取得。CMD1020 `BLOCKED`維持。P210 cutoffとClarify項目4も未解決で、P214/P283等の訂正根拠、job監査・receipt・重複照合・7日安定、商業tracker、B51通常lane等も未取得。新しい原票・受領証跡や判定変更は確認されていない。

P326後の再測定でBuild `78e70c8f92ae50b14ceb9f6a4636cde5672926e6`、HQ P304 `001e5b0f9ee87f645fe793a317675814f19bc7ba`、B1 P317 `8acf75b93a142ca7a15734fd12398d3aea229ed4`、B16 P314 `dd59b9860e4a5245a61369ea704d8de0a22adf6b`、B51代替P353 `e41404fbf6533b6e7cbff28e2e9017bdc3dcfc71`、Commercial P315 `4c7eabae82509c75c8ad85a99e6627a343f8718b`、CORE P326 `2c311ba78b8a589e6628b8815632af9ffbf882fe`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`を確認した。開始cutoff以後の後着はHQ P304、B51代替P353、CORE P326。

**やりのこしたことは？（追記）** Windows原票11群・private manifest/receipt、CMD1020証跡、P210/参照差の訂正原典、Clarify #4の訂正commit/private ref一覧、owner/claim・業務原票・receipt/QA、B51通常lane、7 job証跡・7日安定記録、商業tracker正規情報、別画面完了状態を取得・照合すること。

# 巡回296 集約（2026-12-04 JST）

## 前回完了本文・先端照合

巡回295完了本文 `codex/returns/build-out/patrol-295.md`（blob `b232beb2e686779a68e65c3b0f53e96a0429526e`）を実読した。報告先端 `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357` は本巡回開始時の `git ls-remote origin refs/heads/codex/build-out` と一致。P295 commit parentはP294 `452c8cbd2a6ca502a317069fb4abe23873b33d46`、author/committerはLPアトリエハマ <lpatorieham@gmail.com>。前回本文に残るP210、Clarify項目4、各部門の業務原票・owner/claim、B51通常lane、Windows/CMD1020、7 job、tracker等の未取得事項を引き継いだ。

## 開始時に実測・実読したcutoff

開始時に `git ls-remote` で各対象refを測定してからfetchした。下記はGit commit・parent・path/blobと本文の照合であり、別タスク画面上の完了状態、業務原票、receipt/QAの独立検証ではない。

| レーン / cutoff | commit / parent | 実読path — blob | 確認範囲 |
|---|---|---|---|
| Build P295 | `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357` / P294 `452c8cbd2a6ca502a317069fb4abe23873b33d46` | `codex/returns/build-out/patrol-295.md` — `b232beb2e686779a68e65c3b0f53e96a0429526e` | 前回完了本文・cutoff表・P351後着記録・未解決事項を実読。 |
| HQ P302 | `ea63436eaa4544181f68cbf50314b444112c2489` / P301 `1e8dae02098d3bad9817cfe5f62c4948edaf11b8` | `codex/returns/hq.md` — `18ea984864d5253ba48ec5cd4f91633402611535` | Build P294、B1 P315、B16 P312、B51代替P351、商業P313、CORE P323等の各cutoffを分けて記録。原票・画面完了証拠とは別扱い。 |
| 事業1–15 P316 | `181eeff8c24a7a584b8bd27d2edad3c1abb8a963` / P315 `f03e2f66d1849e9d45a80f789a6dbc1072c0ccd3` | `codex/returns/businesses-1-15.md` — `8c0e330c7fcaafde421ee74b44c78ae27965cd4f` | P315後続cutoffの参照有無、別cutoffのBuild P295/CORE P324、未解決のowner・原票・QA等を実読。 |
| 事業16–50 P313 | `bd1008233be0130f4d34c5971757c7eb824a5252` / P312 `e94ec026f7511640a3abeae6f7ded97135ee280d` | `codex/returns/businesses-16-50.md` — `76f218e3676f46709475625e6c4bc06fa34aa424` | P312本文・後続cutoffでのP312完全tuple参照状況、各未取得事項を実読。 |
| 事業51–100代替P351相当 | `5f94ba817d279776fd2da56a76a106a8265eb393` / P350 `6d2b5e329f3e9f2cd571dd24ff0aa39672bf5642` | `codex/returns/businesses-51-100-alt.md` — `6e71745f321fc5123c09175639e1dd6e8b0178ce` | P351本文と後続refにおけるP350 tuple確認、通常lane等の未取得を実読。代替laneを通常laneの証拠にしない。 |
| 商業P314 | `5b21f2cd0f61cf94d9d5f7ca509426d19b485beb` / P313 `b0748196b4f8a4deac6a346334756f8afc0ff0c0` | `codex/returns/commercial-execution.md` — `5a4bc20f009e99624f5b8e91ad002cc1b611a083`; `codex/returns/commercial-owner-handoff.md` — `c212c4793549b24f8bd68c71503f48abe8b25ad7`; `divisions/commercial-execution.md` — `c93c18a0c7c045afa97f8e81d41fa340b8e65390` | P313 tupleのBuild P295での文書参照を照合。tracker正本・custodian・公式最新照合日・audit原票は未取得。 |
| CORE P324 | `c5f9eaa6e8a19d54342cb60cfcc764be982d52a8` / P323 `aaccb5c68477303911a96f868de78c804bc71579` | `codex/returns/core.md` — `b94c1ef68a1cd939f8f50843cc0a4258d6d69d92` | P323本文・後続refでのP323完全SHA参照、未取得証跡を実読。 |
| Clarify固定ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 先端・本文blobは前回と同じ。項目4訂正commit/private ref全件一覧は未取得。 |

### 作業中に到着した別cutoff

再測定で事業51–100代替refがP351からP352へ進んでいたため、commit `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5`（parent P351 `5f94ba817d279776fd2da56a76a106a8265eb393`）をfetchし本文を実読した。`codex/returns/businesses-51-100-alt.md` のblobは `eb381b65502d423b367d801c7a6bfe1dd1adbdee`。P352本文ではP351 tupleとBuild P295、HQ P302、B1 P316、商業P314等の文書参照を記録し、CORE P324の着信も記載している。P352本文も通常lane P300の独立ref・本文、件数内訳、業務原票、監査・訂正原典等を未取得としている。新しい一次業務証跡、通常laneの確認、判定変更は確認できない。P352を開始cutoff P351へ遡及させず、別cutoffとして記録した。

P352後に再測定したrefはBuild `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357`、HQ `ea63436eaa4544181f68cbf50314b444112c2489`、B1 `181eeff8c24a7a584b8bd27d2edad3c1abb8a963`、B16 `bd1008233be0130f4d34c5971757c7eb824a5252`、B51代替 `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5`、商業 `5b21f2cd0f61cf94d9d5f7ca509426d19b485beb`、CORE `c5f9eaa6e8a19d54342cb60cfcc764be982d52a8`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。開始時から前進したのはB51代替P352のみ。

## 文書参照と証拠状態

- P315の完全SHA・parent・path/blobは、Build P295本文とCORE P324本文で文書参照を確認した。B1 P316はこれらを後着cutoffとして区別している。これはGit文書の収載確認で、業務受入・画面完了・顧客受領・QAの証拠ではない。
- 商業P314本文によれば商業P313の3文書tupleはBuild P295で参照されている。HQ P302、B1 P316、B16 P313、B51代替P352、CORE P324はそれぞれ別cutoffであり、Buildの文書参照を他laneの収載・業務証拠に拡張しない。
- P312に関するB16 P313の照合は、指定した前cutoff文書中の完全tuple有無と後続cutoffの区別に限る。番号・parent欄だけの一致を完全tuple収載や業務完了に読み替えない。
- P210 cutoff表不一致とClarify項目4は未解決のまま。P210・既知参照差の訂正原典、Clarify項目4訂正commit/private ref全件inventoryは未取得。
- 各部門の現owner/claim、業務原票、receipt/QA、事業51–100通常laneは未取得・未確認。代替laneで補わない。
- Windows原票11群とCMD1020 issuer ACK・execution・receiver証跡は未取得。CMD1020 `BLOCKED`維持。
- 既存7 jobの履歴・配信receipt・設定監査・宛先側独立重複照合・7日安定記録は未取得。商業trackerの正規所在・custodian/ACL・公式照合日field・最新audit原票も未取得。
- 前回指定の別画面完了状態について、今回もGit文書の読了を画面確認へ読み替えていない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。job・queue・runner・モデル・設定変更なし。未取得を推測で補っていない。

**やりのこしたことは？（巡回296）** P210 cutoff・参照差の訂正原典と権威時点記録、Clarify項目4の訂正commitとprivate ref一覧、部門別owner/claim・業務原票・receipt/QA、B51通常lane、Windows原票11群・CMD1020証跡、7 jobの履歴・receipt・監査・独立重複照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日、指定別画面の完了状態を取得・照合すること。

## 作業中に到着した追加cutoff

その後の再測定でB1 refはP316からP317へ、CORE refはP324からP325へ進んだため、両本文を別cutoffとしてfetch・実読した。

| lane / 後着cutoff | commit / parent | 実読path — blob | 内容と証拠の境界 |
|---|---|---|---|
| 事業1–15 P317 | `8acf75b93a142ca7a15734fd12398d3aea229ed4` / P316 `181eeff8c24a7a584b8bd27d2edad3c1abb8a963` | `codex/returns/businesses-1-15.md` — `1ea67958969d6e7ee5c9aa10bfacc0a177c6fe33` | P351/P352の参照行を追記。P315参照状況を修正し、B51代替文書でP315/P314 SHAが未確認と記録。通常laneの証拠ではない。 |
| CORE P325 | `d13eb3512b9f8f9c2f624c42b9367da07c09261f` / P324 `c5f9eaa6e8a19d54342cb60cfcc764be982d52a8` | `codex/returns/core.md` — `fb21cb89b14bb34e59940028976be05b1c5ca972` | 固定受入kitのread-only文書・空様式を再確認。Windows原票11群を含まず、private受領数・受領を独立測定していないと明記。受領証跡ではない。 |
| 事業51–100代替P352 | `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5` / P351 `5f94ba817d279776fd2da56a76a106a8265eb393` | `codex/returns/businesses-51-100-alt.md` — `eb381b65502d423b367d801c7a6bfe1dd1adbdee` | P351 tupleの照合、P295/HQ P302/B1 P316/商業P314/CORE P324の文書参照。通常lane・原票・件数内訳等は未取得。 |

CORE P325の追記では `codex/returns/core-windows-send-set/README.md` blob `a7e8f6291cbf9431d83280cc7b8fd0f5ab3ee06c` を「読取専用回収手順と空様式」とし、11群のWindows原票は未着・送付セットに含まれないと説明する。`windows-kit/manifest-template.csv` blob `0f0ce502a7e765d18c1163048caee04d6ac23146` はテンプレートで、行状態は`not retrieved`。ほかに改訂受入チェックリスト blob `449187aaddcec09a88c8cedcc52e3bafaf05df54`、HQ手順 `e339f0421bf0e8584106a72fd1c3970f5a828617`、取得経路表 `40e2f21bb043f6a9c197d78e1ef4ac399cfe1cef`、受入記録様式 `def77d1cb7497ec347dfd158826934f8cb2f9269`、群1/7/10確認表 `17fdc894719dcafd89f614b9fe8736c00b5e48a4` を本文で照合した。これらの存在は実機原票の受領やprivate channelの着信数を示さない。CMD1020 `BLOCKED`、P210・Clarify項目4未解決、判定据置き。

後着cutoffを含む最終測定値はBuild `551e2bbc25c4910f4aa58ab3cfea9a2f169d5357`、HQ P302 `ea63436eaa4544181f68cbf50314b444112c2489`、B1 P317 `8acf75b93a142ca7a15734fd12398d3aea229ed4`、B16 P313 `bd1008233be0130f4d34c5971757c7eb824a5252`、B51代替P352 `8aed8c1e7e6297f8b31908b7dd06b364eac6b9e5`、商業P314 `5b21f2cd0f61cf94d9d5f7ca509426d19b485beb`、CORE P325 `d13eb3512b9f8f9c2f624c42b9367da07c09261f`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。開始時から後着で前進したのはB1・B51代替・COREで、これらのSHAは最終再測定で確認した。他refは開始時cutoffから前進なし。

**やりのこしたことは？（追記）** P210等の訂正原典、Clarify #4訂正commit/private ref一覧、業務owner/claim・原票・receipt/QA、B51通常lane、Windows原票11群・CMD1020証跡、7 jobの運用証跡と7日安定記録、tracker正本・公式照合日、別画面完了状態の確認。

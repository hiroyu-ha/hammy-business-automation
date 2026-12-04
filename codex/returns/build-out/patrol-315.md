# 巡回315集約

実施日: 2026-12-04（JST）
対象: `codex/build-out`

## 巡回314完了と開始先端の照合

巡回314の完了本文 `codex/returns/build-out/patrol-314.md` と報告SHA `db6aeb6fba62b069235626a562464f9ad5c8d112` を実読・照合した。開始時 `git ls-remote` の `codex/build-out` 先端も `db6aeb6fba62b069235626a562464f9ad5c8` で一致した。巡回314本文の巡回313照合記録と、P372誤記SHA・事業51–100代替P374の別cutoff記録も確認した。

作業時identityは `LPアトリエハマ <lpatorieham@gmail.com>`。最初のcommit前に `git log` で署名を確認した。

## 開始時の最新cutoff実測・実読

各ブランチの開始時 `git ls-remote` 実測値からfetchし、最新本文・parent・path/blobを確認した。公開Git内の文書照合は業務原票や受領・QAの独立検証とは区別する。

| レーン / cutoff | commit / parent | 実読path — blob | 所見 |
|---|---|---|---|
| Build P314 | `db6aeb6fba62b069235626a562464f9ad5c8d112` / P313 `c7507f7118348f5d4cbf0487f00b040b698eae1e` | `codex/returns/build-out/patrol-314.md` — `3c617dfebc7ba94e067c9701e6ab3929d13f8b18` | 前回完了本文と報告SHAを実読。 |
| HQ P320 | `1d2566d86fa12d6483bb386924952f64b0b549e5` / P319 `72716e42155415a8fc67882eac8bdda8155a24e4` | `codex/returns/hq.md` — `85c87dfab7e819f435ccb10ab46e710783391fb9` | 最新公開検証文書を確認。追加後のHQ cutoffは本測定ではなし。 |
| 事業1–15 P334 | `e32cff4ceac6e66d5bb1cf509fc4958b688cbe26` / P333 `c9ec51a6f95cddc5400359fcf2a8840b694121e7` | `codex/returns/businesses-1-15.md` — `dfdad30dbbda7540ef8a5962efed6950712d1a9b` | 現先端と本文確認。 |
| 事業16–50 P333 | `52b724fe3dde11dcadf3380c8a8146d4051ece81` / P332 `6e21ceb312977297b9c79b01f1ef4f074ea5101e` | `codex/returns/businesses-16-50.md` — `45dda78ee05c3b8aeb34c984073e248910830b98` | P333追加本文を実読。Build P313・HQ P320・商業P329によるP332 tupleの公開記録を横断表に掲載し、前進refを区別。 |
| 事業51–100代替 P376相当 | `900ec42771e8bc7d1850ccaf61612af90f997c47` / P375 `b3f0a8929d70fb88e841aeb1f21301184c06b3c3` | `codex/returns/businesses-51-100-alt.md` — `c8dbaf036cffb95254fe07913c92f77258a0f0f3`; 通常名文書 — `88e54edfef2845a68937cdfed037e07e70a2d5c9` | P376最小要旨を実読。P375のparent/blobとP374をBuild P314・B16 P333が記録したとの参照照合。通常名pathは未更新。 |
| 商業P329 | `293298f25facceadf45c2d205a0622ba6129d166` / P328 `6f3e04aaf88c2a4bd4c8e73d3641c1d086636909` | execution `199dcf65b4122aa9c89f0cd7d1c7223f1ea39522`; owner-handoff `5932fac781a20b1573c3574de5b9a72af2c4a939`; division `415e862decf110cd1bc96652e5c96a3109c0fbf8` | 3文書を確認。正規tracker・custodian・公式照合日は未取得。 |
| CORE P346 | `da32355d0aa9435e7883db5a4ce871f4d78a8bc9` / P345 `84a5da2686cca1af9acc6b7cbad985f7eb36519a` | `codex/returns/core.md` — `486aa70df50f5cd9ec76152071c1c77e15e068c4` | P346追加本文を実読。受入様式・役割記録はあるが、Windows実原票・private receipt・独立受領数なし。CMD1020 `BLOCKED`。 |
| Clarify固定ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` / PARENT `ccc8589c4e5fc772719e2d57dea8f46864193343` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 項目4訂正commit/private ref inventory未確認。 |
| feat基準ref | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | — | build-outとは別ref。 |

### 参照照合とその限界

B16 P333本文はP332の完全tupleについて、Build P313・HQ P320・Commercial P329に記載があるとし、B1 P334はP332より前のcutoff、B51代替P374とCORE P345ではP332のtupleを確認できないと区別する。これは各公開文書における収載の確認であり、業務原票・受領・QAを検証したものではない。

B51 P376本文はP375の先端報告と親P374を確認し、P374をBuild P314およびB16 P333が参照したと記録する。通常laneの独立ref・P300本文は未確認、新規通常lane返却も未着としている。通常文書blobは過去cutoffから変化していない。

CORE P346本文はWindows原票11群の必要資料・取得役割・受入手順を再掲する。公開様式や責任役割の列挙は原票の実在・取得・private受領を証明せず、独立受領数は未確認。実名owner、現在のclaim、実機path、receipt/QAも取得していない。

## P372 SHA不一致 — 訂正commit確認

巡回314/事業51–100代替P374本文に記載された誤記SHA `05347830e3b5b2efed1e4d7b4aeae5f6d1c5a2e7` はGit objectとして取得できず、`git cat-file` でもcommit objectではない。実測上のP372は `053478307f3ca679773c79a7e041f29ccee27028` で、P373のparentと一致する。今回開始時に取得できた全対象refの履歴・本文を検索したが、誤記を訂正するcommitは確認できなかった。よって不一致は未解消として扱う。確認できたP372のparent関係だけを記録し、誤記SHAを訂正済みとはしない。

## 未着・未取得・未解決

- P210 cutoff表不一致およびClarify項目4は未解決。訂正原典、訂正commit、private ref全件inventory未取得。
- B51通常laneの独立ref・本文・業務証跡未確認。代替P376を通常laneの返却とは扱わない。
- 各部門の現owner/claim、業務原票、receipt/QAは未取得。商業trackerの正規所在・custodian・公式最新照合日も未確認。
- Windows原票11群の実ファイル・manifest・issuer ACK・receiver証跡未取得。CMD1020は`BLOCKED`維持。
- 既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合・7日連続安定記録は未取得。安定日数は加算しない。
- P372 SHAの訂正commitは未確認、SHA不一致は未解消。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。job/queue/runner/model/settings変更なし。未取得・未着は推測で補っていない。

**やりのこしたことは？（巡回315）** P372 SHA不一致の訂正commit/訂正原典、P210 cutoffと既知参照差の権威原典、Clarify項目4訂正commit/private ref inventory、各部門owner/claim・業務原票・receipt/QA、B51通常lane、Windows原票11群とCMD1020証跡、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日が残る。

## 作業中の後着cutoff — HQ P321・事業1–15 P335

再測定でHQおよび事業1–15が開始時cutoffから前進していたため、各追加本文をfetchし、開始表と別のcutoffとして実読した。

| 後着lane / cutoff | commit / parent | 実読path — blob | 内容・範囲 |
|---|---|---|---|
| HQ P321 | `e138d2eebe39c9a948fb961e21d259a50e8eff29` / P320 `1d2566d86fa12d6483bb386924952f64b0b549e5` | `codex/returns/hq.md` — `774b362eb5786a5ee0876c04f149f21a3e7a34ae` | P321追加本文を実読。P320完了SHAと開始時refの一致、Build P313・B1 P334・B16 P332・B51代替P373・商業P329・CORE P345のcutoff、後着B51代替P374およびBuild P314/B16 P333/B51代替P375/CORE P346の記録を収載。Git文書の参照・受入様式の記載で、原票や業務受領の独立検証ではない。 |
| 事業1–15 P335 | `e6471a95da33b5ca69ac892c33d4d4ae6de7a7db` / P334 `e32cff4ceac6e66d5bb1cf509fc4958b688cbe26` | `codex/returns/businesses-1-15.md` — `3933899e3e1a2d8a0e6a510deca047ea3d0071c4` | P335本文はP334後続cutoffの公開文書参照と未取得原票locator/責任役割の一覧を記録。B04/B06/item08の候補Drive識別子・資料を示すが、業務上の現owner/custodian・取引・受領・QAを確定しない。 |

P335はB04について1–15のDrive folder `1eeNU2cijLwcTHSSQ8U7BF3WQjJQL3Va6`、publication/onboarding文書、handoff delta、候補ZIP等を参照するが、候補ZIPは`PROPOSED_ONLY`/local fixtureと明記。B06のproduct master・B06.md等も候補所在として挙げる一方、実取引receiptではない。item08 B01–B15行別の一次record ID/正規locatorは未特定。P335自身はfolder直下469件等の限定的検索範囲を示し、網羅検索としない。表示名`ha ma`はDrive owner表示にすぎず、現業務owner/custodianとは断定できない。P210/Clarify #4・#5/#6・Windows/CMD1020・job証跡等も未取得・未解決のまま。

この再測定時に他refへさらなる前進があれば、それも別cutoffとして追記する。開始時HQ P320・B1 P334を後から遡及更新せず、後着分として区別する。

## 作業中の後着cutoff — CORE P347

再測定でCOREが開始時P346からP347へ前進していたため、P347を別cutoffとしてfetch・実読した。CORE P347 `2af789d3c562afe24e97df3579d91045133927ab` / parent P346 `da32355d0aa9435e7883db5a4ce871f4d78a8bc9` / `codex/returns/core.md` blob `6392960cb7f4bec10456547f7b56aa97ff5f91f9`。P347本文はHQ P320（CORE P344まで）、Build P314（CORE P345まで）、開始時CORE P346を別cutoffとして扱い、P346は両文書より後であり、P314でP346まで独立検証したとはしない。Windows原票11群の公開manifest templateはrecord IDごとに`not retrieved`、受入CSVは空様式と記録されているが、private側の実受領数・群別状態は未確認・測定不能。CMD1020は`BLOCKED`維持。P210 cutoff、Clarify #4、owner/claim・receipt等も未解決。P347はP346の後着文書cutoffとして記録し、実機や業務原票の独立証跡とは扱わない。

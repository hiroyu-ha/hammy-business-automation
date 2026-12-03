# 巡回251 集約記録

作成日: 2026-12-04 JST

対象ブランチ: `codex/build-out`
本記録はGit上の文書・ref・path/blobを照合したもの。業務原票、Drive、実機、job管理画面を確認したとは扱わない。

## 前任完了とcutoff

前任P250 commit `94f2ba483d0a65d616f8075d8c06fcd402e4d33e`（2026-12-04 02:10:22 JST、parent `4a17fed94874abe975ad694c5b8771c70194ec90`、subject `Aggregate patrol 250 HQ and department returns`）を実読した。開始時`ls-remote`のbuild-out先端も同SHAで一致。P250で更新されたFINAL-v2、registry、checklist proposal、jobs dossier、stability ledgerの5ファイルを確認した。

本巡回開始時に `git ls-remote --heads origin` を実行し、そのSHAからfetch。開始時先端は次のとおり。

| ref | commit |
|---|---|
| `codex/build-out` | `94f2ba483d0a65d616f8075d8c06fcd402e4d33e` |
| `codex/hq-return` | `e089580ecee8b37279c644ba7192eef6ecc0c85b` |
| `codex/businesses-1-15-return` | `95f3f147de339c8496f28c7c00c2455dd56ea526` |
| `codex/businesses-16-50-return` | `ed7e0b313a4c681ebc937fda36e797539dd27511` |
| `codex/businesses-51-100-return` | `ba889507a9bf6ed7fe44d17a2ddaf93280ddc5d6` |
| `codex/commercial-return` | `cc7a19371f8d61861c89ceaedd6185dbc2021947` |
| `codex/core-return` | `e921cc2c59dd1bd546e54c99bcfd877528043c8a` |
| `codex/clarify-unknowns` | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` |
| `feat/initial-handover-index` | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` |

## 実読した返却

| 対象 | commit・parent | path — blob SHA | 読了した範囲と確認できたこと |
|---|---|---|---|
| HQ P258 | `e089580ecee8b37279c644ba7192eef6ecc0c85b` / parent `d5db5eafa6023d42049576f1fd520322eab09b0a` | `codex/returns/hq.md` — `beeacee4e83c549d01236af76f023331a163ce19` | P258検証節を実読。P257返却との照合、Build P249の後着別cutoff、path/blob参照を確認。検証はGit文書範囲で、業務原票の確認ではない。 |
| 事業1–15 P266 | `95f3f147de339c8496f28c7c00c2455dd56ea526` / parent `620d196b054124d791ee3b3d7cad3d0d611b0ce0` | `codex/returns/businesses-1-15.md` — `b8e8714c7a3544753630266c29eac31c8a9257bd` | P266差分を実読。B04/B06、item08、current owner/claim、receipt/QAを裏付ける原票は未取得。 |
| 事業16–50 P262 | `ed7e0b313a4c681ebc937fda36e797539dd27511` / parent `2288cfd2bae9197f01bc4937028282ad61142db5` | `codex/returns/businesses-16-50.md` — `650f6c11c46701841dfa57eec9830af37a6403a0` | P262差分を実読。B20本番append監査、B35/B44受付I/O・receipt、B41/B45決定・通知・移管の原票、35事業のcurrent row/owner/claimは未取得。 |
| 事業51–100代替P276 | `ba889507a9bf6ed7fe44d17a2ddaf93280ddc5d6` / parent `9cad535c6025a31d0e387827f53885be3bc18919` | `codex/returns/businesses-51-100-patrol276.md` — `f4284319fa02d1a896c17db46a8d7c627342b2c3` | 最小要旨全文を実読。B63/B86/B96/B97/B73、item08全50行の一次原票・owner/claim・QA/受入は未取得。元レーンの独立ref/本文ではない。 |
| 商業P266 | `cc7a19371f8d61861c89ceaedd6185dbc2021947` / parent `741b9cf43e1c9f44ba2feff1d7bc0e24e6dac502` | `codex/returns/commercial-execution.md` — `5f9a092109039c9a061233c1990a4dc65419298d`; `codex/returns/commercial-owner-handoff.md` — `d1b3ad6ee7188d09759b813383cca9e0f9ad0b45`; `divisions/commercial-execution.md` — `29e743d22bb83e90561370b4a38b6244862f7dc1` | 3文書のP266差分を実読。正規tracker/custodian/ACL、期間付きassignment/accepted claim、公式date field・最新auditは未取得。 |
| CORE P270 | `e921cc2c59dd1bd546e54c99bcfd877528043c8a` / parent `f9403871f20db96c4ce3f4db3a5dc47b31964011` | `codex/returns/core.md` — `350c7edb80c17264454969b4db64d9a6ac4e4063` | P270差分を実読。Windows原票11群・CMD1020 issuer ACK未取得、CMD1020 `BLOCKED`。job実測なし。 |
| clarify公開ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | ref不変。項目4のtip確認済み記述と末尾のprivate全ref/tip未取得行の矛盾は未解消。訂正commit/private inventory未取得。 |
| feat判定参照 | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | `acceptance/checklist-20.md` — `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e` | 本体判定参照のみ。本体は編集しない。 |

## 後着cutoff: 事業51–100代替P277

開始後の再測定でB51代替refがP276 `ba889507a9bf6ed7fe44d17a2ddaf93280ddc5d6`から `187c7bab44d0eba652d10244353c4211174bd85f` に前進していた。後着commit `187c7bab44d0eba652d10244353c4211174bd85f`（parent P276、subject `Add minimal patrol 277 return`）をfetchし、追加path `codex/returns/businesses-51-100-patrol277.md` — blob `8d2e3f2231bcfd3d5227763ad311ae9a7a350f3f`を実読した。

P277本文は、HQ P258がP276の文書/blobを照合しBuild P250がP276を収載したという記録、HQ259/Build251と元レーンは開始時未着、P210不一致は未解消、個別原票は未取得と述べる。P276のblob値は上表のGit tree値と一致。本巡回で直接確認したのはP277本文・Git treeとその参照値までであり、業務原票・現claim・QA/受入を得たことにはならない。B51代替の最新読了cutoffにはP276と後着P277を記録する。元レーンは未取得。

P277実読直後の再測定では前記の読了値から変化なし。その後のコミット前再測定ではHQおよび4部門refが再前進したため、以下のSHA-only cutoffとして区別する。

## 主な未取得・扱い

- **P210:** cutoff表は訂正要・未解消。本文側（B1/B16 P214、B51代替・商業・CORE P216）と同文書内の実読表（B1/B16/B51 P212、商業/CORE P214）が不一致。訂正commit、scope/ref/測定時刻/timezone付き権威原典なし。時点差で解消したとも認定しない。
- **clarify項目4:** tip確認済みという本文とprivate全ref/tip未取得という末尾行が同居。公開ref `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`に訂正commitなし。private inventoryも未取得で、矛盾未解消。
- **owner/claim・業務原票:** B04/B06/B20/B35/B44/B41/B45/B63/B73/B86/B96/B97および各事業のcurrent rowを確定する正規owner register/原票/receipt/QAは未取得。
- **事業51–100:** 元レーン正規ref・返却本文、B73の現行仕様/API/schema/adapter/deployment hash/I/O/QA、item08全50行のlocator/版/確認日/custodianは未取得。代替返却だけから推定しない。
- **CORE:** Windows実機原票11群、CMD1020原本・issuer ACK未取得。`BLOCKED`維持。
- **jobs/stability:** 既存7 jobのID別status/schedule、全run、delivery receipt、settings audit、宛先event、同一keyによる独立重複照合を今回は観測していない。7日安定記録は未取得・未認定。
- **商業:** trackerの正規所在/system-of-record、custodian/ACL、期間付きassignment/accepted claim、公式date fieldと最新完了audit event・最新照合日は未取得。

## セレブリックス関連と境界

実読した今回の新規差分（HQ P258、B1 P266、B16 P262、B51代替P276/P277、商業P266、CORE P270）を名称検索と差分本文で確認した範囲では、セレブリックス関連（SBN・ダスキン・NTT西日本・J-オイルミルズ・MJH・PXT・セレブリックス）の新規作業記載は見つからなかった。

STOP・HOLD50維持。判定変更0、PASS格上げ0。本体checklist・job・モデル・設定変更なし。対外送信・応募・投稿・納品なし。非公開原票・個人情報・認証情報・案件値を公開repoへ転載していない。

### やりのこしたことは？

- P210訂正commitまたはscope/ref/timezone/測定時刻付き権威原典の取得。
- 現owner/claimと部門別業務原票・receipt・QAのread-only取得。
- B51–100元レーン、B73仕様一式、item08全50行の原典取得。
- Windows原票11群とCMD1020原本/issuer ACKの取得。
- 既存7 jobのID別status/schedule/run/receipt/settings audit/宛先eventの取得と独立重複照合、7日安定記録の蓄積。
- 商業tracker正規所在・custodian/ACL・最新照合auditの取得。
- clarify項目4の訂正commitとprivate全ref/tip inventory取得。


## 実読後・コミット前のref前進（SHA-only、今回未読）

実読cutoff後の再`git ls-remote --heads origin`で、次のref前進を確認した。これはcommit SHAのみの観測であり、追加fetch・本文/path/blob確認をしていない。巡回番号、内容、完了状態は推定せず、今回の集約・検証に含めない。

| ref | 実読cutoff | 後測定先端（未読） |
|---|---|---|
| HQ | P258 `e089580ecee8b37279c644ba7192eef6ecc0c85b` | `41fd3de65977160ba73f94bd5a7321c7032d2052` |
| 事業1–15 | P266 `95f3f147de339c8496f28c7c00c2455dd56ea526` | `88b89c608fe9c25aa29f03017b2e770e3b2ff245` |
| 事業16–50 | P262 `ed7e0b313a4c681ebc937fda36e797539dd27511` | `d2792f374ef74ebf29a870255e5d6b4916222fb7` |
| 商業 | P266 `cc7a19371f8d61861c89ceaedd6185dbc2021947` | `12471a5bffb996eab432ed9451d5de1a090657c9` |
| CORE | P270 `e921cc2c59dd1bd546e54c99bcfd877528043c8a` | `c3385500e0e5985a0ef7d6fc0dd05cd576cc8b44` |

B51代替は今回実読済みP277 `187c7bab44d0eba652d10244353c4211174bd85f`のまま。build-outはP250 `94f2ba483d0a65d616f8075d8c06fcd402e4d33e`、clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`も後測定で不変。後測定で進んだ5 refの本文確認・追補集約は次cutoffで行う。

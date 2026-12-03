# 巡回257 集約記録

作成日: 2026-12-04 JST  
返却先: `codex/build-out`  直接測定の記録: 本巡回の `git ls-remote origin` と明示refspec fetch  
前任Build: `codex/build-out@bf715bcd9f8a24c1066e3e22f02c0e28359efe5d`（P256）。このSHAは開始時の実測tipと一致し、親はP255 `c3408fb9eb51ccf293b23c693165b00ec19c7c81`。

この文書は公開Git上のcommit・path・blob・文書内容の照合である。ネイティブタスクの画面状態、業務原票、受領receipt、Windows実機の稼働を証明するものではない。各部門返却をHQ検証済みとは扱わない。

## 開始時の実測と実読した文書

開始時に測定したorigin先端は下表のとおり。実測SHAからfetchし、対象pathのblobと本文（返却差分を含む）を読んだ。

| ref | 開始時先端 / parent | 実読path — blob SHA | 実読内容と限界 |
|---|---|---|---|
| Build P256 | `bf715bcd9f8a24c1066e3e22f02c0e28359efe5d` / P255 `c3408fb9eb51ccf293b23c693165b00ec19c7c81` | `codex/returns/build-out/patrol-256.md` — `e7b2fda6eb90dd26f5e28878ab4c682379eb1eb0` | 前任完了本文・SHA一致。P256のsource cutoffはHQ P264、B1 P273、B16 P269、B51代替P286、商業P273、CORE P278。 |
| 経営HQ P265 | `46465fba4fb8fe4217b759a35a9c583d15b3662a` / P264 `f47d9eb94fc7dc43627942a155fd67f739666ebc` | `codex/returns/hq.md` — `e1b87463eb2df533c92bd3edafcd3f09e02f0ef5` | P265の検証cutoffはBuild P255およびP255表の部門文書。HQ本文はBuild P256を後着別cutoffとして実読したと記録。業務原票の独立検証ではない。 |
| 事業1–15 P274 | `9b9b94186ed07485477222ec05f66d15446da39f` / P273 `d034434a64b0d4e4549c7ba5fa4854fba388ac2d` | `codex/returns/businesses-1-15.md` — `38568f8e4bd72e4ee30d12209f1c0b57a7ef1e13` | P274追記を実読。正規受付・item08・owner/claim等の業務原票は未取得のまま。 |
| 事業16–50 P269 | `a6b9bdc02190af7f5668a230c9e38403129f94e0` / P268 `bd262b3a7ff4b8cc2c0a36a6b714562e8e2e52d9` | `codex/returns/businesses-16-50.md` — `9a2ef884a8cd6fc33a53c136e7f04bf6b8932c10` | P269追記を実読。35事業の正規row/key・現owner/claim・receiptと特別案件の原票は未取得。 |
| 事業51–100 代替P287 | `a35168a4fe6a509aec048c482e51200fd76a2689` / P286 `f030aa189ef6c7eb6017851cb0b290b3edb2f922` | `codex/returns/businesses-51-100-patrol287.md` — `150d69f265220d0f55cbf1f8100169b0bd1b896f` | 最小要旨を実読。代替レーン文書であり、元レーン・全事業原票の代替ではない。 |
| 商業実行 P273 | `628fbc130f2015241f2f90974f3a1e691142b9af` / P272 `43b6f7cf0065ade662ad2bb55f47fef367a91ae1` | `codex/returns/commercial-execution.md` — `4ac98cc2f09cc64bc5b587dcffeac6e566ab456b`; `codex/returns/commercial-owner-handoff.md` — `c66feac10f8f83794c11a3d35c7384c26ed292bd`; `divisions/commercial-execution.md` — `dc0a829a3383c8aebda9adde9b101a9f21dbdfb9` | 3文書を実読。正規tracker所在・現owner/claim・公式最新照合日と監査eventは未取得。 |
| CORE P279 | `8e183fdbcf25b60e2a4aa4aae85cfdf28bc75208` / P278 `addcf4ca4d7b2bfff23d28915b36e3da8b6dec77` | `codex/returns/core.md` — `44a85e2e433d43574f5ded7377806f674a343866` | P279追記を実読。Windows原票11群/CMD1020 issuer ACK等は未取得、CMD1020は`BLOCKED`のまま。 |
| checklist本体 | `feat/initial-handover-index@7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | `acceptance/checklist-20.md` — `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e` | 20項目の現行判定を参照。feat側ファイルは編集しない。 |

HQ P265と事業1–15 P274は、本部の04:01観測では実行中と伝達されていたが、本作業開始時のGit実測ではそれぞれ上記commitが先端で、返却pathも存在した。これはGit上で文書が到着している事実である。ネイティブ画面の完了時刻・状態を独立確認したことにはしない。事業51–100については依頼記載のP286より一つ先のP287が開始時先端だったため、実測されたP287を読んだ。元レーンは別物として未取得を維持する。

## 確認できたこととcutoff

- P256完了SHAは開始時Build tipと一致し、`patrol-256.md`の本文/path/blobを再照合した。
- P256 source tableはHQ P264、B1 P273、B16 P269、B51代替P286、商業P273、CORE P278を列挙している。今回の開始時に読んだB1 P274、HQ P265、B51代替P287、CORE P279はそのcutoffより後であり、P256へ遡及して混ぜない。
- HQ P265の検証対象はBuild P255等の文書cutoffである。HQ P265本文はBuild P256を後着して別途読んだと記録するが、それはP256への文書上の参照確認で、業務原票の検証・部門の現claim確認・実画面完了の独立証拠ではない。
- B1 P274はB04/B06の受付I/O、item08原票、現owner/claim、receipt/QA等を閉じていない。B16 P269は35事業のcurrent row/key・owner/claim・receiptおよびB20/B35/B44/B41/B45等の権威原票を閉じていない。
- B51代替P287はB63/B86/B96/B97/B73等の具体的な原票照合手順・未取得を記す最小要旨だが、通常名元レーン、個票、現owner/claim、QA/受入の証拠ではない。
- 商業P273は候補範囲の調査記録であり、追跡表の正規所在・custodian・現claim・最新照合日を確定していない。案件内容は記録していない。
- CORE P279でもWindows原票11群・CMD1020 issuer ACK/receiptは未取得、CMD1020 `BLOCKED`。原票があるようには扱わない。

## 読了後の先端再測定

部門文書を読んだ後、`git ls-remote origin`で再測定した。Buildは開始時P256、HQ P265、B1 P274、B16 P269、商業P273、CORE P279、featはそれぞれ開始時SHAのまま。事業51–100代替refは読了したP287 `a35168a4fe6a509aec048c482e51200fd76a2689`から`ae2bbd9b83d2ba1e8f69dd5f51d2703f34dc391f`へ前進していた。後者はSHAのみを記録し、本文/path/blobを読んでいないため本集約に含めない。巡回番号や完了状態は推定しない。通常名の元レーンref/本文は引き続き未取得。

## checklist 20項目との照合

現行本体はfeat@`7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、blob `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e`。build-out提案の判定をこの本体へ同期して据置き、今回20項目の判定変更0、PASS格上げ0。本体・提案の既存判定を独自に変更していない。返却文書だけで原票要件を閉じない。項目別の参照は`checklist-proposal.md`、今回のcutoffは本記録の表を参照。

## 未取得と閉じる情報源

| 未取得事項 | 理由・現状 | 閉じるために必要な情報源 |
|---|---|---|
| 現owner/claimと事業別業務原票（B04/B06、B20、B35/44、B41/45、B73、B63/86/96/97、item08等） | 返却は公開Git文書で、現在の権威台帳・受付・実行・受入原票を含まない | 各事業のcanonical owner/claim register（有効期間・受諾/失効履歴）、正規取引・受付I/O・receipt・QA/決定/handoff履歴をcustodianからread-onlyで取得 |
| 事業51–100通常名元レーン | 今回読めたのは代替P287だけ | `codex/businesses-51-100-return`の権威refと返却本文。元レーン管理者が提供するref/commit/path/blob |
| Windows原票11群・CMD1020 ACK | CORE P279も未取得と記録し、CMD1020 `BLOCKED` | 権限あるWindows運用者から承認済みread-only経路で11群の原本・取得時刻/runまたはcycle・SHA-256 manifestを取得。CMD1020 issuerの原本または適合attestation・ACK/receiptと受領側照合 |
| 既存7 jobのreceipt・設定監査・独立重複照合 | この巡回はjob管理画面/APIを測定していない。配信・重複を判定しない | 既存7 IDごとの管理detail（status/schedule）、run履歴、delivery receipt/宛先accepted-rejected event、settings audit（actor/time/before-after）、同一business/idempotency keyの宛先event audit |
| 商業tracker正規所在・現owner/claim・最新照合日 | 商業P273は検索範囲の記録に留まり、正規trackerと公式date/auditを特定していない | 商業マスター管理者・tracker custodianからregistry/schema・ACL・担当claim・公式照合日field・最新completed audit eventをread-only取得。案件行は公開リポジトリへ複製しない |
| P210 cutoff表の訂正原典 | 読了文書に訂正commit/差替原典なし。時点差とも確定できない | 表作成者/HQ記録管理者の訂正commit、またはscope/ref/timezone/測定時刻をそろえた権威ある時点差説明 |
| clarify項目4の訂正とprivate全ref inventory | 公開記録の矛盾は訂正commit未確認。private ref全体も到達できていない | 返却作成者の訂正commitおよびアクセス承認済みprivate ref inventory |
| 7日連続の安定実記録 | 7日分のID別発火、結果、receipt、重複照合、復旧記録はそろっていない | 既存job管理者・宛先監査custodianが日ごとのID/run/receipt/重複確認/復旧eventを実記録。日を遡って補わず、連続7日揃うまで安定認定しない |

## 運用境界・状態

- STOPおよび研究部門HOLD50を維持。判定変更0、PASS格上げ0。CMD1020 `BLOCKED`。
- 既存jobのID/設定/周期/有効状態変更、新規作成、再有効化、改名、実行、再送なし。本巡回は当日発火/run結果をIDで再測定していない。
- 安定台帳へ安定日を加算しない。7日安定は未認定。
- 対外送信・応募・投稿・納品なし。案件行、顧客/個人情報、認証情報、private原本・locatorの転載なし。
- P210 cutoff表の不一致は訂正要・未解消。訂正原典なしであり、時点差と断定しない。
- clarify項目4は訂正commit未取得で未解消。後測定のSHA-only refは訂正の証拠ではない。

## やりのこしたことは？

上表の全項目が残る。とくに正規owner/claimと業務原票、B51–100元レーン、Windows原票11群・CMD1020 ACK、7 jobのreceipt/audit/重複照合、商業trackerの正規所在と最新照合日、P210訂正原典、clarify訂正/private ref inventory、7日連続安定を、それぞれ必要な権威custodianから取得・照合する。未取得を閉じた扱いにしない。

### 判定の現行一覧（feat本体の20項目）

| 判定 | 項目番号 | 今回の処置 |
|---|---|---|
| PASS | 01, 02, 03, 19 | 現行本体を参照して据置き。今回再判定していない。 |
| Difference found | 05 | 据置き。行単位の原典照合は未取得。 |
| In progress | 04, 09, 10, 11, 12, 16, 17, 18, 20 | 据置き。部門Git文書のcutoff照合だけでは残条件を閉じない。 |
| Not retrieved | 06, 07, 08, 13, 14, 15 | 据置き。権威原票を取得していない。 |

合計20項目。判定の変更なし、PASSへの格上げなし。上記は`acceptance/checklist-20.md`の実測blobを転記した同期表で、独自判断ではない。

## push後のref再測定（後着・未読）

P257集約commit `bc2330958d7968f12fd620502761adf4e853fb1c`をpushした後の`git ls-remote`ではBuild先端が同SHAで確認できた。一方、事業16–50は読了P269 `a6b9bdc02190af7f5668a230c9e38403129f94e0`から`f8241cd5d38d58004dd6f3e8af7b25c3668833f7`、商業は読了P273 `628fbc130f2015241f2f90974f3a1e691142b9af`から`7640db351ca63d1945de846dbba47ad8a0379944`、COREは読了P279 `8e183fdbcf25b60e2a4aa4aae85cfdf28bc75208`から`43ae6547d8ab4db2700abf97fa65f567e5bc2cfe`へ前進していた。これらはSHA-onlyの観測で、本文/path/blob未読・未検証・本巡回cutoff外。巡回番号・完了時刻を推定しない。HQ P265 `46465fba4fb8fe4217b759a35a9c583d15b3662a`、事業1–15 P274 `9b9b94186ed07485477222ec05f66d15446da39f`、B51代替 `ae2bbd9b83d2ba1e8f69dd5f51d2703f34dc391f`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`はこの測定で不変。各後着refは次cutoffの実読対象とする。

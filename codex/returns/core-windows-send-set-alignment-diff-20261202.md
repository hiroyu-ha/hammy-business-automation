# CORE Windows送付セットとHQ受入検証手順 — 整合点検差分

点検日: 2026-12-02 UTC
点検対象: Windows送付セット、改訂版受入チェックリスト、read-only kit、両返却様式、およびHQ受入検証手順。今回は差分の記録だけを行い、対象文書・様式・kitは修正していない。

## 固定した出典

- `feat/initial-handover-index@7c5bc3676093a65d7c60865734f8ca683a3f5dc5`; `operations/windows-operator-pack.md` blob `9123175be6729ba9072c14ee97a1dd14d8a4828c`。
- 点検時の最新 `codex/build-out@8d9cecf774fe2ab0119d9cc5b0a6c03670d32cab`。
- `codex/core-return`点検開始先端 `908f3724dc048cbf00b8a9deb94b6e6edcd8be9d`。
- 要求packの同梱コピーはfeature blobと一致。read-only kit 8 scripts + README + manifestの10 fileは最新build-outの各blobと10/10一致。ただし送付セットのREADME/表紙に記録されたbuild-out pinは旧 `383567ee66d29f8ee1a189bcebc5e419c5ac89d8` のまま。10 fileの内容は今回の最新先端でも同じ。

## 群別対応表

「対応」は原票群の内容が両側にあること、「差分」は受領可能な原票/検査欄/検証基準の粒度・形式が一致していないことを示す。全11群は番号上対応しており、群全体が片側だけに存在する項目はない。

| 群 | 送付セット側（pack / kit / return template） | HQ手順側 | 点検結果 |
|---:|---|---|---|
| 1 S01 current deployment/version | Packはversionとdeployed file setの完全SHA-256を要求。kit `01-s01-deployment.ps1` はdeployment rootを走査してhash/size/versionを `s01-manifest.json` とsummaryへ書くが、deployed file bytes自体はoutputへcopyしない。operator返却CSVは群1の代表1行。 | 群1はmanifestとmanifest対象の配備bytes一式を期待し、HQが各bytesを再hashして全件照合する。手順は1 file 1行。 | **部分対応・受領深度差:** pack/kitはhash manifest返却で足りるよう読めるが、HQ手順は各file bytesも必要とする。collector manifestを添付台帳として認めるか、代表CSV行を1 fileごとに増やすか未定義。 |
| 2 `stage0_runs.jsonl` 2 natural cycles | Packは原本とforcedでない2周期を要求。kit `02-natural-cycles.ps1` は原JSONLをcopyし、cycle start/endを引数で受け取る。manifestのcycle名は `natural-cycle-1/2` で、実際のstage0 run IDを記録する欄はない。 | 群2は原JSONL、実run/cycle ID、自然起動の原証跡、timezone付き境界を要求。 | **対応するがrun linkageの証跡差:** cycle名と呼出し引数だけでは実ID/自然起動の立証にならず、手順が期待するIDはkitのmanifest形式に明示欄がない。 |
| 3 Windows OS event logs | Packは同じ2周期のWindows OS event logsを要求。kit `02-natural-cycles.ps1` はSystem/Applicationを期間指定取得し、`.clixml` としてExport-Clixmlする。operator CSVはSystem/Application×2周期の4行。 | 群3の期待原票を原 `.evtx` exportと定め、4組それぞれを原bytesとしてhash。filtered/変換形式だけでは代替不可。 | **形式の明確な不一致:** kit生成物は`.clixml`、HQ手順が要求する形式は原`.evtx`。hashはどちらもファイルbytesのSHA-256だが、対象bytesが異なる。 |
| 4 verify issues / diagnostic inputs | Packはissues text、collection JSON、event/Action evidence。kit `07-diagnostic-inputs.ps1` は3入力をcopy/hashし、`RunOrCycleId`引数でmanifestに記録。返却CSVも3行。 | 群4も同じ3種類を受け、同じrun/cycle ID、event時刻/schema、生成結果のexecution ID/timeを検査。 | **ファイル対応は一致。metadata欄不足:** kitと返却CSVに独立したexecution ID/time欄はなく、`run_or_cycle_id`に混在させる仕様も定義されていない。 |
| 5 queue failure `t` | Packは同一runのqueue data、full traceback、deployed source/hash、schema。kit `03-queue-evidence.ps1` は4ファイルをcopy/hashし、`RunId`をmanifest/ファイル名へ記録。返却CSVは4行。 | 群5は同じ4点を同一run ID、execution time、deployment/schema versionと照合。 | **内容・方式は概ね一致。metadata粒度差:** HQが要求するexecution UTC、明示deployment/schema versionはkit manifest欄にない（記録自体が各原票中に含まれる場合は別途読取で確認）。 |
| 6 receiver verifier / issuer refusal | Packはverifier source、deployed version、issuer execution log。kit `04-verifier-evidence.ps1` は3入力をcopy/hashし、RunIdをmanifestに記録。返却CSVは3行。 | 群6はsource/deployment identityと同じrefusal execution ID/timeを照合。 | **ファイル対応は一致。metadata欄不足:** kit manifestは指定RunIdだけで、execution UTCやsource/deployed identity照合値、file bytes欄を出さない。 |
| 7 CMD1020 rev3 | Pack #7はCMD1020 rev3の現地で計算した完全hashを要求。kit `05-cmd1020-local-hash.ps1` はhash/size/取得UTCをJSONで返し、原本bytesはcopyしない。operator CSVは「local original」と1行記載。 | 群7はrev3 original bytesそのものを期待し、HQが再hashし、独立期待値と比較する構成。 | **要求対象の不一致:** operator要求・kitはhash記録のみで、HQ手順は原本bytes到着を前提にする。期待値の独立sourceもpackで指定されていない。 |
| 8 CMD2342 | Packはcurrent original bytes、issuerのdeclared/full-text hash、heading-origin exception handlingを要求。kit `06-cmd2342-recompute.ps1` はoriginal/hash-record/body bytesを別々にcopyし、hash比較JSONを作る。返却CSVは3行。 | 群8は同じ原票類を要求し、issuer execution ID/time、body byte boundary根拠、例外記録も独立に確認。 | **原票対応は一致。証跡要件追加:** Packはissuerの再計算値と例外処理を求めるが、execution ID/timeとbyte-range記録を必須フィールドとして指定していない。kit comparison JSONにもこれらの独立欄がない。 |
| 9 current claim/owner | PackはS01/queue/receiverの現claimとlocal owner識別を正規channelで返す。kit `08-claim-fleet-mapping.ps1` はclaim-owner record pathを1つ受け取りcopy/hash。operator CSVは3対象を代表1行にまとめる。 | 群9は権威sourceのstatus export/receipt、3領域それぞれの有効時点とcurrent claim/ownerを要求。 | **対象は一致、行/形式の運用が未定義:** CSV代表行を対象別/file別に複製するかkit manifestを添付するか明記なし。Packの通常channel記録がfile exportでない場合はkitのfile入力仕様と異なる（HQ手順はreceiptも許容）。 |
| 10 FLEET-to-job/process mapping | PackはFLEET集計と実job/OS processのmapping。kit `08-claim-fleet-mapping.ps1` はmapping pathを1つcopy/hashする。operator CSVはmapping代表1行。 | 群10はFLEET snapshot、mapping、mapping根拠の権威source記録を照合し、実ID/effective timeを確認。 | **検証対象の追加・行数差:** Pack/kitはmapping fileを示すが、snapshotと根拠sourceを別々の受領fileとして明記しない。HQ手順は複数fileを要求する一方、CSVは代表1行。別添kit manifestで足りるか未定義。 |
| 11 metadata / manifest | Pack #11は全recordのretrieval datetime、run/cycle、file hash、取得不能はnot retrieved。kit manifestは`retrieved_datetime_utc`, `run_or_cycle_id`, `sha256`, `bytes`, `status`等。operator返却CSVはHQ受領UTC、static N/A、declared/computed SHA等を持つがexecution ID/time列なし。 | 群11はoperator/HQ UTC、実行結果のexecution/test ID/time、各fileのhash/size、manifestの独立trust reference、1原票1行を要求。 | **metadata semantics/shape差:** kit manifestはstatic N/A code/artifact kindを専用列で区別しない。operator返却CSVとHQ受入CSVにexecution ID/timeの専用列がない。operator CSVは群1・9・10を複数fileなのに各1行で束ねる。manifest自体のtrust referenceはHQ様式にあるがoperator様式に専用列がない。 |

## 共通の差分

1. **hash算法:** operator pack/kit/返却様式は主にSHA-256。kitのPowerShell `Get-FileHash -Algorithm SHA256` とHQ手順のraw bytes SHA-256は方法上整合。HQ手順は同一の固定source artifact/pathの場合にGit blob SHA-1を任意で追加比較するが、返却CSVにはdeclared/computed Git blob欄がない。これは通常の実機原票に対して要求されていないので、適用対象の選定・記録欄が未定義。
2. **取得時刻:** kitの一部manifestは実行時刻を `retrieved_utc` として生成するが、それがsource retrieval timeか、回収kit実行時刻かを区別しない。HQ手順はoperator取得時刻とHQ受領時刻、実行時刻を分離。改訂operator CSVには前二者があるが、実行時刻専用列はない。
3. **原本と派生物:** kitは取得物をcopy/再exportしたもの、manifest、summary JSONを生成する。HQ手順は原本bytesのhashを要求し、派生 `.clixml` は `.evtx` 原本と別artifactとして扱う。kitの生成物を原本と同一視しないというルールが、群3で形式上衝突。
4. **status語彙:** kit manifestは `not retrieved`、HQ手順/返却様式は加えて `received-unverified`, `hash-mismatch`, `partially verified`, `unable to verify` を使う。テンプレートの `status` と `intake_status` の対応語彙・groupへの集約規則は未定義。
5. **1ファイル1行:** HQ手順と表紙は原票1ファイル1行を求めるが、operator CSVの群1・9・10・11は初期状態で代表1行。行を複製するかcollector manifestを別添として正式利用するか不明。kit manifestはcollector出力ごとの行を持つ箇所があるが、全kitでsize/record identity/actual source run IDを均一に提供しない。

## 一致している点

- 11群の上位record groupはoperator packとHQ手順で全て番号対応し、pack-only/HQ-onlyの丸ごと欠落groupはない。
- 個別raw-file SHA-256の基本計算はkitとHQ手順で一致する。改行等を正規化しないこと、完全hashを比較することも整合。
- Queue (5)、receiver (6)、diagnostic inputs (4)、CMD2342 (8) は基本fileの種類と群内同一run/cycle結合で一致する。残るexecution/timeやsize欄は上記共通差分。
- STOP/HOLD50、CMD1020 BLOCKED、定期job/外部送信禁止、未到着原票をnot retrievedとする境界は送付セットとHQ手順で一致。

## 要決定事項（本点検では修正しない）

次の改訂時に、(a) 群1・7でHQがhash再計算できるraw bytesを要求するか、manifest/local hashで十分とするか、(b) 群3で`.evtx`原本とkitの`.clixml`出力のどちらを正式な返却物にするか、(c) 群2でactual run ID/natural trigger証跡をどの欄・sourceで結ぶか、(d) execution ID/time・Git blob列・static N/A・1ファイル1行・status語彙をCSVにどう表すか、(e) 群10のsnapshot/corroborating sourceをoperatorに追加依頼するか、を決める必要がある。決定までは差分を未解消として扱い、受領時に推測で補わない。

この点検では文書・kit・テンプレートを修正していない。Windows原票は受領・取得しておらず、本報告は整合性レビューであって実機受入の証拠ではない。

## 2026-12-02 — 差分対応の反映

本部の次工程指示を受け、修正可能な送付文書・受入手順・様式を次の方針で改訂した。前段の群別差分と整合判断は履歴として維持する。

| 差分 | 採用した扱い | 判断理由・残る条件 |
|---|---|---|
| 1: operatorはhash manifest、HQはdeployed bytes再hash | coverに、各deployed file bytesとmanifestを承認済み制限付き私有経路で渡す方針を追加。HQはmanifest行ごとに受領bytesからSHA-256/sizeを再計算。 | 本部が同一bytesを独立に確認できる。bytes転送が分類/権限上認められないときはmanifestだけで群PASSにせず`received-unverified`。 |
| 3: kit `.clixml`、HQ `.evtx` | native System/Application `.evtx` exportを正式原票に指定。既存collector `.clixml`は別artifactの補助derivativeと明記し、同じ扱い・hashを混同しない。 | 原event log形式を保持し、変換で失われるschema/metadataを原本として誤認しない。 |
| 7: packはlocal hash記録、HQは原bytes再hash | pack #7の要求自体はlocal full-hash記録のまま保つ。受領hash recordのfile hashと対象original hashを分離し、original bytesまたは署名/権威sourceの独立attestationがない限り`received-unverified`。 | 推奨: raw CMD1020を送る必要はなく、転送許可があれば再hash用originalをprivate receiptで受領。許可がなければ独立に検証できるattestationを使うまでBLOCKED維持。いずれもCMD1020 BLOCKEDを変更しない。 |
| 2/4/5/6/8: run/execution linkage | operator/HQ CSVにexecution ID/time欄を追加し、実際にIDがないcollectorは理由付きN/Aを記録。群2のnatural cycleは実stage0 IDと時間窓を明記、群8はissuer計算ID/timeとbyte境界/exception根拠を別参照。 | collectorのlabelやHQ受領時刻を実run ID/実行時刻に代用しない。実行結果の来歴が不足するfileは`received-unverified`。 |
| 9/10/11: one-file-one-rowとsource evidence | operator/HQ様式を1受領file1行に拡張し、owner/claimを対象別、FLEET snapshot/mapping/sourceを別行とした。manifest trust anchor、artifact kind、declared/computed hash/size欄を設けた。 | 群10の追加sourceが取得不能ならmappingを独立検証済みとは扱わず未検証。collector manifestは原記録として保全し、新CSVの代替にはしない。 |
| build-out pin表記 | README/cover pinを点検時の最新 `codex/build-out@2b3a9d9f44548fdf45d7ed7ceb512c61014fcee4` へ更新。 | 旧pinから新先端まで同梱kit 10 fileのblob IDは不変。 |

更新対象は送付セットのcover/README、改訂版受入チェックリスト、HQ検証手順、operator/HQ intake CSV、点検記録。upstream原票要求packと出典固定kitの10 fileは内容を変更せず同梱し続ける。これはdocument/form updateであり、実機原票11群は未取得のまま。

### 改訂後の対応状態

- 群3は`.evtx`をrequired original、`.clixml`を明示的な派生補助fileとした。担当者にはnative System/Application channel exportを別途渡してもらう。
- 群1は、承認済みprivate channelでdeployed original bytesを受け取れるときHQ再hashする。manifestのみの場合は`received-unverified`として区別。
- 群7の原要求はlocal full-hash recordのままとした。HQでtarget original hashを独立確認できるのはoriginal bytesまたは信頼できる署名/権威source attestationがある場合のみ。hash JSONのtransport hashをCMD1020 original hashと誤認せず、未確認は`received-unverified`。
- operator/HQ CSVはexecution ID/time、declared/computed bytes、必要時Git blob fieldsを追加し、1 received file 1 rowに展開できる形にした。複数cycleを一つのfileが含む場合の`multiple_cycles`表記とID列挙も追加。
- 群10はFLEET snapshot、mapping、supporting sourceを個別fileとして要求する。これらのsource追加提供が承認・取得できない場合は検証未完了のままにする。
- 群8はissuer calculation ID/timeとbody byte boundary/exception evidenceが原recordで確認できる場合にのみfull verificationとする。セット内スクリプトは固定出典維持のため改変していない。

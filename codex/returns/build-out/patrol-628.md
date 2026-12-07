# 巡回628 — 巡回627後着refの本文照合とP613継続

## 前回完了・開始時実測

巡回627本文 `codex/returns/build-out/patrol-627.md` を実読した。前回報告SHA `4ef18a1139ecef36dfa00f58c1adc8e94116b6d5` は開始時 `git ls-remote origin refs/heads/codex/build-out` と一致。git identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、commit前に `git log --show-signature` でidentity・署名表示を確認した（GPG署名状態 `N`）。

開始時の全ref実測（先に `git ls-remote`、次にfetch）：

| ref | 開始時実測SHA | 指示対象 | 状態 |
|---|---|---|---|
| Build | `4ef18a1139ecef36dfa00f58c1adc8e94116b6d5` | 同値 | 一致 |
| HQ | `cb86192679c616cd43fb38bea743e90221e39b6a` | `90e4c6a3eb4241c18d086c5602ab514b25820369` | refは先に進行。指定SHAを祖先commitとして照合し、現在先端は未読 |
| 事業1–15 | `c586174d7a4aa9a402f65c44c465ca995a9464ee` | 巡回644があれば確認 | 初回実測はP643。fetch時にP644へ進行し、その本文を照合 |
| 事業16–50 | `ac07dfd2089893db5991883ac599a2501301cf49` | 同値 | 一致 |
| 代替51–100 | `2ab9a130d7f18ec2dd167af897c2a30c72ea873a` | `10652da1a96463494e6df40ee5a5f3951a0c8246` | refは先に進行。指定SHAを祖先commitとして照合し、現在先端は未読 |
| 商業 | `84aa450d0419b1c0f03f212b831bbe28ceebdf7a` | `3b9731cf73ff0ce6b6af50b30fbc1577dcb668f1` | refは先に進行。指定SHAを祖先commitとして照合し、現在先端は未読 |
| CORE | `85c59b6a47395b31c8f1f63a50767f034f62dbc7` | `ae0093c9a8341d413e764ddebb10aa4c348dc3a3` | refは先に進行。指定SHAを祖先commitとして照合し、現在先端は未読 |

## 後着commit照合

巡回627でSHA-only・未読として分離した5 commitの本文・parent・変更path/blobを照合し、raw commitとblob bytesを再hashした。加えて、fetch時に出現した事業1–15巡回644 commitも照合した。すべてcommit SHAとblob rehashが一致した。

| lane / commit | parent | subject / changed path | blob SHA = 再hash |
|---|---|---|---|
| HQ `90e4c6a3eb4241c18d086c5602ab514b25820369` | `191b211f1235d0576bc475c84a2a992999b58577` | `Record patrol 634 independent verification` / `codex/returns/hq.md` | `18fedba57a67f5daa52a5d21fed42059b446eb71` |
| 事業16–50 `ac07dfd2089893db5991883ac599a2501301cf49` | `a1a5811bcc2563998e4d35e55c78bca2f3abe1d4` | `Record patrol 644 source availability check` / `codex/returns/businesses-16-50.md` | `e372ee67f295cd330ce5ae799f7581d407d67bb3` |
| 代替51–100 `10652da1a96463494e6df40ee5a5f3951a0c8246` | `75f3295d2fcf6fed14aee7834da454b9bbeb2b02` | `Record patrol 690 SHA and source evidence availability` / `codex/returns/businesses-51-100.md` | `505ee39c309f6398202b4ebedd2b71370ec1557c` |
| 商業 `3b9731cf73ff0ce6b6af50b30fbc1577dcb668f1` | `5009970e13a9e0b39117a6f7e444114982643548` | `Record patrol 635 P386 evidence availability` / `codex/returns/commercial.md` | `eddb89d61fbe877e18f4f43027f2fadf3581c1cf` |
| CORE `ae0093c9a8341d413e764ddebb10aa4c348dc3a3` | `561cc75d627be57c3710493e31dffb8dea8039de` | `Record patrol 657 evidence status` / `codex/returns/core.md` | `d5fb1728932360c1464ef6fa1cd0e8f0a93bc171` |
| 事業1–15 P644 `d786900067b0fc4c63322469ef4ee768d3b39a9f` | `c586174d7a4aa9a402f65c44c465ca995a9464ee` | `Record patrol 644 B04 and HQ evidence check` / `codex/returns/businesses-1-15.md` | `69c86e88c9d252f5d0419f01f91351b7a5f088a6` |

### 本文内容の確認

- **HQ P634:** 本文は当時のBuild先端とP626未反映状態、P633自己照合を記録し、P613専用Build本文/SHAを未解決とする。これはそのcommit時点の報告であり、巡回627で後にpushしたBuild状態を更新する記録ではない。
- **事業16–50 P644相当:** MASTER_INDEX v102・HQ MASTER DELTA v42の確認範囲では、custodian正式任命、権限、canonical locator、承認済みB20 key/crosswalk、U1/U2原票・receiptを示す新証拠なし。該当項目はNot retrieved/UNKNOWN。
- **代替P690相当:** `goal-reset/42`原票14件・6本への割当・現任者台帳は未取得。対象となる転記差の説明を含み、実宛先0/6 (UNKNOWN)、STOP/HOLD50維持。
- **商業P635:** P386承認一覧、対象別原票/locator、担当者権限、公式照合event、取引件数snapshot、同一取引ID入金はNot retrieved/UNKNOWN。P210・Clarify項目4は未解決。
- **CORE P657:** Windows原票30行は未取得、記入済receiptは0、goal-reset/34正式原典・custodian・CMD1020再判定資料も未取得。CMD1020 BLOCKEDを維持。
- **事業1–15 P644:** 本文は巡回643以降のDrive/Gmail検索と部門差分を記録。B04固有原票ID・正式locator・権限付き担当者割当・受領receiptは追加確認されず、価格決裁等はNot retrieved/UNKNOWN。P466自部門のHQ側直接確認は本文上も未確認。STOP/HOLD50、対外送信なし。

## 巡回627後着refと現在先端

巡回627でSHA-onlyだったHQ、代替、商業、COREの指定各commitは今回本文照合で解消した。事業16–50の `ac07dfd…` と事業1–15のP644 `d7869000…` も本文照合済み。

開始時と最終測定でBuild `4ef18a1139ecef36dfa00f58c1adc8e94116b6d5`、B1–15 `d786900067b0fc4c63322469ef4ee768d3b39a9f`、B16–50 `ac07dfd2089893db5991883ac599a2501301cf49`、HQ `cb86192679c616cd43fb38bea743e90221e39b6a`、B51代替 `2ab9a130d7f18ec2dd167af897c2a30c72ea873a`、商業 `84aa450d0419b1c0f03f212b831bbe28ceebdf7a`、CORE `85c59b6a47395b31c8f1f63a50767f034f62dbc7` を `git ls-remote` で確認した。今回本文照合したcommitより新しいHQ・B51代替・商業・COREの4先端はSHA-only・本文未読・未検証として分離する。B1–15とB16–50の開始cutoff以後の移動は今回それぞれP644本文・ac07dfd本文を検証した。

## P613独立Build本文・正規SHA

Build `codex/returns/build-out/patrol-613.md` の履歴は今回も見つからなかった。申告SHA `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はcommit objectとして存在しない。実在する `3dab5fb5229ce241b1543faaf92e82b7d801f56c` はraw commit SHAが一致し、parent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` の集約commit。P613独立本文と正規SHAの対応は未解決。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致、Clarify項目4、事業16–50 P613見出し差、B51元タスク独立read log、業務原票・権限・receipt・入金・本人労力の一次証跡は未解決/Not retrieved/UNKNOWN。

### やりのこしたことは？

- 最新先端HQ `cb861926…`、B51代替 `2ab9a130…`、商業 `84aa450d…`、CORE `85c59b6a…` はSHAのみ。本文・parent・path/blob照合が残る。
- P613独立Build本文/正規SHA、P210 cutoff表不一致、Clarify項目4訂正原典、B16 P613見出し差は未解決。
- B51元タスクの独立read log、業務原票・権限・receipt・同一取引ID入金・本人労力の証跡は未取得/UNKNOWN。

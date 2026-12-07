# 巡回629 — 628後着6refの照合とP613確認

## 前回完了と開始時先端

巡回628完了本文 `codex/returns/build-out/patrol-628.md` を実読した。報告されたBuild先端 `f14e111b5b724a85e9c325a3be06f92b0b2df7ae` は開始時 `git ls-remote origin refs/heads/codex/build-out` の実測値と一致し、fetch後HEADも一致した。作業開始時にgit identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定。最初の今回コミット前に `git log --show-signature` で現行HEADのauthor/committerを確認した。Git署名状態は `N`（暗号署名なし）。

開始時 `git ls-remote` 実測値：

| ref | SHA | 指示値との関係 |
|---|---|---|
| codex/build-out | `f14e111b5b724a85e9c325a3be06f92b0b2df7ae` | 巡回628報告と一致 |
| codex/hq-return | `cb86192679c616cd43fb38bea743e90221e39b6a` | 指定SHAと一致 |
| codex/businesses-1-15-return | `d786900067b0fc4c63322469ef4ee768d3b39a9f` | 指定SHAと一致 |
| codex/businesses-16-50-return | `5cf15167a3f4b46c87577debfcfbd618e6ddc80f` | 指定SHAと一致 |
| codex/businesses-51-100-return | `191c30ce241194dda731413c3453da56c54bf2b9` | 指定 `2ab9a130d7f18ec2dd167af897c2a30c72ea873a` の後続 |
| codex/commercial-return | `84aa450d0419b1c0f03f212b831bbe28ceebdf7a` | 指定SHAと一致 |
| codex/core-return | `85c59b6a47395b31c8f1f63a50767f034f62dbc7` | 指定SHAと一致 |

開始時に実測した6指定commitに加え、開始時B51先端 `191c30…` も取得して本文を照合した。各commit objectのraw rehashと各変更blob bytesの再hashは、下表のSHAと全て一致。

| ref / commit | parent | subject / JST | 変更path — blob SHA（再hash） |
|---|---|---|---|
| HQ `cb86192679c616cd43fb38bea743e90221e39b6a` | `a61ef09cc8753c1338c5ba635b4df56478ff5d86` | `Verify Build patrol 627 aggregation` / 2026-12-07 22:04:28 | `codex/returns/hq.md` — `30776670a98382e096d8ba8aee90d7c5b5094d6a` (一致) |
| B51代替 指定 `2ab9a130d7f18ec2dd167af897c2a30c72ea873a` | `10652da1a96463494e6df40ee5a5f3951a0c8246` | `Record patrol 691 source availability and status discrepancy` / 22:04:10 | `codex/returns/businesses-51-100.md` — `0fbb3207e2a39328256b911628c282ae54bf5c76` (一致) |
| B51代替 開始時実測 `191c30ce241194dda731413c3453da56c54bf2b9` | `2ab9a130d7f18ec2dd167af897c2a30c72ea873a` | `Record patrol 692 approval source status reconciliation` / 22:21:34 | `codex/returns/businesses-51-100.md` — `906326a3a7c6135e157d16fb83c81feb648da56c` (一致) |
| 商業 `84aa450d0419b1c0f03f212b831bbe28ceebdf7a` | `3b9731cf73ff0ce6b6af50b30fbc1577dcb668f1` | `Record patrol 636 P386 evidence availability` / 22:03:33 | `codex/returns/commercial.md` — `708065b102abe36415198f05611da5b1276e3cfa` (一致) |
| CORE `85c59b6a47395b31c8f1f63a50767f034f62dbc7` | `ae0093c9a8341d413e764ddebb10aa4c348dc3a3` | `Record patrol 658 evidence status` / 22:04:47 | `codex/returns/core.md` — `89dafa84919afc66160c685eaea0cf96e49507d6` (一致) |
| 事業1–15 `d786900067b0fc4c63322469ef4ee768d3b39a9f` | `c586174d7a4aa9a402f65c44c465ca995a9464ee` | `Record patrol 644 B04 and HQ evidence check` / 22:05:30 | `codex/returns/businesses-1-15.md` — `69c86e88c9d252f5d0419f01f91351b7a5f088a6` (一致) |
| 事業16–50 `5cf15167a3f4b46c87577debfcfbd618e6ddc80f` | `ac07dfd2089893db5991883ac599a2501301cf49` | `patrol: record巡回645 source availability` / 22:08:43 | `codex/returns/businesses-16-50.md` — `95edc95f1877d490cbd1c8ec02f6390d55323c93` (一致) |

## 本文照合結果

- **HQ:** 巡回635追記はP627のBuild検証記録とその親・補足commitの関係を記載。P613専用Build本文、P210訂正原典、Clarify項目4の訂正文、各種一次証跡は未取得/UNKNOWN。
- **B51代替・指定2ab9:** 巡回691相当の追記は原票14件、6本への割当、現任者台帳が未取得で実宛先0/6はUNKNOWNと記録。承認原典の取得状況に不一致がある点を明記し、推測していない。
- **B51代替・開始時実測191c:** 指定2ab9の直接子。巡回692相当は「取得済み」とされた承認本文について、参照した巡回690本文・構築/HQ記録では裏付けられないためNot retrievedに統一した。取得済みとの記載経緯はUNKNOWN。本文を読了し、2ab9と191cの双方を照合済み。
- **商業:** 巡回636はP386の承認対象一覧、原票ID/locator、担当者権限、公式照合event、基準時点の進行中取引件数、同一取引IDの実入金証跡を未取得/UNKNOWNとする。状態はUNKNOWNであり、0件とはしていない。P210とClarify項目4は未解決。
- **CORE:** 巡回658はgoal-reset/34の正式原典とcustodianをNot retrieved/UNKNOWNと記録。Windows原票30/30行は未取得、記入済receipt 0、CMD1020はBLOCKED維持。
- **事業1–15:** 巡回644はB04の固有原票ID、正式locator、権限付き担当者、receiptを未取得/UNKNOWNとし、P466のHQ側直接確認も未確認と記録。STOP/HOLD50を維持。
- **事業16–50:** 巡回645相当はMASTER_INDEX v102を匿名・非本番照合フラグとし必要性40/40 UNKNOWNと記録。HQ DELTA v42 revision 499の記述・2通の承諾メールは確認したが、正式原票IDやU1/U2対応表、custodian、権限、canonical locatorは示されず、それらの原票へ推定転用していない。613見出し差、P210、Clarify項目4は未解決。

これは返却Git履歴の本文とobjectを照合した結果であり、独立した業務原票・権限・receipt/QA・同一取引ID入金・労力の証明ではない。

## 読了後のref再測定

読了後の `git ls-remote` はBuild `f14e111b5b724a85e9c325a3be06f92b0b2df7ae`、HQ `1336a6aa2b8d2df977b01f693fc67c64882a41be`、事業1–15 `cb25977bc13559b2fecfbe67e431f332ba52818d`、事業16–50 `5cf15167a3f4b46c87577debfcfbd618e6ddc80f`、B51代替 `191c30ce241194dda731413c3453da56c54bf2b9`、商業 `10c697fdcfbed249c8c08b42a1a63ed54d4c1e05`、CORE `85c59b6a47395b31c8f1f63a50767f034f62dbc7`。HQ・事業1–15・商業は本文照合後にさらに前進したため、各新SHAはSHA-only・本文未読・未検証として分離する。Buildはこの読了後測定時点では変化なし。

## P613専用Build本文と正規SHA

Build履歴で `codex/returns/build-out/patrol-613.md` のpath履歴は見つからず、専用完了本文は未特定。申告SHA `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はcommit objectとして存在しない。類似SHA `3dab5fb5229ce241b1543faaf92e82b7d801f56c` は実在し、raw commit再hash一致、parent `76b5d552875220022725e36d2e94fc600836b9ad`、subject `Aggregate patrol 613 lane verification` の集約commitである。したがって、この類似SHAはP613専用本文の正規SHAとは確認できず、対応関係は未解決。

STOP・HOLD50維持。対外送信・応募・投稿・納品、ChatGPT定期job変更、判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得を推測で補っていない。

### やりのこしたことは？

- 読了後に進んだHQ `1336a6aa2b8d2df977b01f693fc67c64882a41be`、事業1–15 `cb25977bc13559b2fecfbe67e431f332ba52818d`、商業 `10c697fdcfbed249c8c08b42a1a63ed54d4c1e05` の本文・親・path/blob照合。
- P613専用Build完了本文と正規SHAの対応を示す一次記録の特定。
- P210 cutoff表不一致とClarify項目4の訂正原典取得。
- B51元タスク独立read log、各部門の業務原票・権限・receipt/QA、同一取引ID入金・労力の一次証跡取得。B04/P466・B20/U1/U2、Windows原票とreceipt、CMD1020証跡を含む未取得事項の解消。

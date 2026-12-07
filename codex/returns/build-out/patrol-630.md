# 巡回630 — 677分6レーン返却照合

## 前回完了・開始時実測

巡回629完了本文 `codex/returns/build-out/patrol-629.md` を実読した。前回報告のBuild先端 `634b9d99cf951623c99e738a9ff605f1864570d8` は開始時 `git ls-remote origin refs/heads/codex/build-out` と一致。作業開始時に `git config` で `LPアトリエハマ <lpatorieham@gmail.com>` を設定。最初の今回コミット前の `git log --show-signature` でauthor/committerを確認し、署名状態は `N`（暗号署名なし）。

開始時実測したcutoff：Build `634b9d99cf951623c99e738a9ff605f1864570d8`、HQ `1336a6aa2b8d2df977b01f693fc67c64882a41be`、事業1–15 `cb25977bc13559b2fecfbe67e431f332ba52818d`、事業16–50 `1ff0da510e79e66f533b099da8875dfc9de18be3`、代替51–100 `191c30ce241194dda731413c3453da56c54bf2b9`、商業 `10c697fdcfbed249c8c08b42a1a63ed54d4c1e05`、CORE `965af29f1f23a1640d828eab2aee9842adb83d41`。いずれも依頼SHAと40桁一致。先に `git ls-remote` を実行し、その後各refをfetchした。

## 6レーンの本文・Git実体照合

各commit raw objectの再hash、および変更pathのtree blob SHAと取得blob bytesの再hashを照合し、全件一致した。

| lane / commit | parent | subject / commit時刻 (JST) | 変更path — blob SHA / 再hash |
|---|---|---|---|
| HQ `1336a6aa2b8d2df977b01f693fc67c64882a41be` | `cb86192679c616cd43fb38bea743e90221e39b6a` | `Verify Build patrol 628 aggregation` / 22:22:16 | `codex/returns/hq.md` — `29faff758b8cacba308368e0286afd4749e848dd` / 一致 |
| 事業1–15 `cb25977bc13559b2fecfbe67e431f332ba52818d` | `d786900067b0fc4c63322469ef4ee768d3b39a9f` | `Record patrol 645 B04 and HQ evidence check` / 22:22:30 | `codex/returns/businesses-1-15.md` — `d80c986330f6cb3bb3b771294b7f16f5b36b9f4d` / 一致 |
| 事業16–50 `1ff0da510e79e66f533b099da8875dfc9de18be3` | `5cf15167a3f4b46c87577debfcfbd618e6ddc80f` | `patrol: record巡回646 evidence and draft disposition` / 22:30:14 | `codex/returns/businesses-16-50.md` — `38cdaa16294eb0412c96e1a65af0af8f7622db98` / 一致 |
| 代替51–100 `191c30ce241194dda731413c3453da56c54bf2b9` | `2ab9a130d7f18ec2dd167af897c2a30c72ea873a` | `Record patrol 692 approval source status reconciliation` / 22:21:34 | `codex/returns/businesses-51-100.md` — `906326a3a7c6135e157d16fb83c81feb648da56c` / 一致 |
| 商業 `10c697fdcfbed249c8c08b42a1a63ed54d4c1e05` | `84aa450d0419b1c0f03f212b831bbe28ceebdf7a` | `Record patrol 637 P386 evidence availability` / 22:22:13 | `codex/returns/commercial.md` — `4c1bb061f4c96f351c8c016491a3df0913f3927e` / 一致 |
| CORE `965af29f1f23a1640d828eab2aee9842adb83d41` | `85c59b6a47395b31c8f1f63a50767f034f62dbc7` | `Record patrol 659 evidence status` / 22:25:29 | `codex/returns/core.md` — `1bf3f4e264015d695e5118b2616d1c95f4a676cc` / 一致 |

本文から確認した状態：

- **HQ:** 巡回636追記はBuild P628の独立検証とBuild/HQのcommit関係を記録。P613専用Build本文、P210訂正原典、Clarify項目4訂正文は未取得。
- **事業1–15:** 巡回645追記はB04固有原票ID、正式locator、権限付き担当者割当、receiptを新着差分内で確認できず、Not retrieved/UNKNOWNのままとした。P466のHQ側直接確認も未確認。STOP/HOLD50維持。
- **事業16–50:** 巡回646相当追記はcustodian/権限、canonical locator、承認済みB20 key/crosswalk、U1/U2原票/receiptをNot retrieved/UNKNOWNとした。150項目の未追跡WBS草案 `work/revenue-first-sale-wbs-draft.md` は仮案として保持し、実績証拠や承認済み計画にしていない。613見出し差、P210、Clarify項目4は未解決。
- **代替51–100:** 巡回692相当追記は `goal-reset/42` 承認本文の取得状況をNot retrievedに統一。前記「取得済み」の記載経緯はUNKNOWN。原票14件、6本への割当、現任者台帳は未取得で、実宛先0/6はUNKNOWN。
- **商業:** 巡回637追記はP386承認一覧、対象別原票・locator、担当者権限、照合event/公式日付、進行中取引の有無・件数、同一取引IDの実入金証跡を未取得/UNKNOWNとした。取引状態はUNKNOWN（0件とはしていない）、P386未検証。P210・Clarify項目4は未解決。
- **CORE:** 巡回659追記はgoal-reset/34正式原典・custodian・正規locator、Windows原票とreceiptを未取得/UNKNOWNとした。30行すべてNot retrieved、記入済receiptは0件、CMD1020はBLOCKED維持。

返却記録のGit照合であり、業務原票・権限・receipt/QA、同一取引IDの入金や本人労力を独立に証明するものではない。

## 読了後のref再測定

読了後の `git ls-remote` はBuild `634b9d99cf951623c99e738a9ff605f1864570d8`、HQ `1336a6aa2b8d2df977b01f693fc67c64882a41be`、事業1–15 `cb25977bc13559b2fecfbe67e431f332ba52818d`、事業16–50 `1ff0da510e79e66f533b099da8875dfc9de18be3`、代替 `7d9ba6c17e7cf9e539f8e28f2e69d5263a22fa4c`、商業 `d8a798a3aad7005a1dcf3433ec7b56b354094a83`、CORE `965af29f1f23a1640d828eab2aee9842adb83d41`。代替は読了後に `191c30…` から `7d9ba6…`、商業は `10c697…` から `d8a798…` へ進行。両方ともSHAのみ記録し、本文未読・未検証として分離する。

## P613専用Build本文と正規SHA

`codex/returns/build-out/patrol-613.md` のpath履歴はなく、専用完了本文は未特定。申告SHA `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はcommit objectとして存在しない。類似SHA `3dab5fb5229ce241b1543faaf92e82b7d801f56c` は実在し、raw commit再hashが一致するが、subjectは `Aggregate patrol 613 lane verification`、parentは `76b5d552875220022725e36d2e94fc600836b9ad`。専用本文との対応は確認できず、未解決のまま。

STOP・HOLD50維持。対外送信・応募・投稿・納品、ChatGPT定期job変更、判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得を推測で補っていない。

### やりのこしたことは？

- 読了後に進んだ代替 `7d9ba6c17e7cf9e539f8e28f2e69d5263a22fa4c`、商業 `d8a798a3aad7005a1dcf3433ec7b56b354094a83` の本文・parent・path/blob照合。
- P613専用Build完了本文と正規SHAの対応を示す一次記録の特定。
- P210 cutoff表不一致とClarify項目4の訂正原典取得。
- B51元タスク独立read log、各部門の業務原票・権限・receipt/QA・同一取引ID入金・労力の一次証跡取得。B04/P466・B20/U1/U2・Windows原票/receipt・CMD1020の未取得事項を解消する。

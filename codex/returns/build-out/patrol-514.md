# 巡回514 — 513完了本文と6レーン返却の照合

## 前回完了本文・開始時先端

巡回513完了本文SHA `8881770a7993b8181c30be6556de64f866659c1c` をGit実体から実読した。Build commit `8881770a7993b8181c30be6556de64f866659c1c` のparentは `c5803298e7430916efd076cd321d067429b39768`、subject `Aggregate patrol 513 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-513.md` のtree blob `3f9c6ea1fa83df663f4776b9580267a313cb9907` は本文からの再hashと一致した。

作業開始時の `git ls-remote` 実測Build先端 `8881770a7993b8181c30be6556de64f866659c1c` は513報告SHAと一致。HQ・事業1–15・事業16–50・COREも依頼記載SHAと一致した。B51代替と商業は各1 commit先行していたため、依頼SHAを親commitとして照合し、実測先端の本文も最新cutoffとして確認した。実測後fetch済み。identityは `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、最初のコミット前にgit logでauthor/committerを確認した。

| レーン | 開始時ls-remote先端 | 指示記載SHAとの関係 |
|---|---|---|
| HQ | `a50a6bba532ab18c6f084ba75f720a03193e1fc7` | 一致 |
| 事業1–15 | `ead92c74f45e104fdaad87cfe860c6e29113fbfd` | 一致 |
| 事業16–50 | `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039` | 一致 |
| 事業51–100代替 | `2b7ecb013cba4b882fcd67e88e6c0d1c19a6e28d` | 指示SHA `1bbc878089fe7545d080aff624c1cf6d25ca51c0` の子commit |
| 商業 | `e4e6517c6e7fe81bb72c058565b11eb43dc16cb6` | 指示SHA `2747b9edc9b27485a299f35d115921164e3a433c` の子commit |
| CORE | `35ba4feb34f4d4e0f59b3f82f342b177e9183908` | 一致 |

## 6レーン最新cutoffのcommit・本文・path/blob

各commit本文を実読し、parent、subject、author/committer、変更path、tree blobと`git hash-object`による本文blob再hashを照合した。下表のblobはすべて一致。

| レーン | commit | parent | subject | path | blob（tree / 再hash） |
|---|---|---|---|---|---|
| HQ | `a50a6bba532ab18c6f084ba75f720a03193e1fc7` | `9fdba960d914e2dfe921b0adfacc79c57bc40655` | `Record HQ patrol 520 verification` | `codex/returns/hq.md` | `b9b26dee56bc8e5c20a58260911714fb220c980a` |
| 事業1–15 | `ead92c74f45e104fdaad87cfe860c6e29113fbfd` | `5df34aa71df20c7b6813902bc07a0970fd3f37b2` | `Record patrol 530 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `b8385888857e1ec0bdc800d2b8f677cf8576daf0` |
| 事業16–50 | `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039` | `e727a6febd9196a9a73b4db31a5a97a05a7d3f3e` | `Record patrol 531 reconciliation` | `codex/returns/businesses-16-50.md` | `ed85884679f0b98c58365fedca4b079b163daad8` |
| 事業51–100代替 | `2b7ecb013cba4b882fcd67e88e6c0d1c19a6e28d` | `1bbc878089fe7545d080aff624c1cf6d25ca51c0` | `Record businesses 51–100 patrol 577 verification` | `codex/returns/businesses-51-100.md` | `bb263f2f4a629c06d8c43d4f3a928d9cff24e673` |
| 商業 | `e4e6517c6e7fe81bb72c058565b11eb43dc16cb6` | `2747b9edc9b27485a299f35d115921164e3a433c` | `Record patrol 522 reconciliation` | `codex/returns/commercial.md` | `365520bc3687f32fa12a2198865dd3a21a65a0e3` |
| CORE | `35ba4feb34f4d4e0f59b3f82f342b177e9183908` | `b06ed7488339bbff3ca4391c8af76bd9bfe86802` | `Record patrol 543 evidence reconciliation` | `codex/returns/core.md` | `dd1a104aafa6dc14d2452798f4eddfdad9bdf5a3` |

## 巡回513で分離された6 ref

513で未読・未検証として分離されたHQ `a50a6bba532ab18c6f084ba75f720a03193e1fc7`、事業1–15 `ead92c74f45e104fdaad87cfe860c6e29113fbfd`、事業16–50 `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039`、CORE `35ba4feb34f4d4e0f59b3f82f342b177e9183908` は今回の開始時cutoffと一致し、上表で本文・Git tupleを照合した。

残る代替・商業の513分離SHAはそれぞれ `1bbc878089fe7545d080aff624c1cf6d25ca51c0` と `2747b9edc9b27485a299f35d115921164e3a433c`。開始時の実測先端の親commitとして両方をGit実体で確認し、指示SHAそのものの本文とpath/blobも読んでhashを照合したうえで、後続の実測先端 `2b7ecb...`・`e4e651...` の本文を照合した。これで513で分離された6件の本文未検証状態を解消した。

内容面では、HQ P520がHQ P518本文の後着未検証ref集合と別指示文の集合の食い違いを記録しており、権威記録がないため不一致は未解決のまま維持されている。HQ P466直接確認の原典は未取得。事業1–15・16–50の追跡文書をHQ独立証拠に読み替えていない。B51は代替レーンで、通常レーンの独立証跡ではない。商業P386、正規tracker/custodian/公式照合日、P514/P513開始SHA差の原典は未取得。CORE P543はWindows原票群1–11を`Not retrieved`、CMD1020を`BLOCKED`とし、「取得5群／未取得6群」の一次根拠も未取得としている。推測補完・判定変更はしていない。

## 読了後の先端再測定

読了後の初回 `git ls-remote` ではBuild `8881770a7993b8181c30be6556de64f866659c1c` は開始時から不変。HQ `2aa8efdfdfe59a6a2706866a29345c48c982e7d9`、CORE `d1490dee6b763c2ef61035a4808469c08e733c1e` が進行していた。コミット直前の再測定ではさらに事業1–15 `a4974e5e96cad19cbd2337474a3ffa29e63886ef`、事業16–50 `a2521cfaf2084616bb43d9e94e16ff645f7d627d` も進行を確認。4 refともSHAのみ記録し、本文未読・未検証としてcutoff照合と区別する。B51代替 `2b7ecb013cba4b882fcd67e88e6c0d1c19a6e28d` と商業 `e4e6517c6e7fe81bb72c058565b11eb43dc16cb6` はコミット直前の再測定時点で不変。進行refはfetch・本文照合していない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決のまま。未取得は推測で埋めていない。

**やりのこしたことは？（巡回514）** 読了後に進んだHQ `2aa8efdfdfe59a6a2706866a29345c48c982e7d9` とCORE `d1490dee6b763c2ef61035a4808469c08e733c1e` の本文・parent・path/blob照合。513で報告された後着refと、部門本文間で分離ref集合が異なる問題を説明する権威記録。P210 cutoff表不一致・Clarify項目4の訂正原典、P391/P390・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常レーン、商業P386とtracker正本/custodian/公式照合日、Windows原票群1–11・CMD1020・取得数差の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録も未取得または未確認。

# 巡回513 — 512完了本文と6レーン返却の照合

## 前回完了本文・開始時先端

巡回512完了本文SHA `c5803298e7430916efd076cd321d067429b39768` をGit実体から実読した。Build commitは `c5803298e7430916efd076cd321d067429b39768`、parent `d2a1ec313f4c73b5522ff3045b56f19f5a739f4c`、subject `Aggregate patrol 512 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-512.md` のtree blob `e227c9368cac6a06d5abc1ad9861059fbce4eac7` と本文からの再hashは一致した。

作業開始時の `git ls-remote` で実測したBuild先端 `c5803298e7430916efd076cd321d067429b39768` は512の報告SHAと一致した。以下の6レーン先端も依頼記載SHAと全件一致。実測後にfetchした。作業開始時に `LPアトリエハマ <lpatorieham@gmail.com>` を設定し、コミット前のgit logでauthor/committerを確認した。

## 6レーンの本文・parent・path/blob照合

各cutoff本文を実読し、commit、parent、author/committer、subject、変更path、tree blobと`git hash-object`再hashを確認した。下表のblob値はすべて再hashと一致。

| レーン | commit | parent | subject | path | blob（tree / 再hash） |
|---|---|---|---|---|---|
| 経営HQ | `9fdba960d914e2dfe921b0adfacc79c57bc40655` | `33056213a8a3c2353946416dfbf81e7b1336e50e` | `Record HQ patrol 519 verification` | `codex/returns/hq.md` | `f69e843139933d8d0c1230c367445bf1fde3ea13` |
| 事業1–15 | `5df34aa71df20c7b6813902bc07a0970fd3f37b2` | `47e05a5f195a47506fc175f1de5b6b406634425d` | `Record patrol 529 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `696f378463c6fa93d0998469985d038a90731589` |
| 事業16–50 | `e727a6febd9196a9a73b4db31a5a97a05a7d3f3e` | `64f7881021019b3e7cf45f041db933c5aeefb63e` | `Record patrol 530 reconciliation` | `codex/returns/businesses-16-50.md` | `2ff5be0f3cd18e6ecdef0dacd92a950517a4bc08` |
| 事業51–100（代替） | `fb82e5399da014f6ff95b7140f126cae4def07ce` | `8c141187299f20ae2388c55dcdcacb6a846784af` | `Record businesses 51–100 patrol 575 verification` | `codex/returns/businesses-51-100.md` | `bc38701f9152c87737eea1aab9ca84e2c3418cf6` |
| 商業 | `d807ea6185b0324d6062c11565313d3b416fe166` | `fdca28130c6d6f900b9ee343fd624f60f4b4fe2a` | `Record patrol 520 reconciliation` | `codex/returns/commercial.md` | `7e2d4dde4b223dfb76949e6e896fdee72ae8f8f6` |
| CORE | `b06ed7488339bbff3ca4391c8af76bd9bfe86802` | `249595a2c193c78083e3c74814673ea5185fd319` | `Record patrol 542 evidence reconciliation` | `codex/returns/core.md` | `222252f959af04dc996b5f42bc126fc4b75f5287` |

## 巡回512で未検証として分離された4 ref

512で分離されたHQ `9fdba960d914e2dfe921b0adfacc79c57bc40655`、事業1–15 `5df34aa71df20c7b6813902bc07a0970fd3f37b2`、事業16–50 `e727a6febd9196a9a73b4db31a5a97a05a7d3f3e`、事業51–100代替 `fb82e5399da014f6ff95b7140f126cae4def07ce` は、今回の開始時先端と一致した。上表の各本文・parent・path/blobを照合し、4 refの未検証状態を解消した。

本文で維持されている留保：HQ P466の直接確認と権威原典は未確認。事業1–15の追跡はHQ独立証拠の代替ではない。事業16–50のP427/P454/P466関連根拠とSHA差は未解決。事業51–100は代替レーンであり、通常レーンの証拠を示さない。商業P386・正規tracker/custodian/公式照合日と開始SHA差の原典は未取得。COREのWindows原票群1–11は`Not retrieved`、CMD1020は`BLOCKED`、「取得5群／未取得6群」の根拠も未取得。これらは文書上の未確認状態として維持し、推測で補っていない。

## 読了後の先端再測定

読了後の `git ls-remote` 再測定を行い、コミット前にも再測定した。最終測定のBuild `c5803298e7430916efd076cd321d067429b39768` は開始時から不変。HQは `a50a6bba532ab18c6f084ba75f720a03193e1fc7`、事業1–15は `ead92c74f45e104fdaad87cfe860c6e29113fbfd`、事業16–50は `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039`、事業51–100代替は `1bbc878089fe7545d080aff624c1cf6d25ca51c0`、商業は `2747b9edc9b27485a299f35d115921164e3a433c`、COREは `35ba4feb34f4d4e0f59b3f82f342b177e9183908` に進んでいた。これら6 refはSHAのみ記録し、本文未読・未検証としてcutoff照合と区別する。前進refはfetch・本文照合していない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得情報は推測で埋めていない。

**やりのこしたことは？（巡回513）** 読了後に進んだHQ `a50a6bba532ab18c6f084ba75f720a03193e1fc7`、事業1–15 `ead92c74f45e104fdaad87cfe860c6e29113fbfd`、事業16–50 `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039`、B51代替 `1bbc878089fe7545d080aff624c1cf6d25ca51c0`、商業 `2747b9edc9b27485a299f35d115921164e3a433c`、CORE `35ba4feb34f4d4e0f59b3f82f342b177e9183908` の本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常レーン、商業P386とtracker正本/custodian/公式照合日、Windows原票群1–11・CMD1020・取得数差の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録も未取得または未確認。

# 巡回512 — 511完了本文と部門返却の照合

## 前回完了本文・開始時先端

巡回511完了本文SHA `d2a1ec313f4c73b5522ff3045b56f19f5a739f4c` をGit実体から実読した。Build commitは `d2a1ec313f4c73b5522ff3045b56f19f5a739f4c`、parent `6584d559f96109676fd9acae6629c09594144c02`、subject `Aggregate patrol 511 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-511.md` のtree blob `28c82e5726ec098aab231e6456529537fb270f3c` は本文からの再hashと一致した。

作業開始時の `git ls-remote` で測ったBuild先端 `d2a1ec313f4c73b5522ff3045b56f19f5a739f4c` は511の報告SHAと一致した。レーン先端の実測値は次のとおり。測定後にfetchした。

| レーン | 開始時実測先端 | 指示記載SHAとの関係 |
|---|---|---|
| 経営HQ | `33056213a8a3c2353946416dfbf81e7b1336e50e` | 一致 |
| 事業1–15 | `47e05a5f195a47506fc175f1de5b6b406634425d` | 一致 |
| 事業16–50 | `64f7881021019b3e7cf45f041db933c5aeefb63e` | 一致 |
| 事業51–100代替 | `8c141187299f20ae2388c55dcdcacb6a846784af` | 一致 |
| 商業 | `d807ea6185b0324d6062c11565313d3b416fe166` | 指示SHA `fdca28130c6d6f900b9ee343fd624f60f4b4fe2a` の子commit |
| CORE | `b06ed7488339bbff3ca4391c8af76bd9bfe86802` | 指示SHA `249595a2c193c78083e3c74814673ea5185fd319` の子commit |

開始時に指定identity `LPアトリエハマ <lpatorieham@gmail.com>` を設定した。コミット前の `git log` でauthor/committerを確認した。

## 開始時cutoff 6レーン

各commit本文を実読し、親、subject、author/committer、変更path、tree blobと`git hash-object`再hashを照合した。表のblob再hashはすべて一致した。

| レーン | commit | parent | subject | path | blob（tree / 再hash） |
|---|---|---|---|---|---|
| HQ | `33056213a8a3c2353946416dfbf81e7b1336e50e` | `3a2b68383f8060fe8d73f5a3365294e1b7aa17d0` | `Record HQ patrol 518 verification` | `codex/returns/hq.md` | `b7eb698310755c716b11b999d429b2e3862af1ef` |
| 事業1–15 | `47e05a5f195a47506fc175f1de5b6b406634425d` | `bc511a70a490f8daded58d0f7a5731c77c69df3a` | `Record patrol 528 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `723fd4f0650b68387f3034f0d6f17cb8c5149b25` |
| 事業16–50 | `64f7881021019b3e7cf45f041db933c5aeefb63e` | `0f1a675c309733b9a40d33694e72a34ce64557b3` | `Record patrol 529 reconciliation` | `codex/returns/businesses-16-50.md` | `86fd553feea4957da579f09ddcbd1fe9324e2e37` |
| 事業51–100代替 | `8c141187299f20ae2388c55dcdcacb6a846784af` | `6c228f10ae86c114afea64d02c1562484d6831b0` | `Record businesses 51–100 patrol 574 verification` | `codex/returns/businesses-51-100.md` | `96596e4a8360baca1fa5d701cde85193bdafdedb` |
| 商業（実測先端） | `d807ea6185b0324d6062c11565313d3b416fe166` | `fdca28130c6d6f900b9ee343fd624f60f4b4fe2a` | `Record patrol 520 reconciliation` | `codex/returns/commercial.md` | `7e2d4dde4b223dfb76949e6e896fdee72ae8f8f6` |
| CORE（実測先端） | `b06ed7488339bbff3ca4391c8af76bd9bfe86802` | `249595a2c193c78083e3c74814673ea5185fd319` | `Record patrol 542 evidence reconciliation` | `codex/returns/core.md` | `222252f959af04dc996b5f42bc126fc4b75f5287` |

## 巡回511で分離された5 ref

HQ `33056213a8a3c2353946416dfbf81e7b1336e50e`、事業1–15 `47e05a5f195a47506fc175f1de5b6b406634425d`、事業51–100代替 `8c141187299f20ae2388c55dcdcacb6a846784af` は指示対象SHAが開始時cutoffと一致し、上表の本文・Git tupleを照合した。商業の分離SHA `fdca28130c6d6f900b9ee343fd624f60f4b4fe2a` とCOREの分離SHA `249595a2c193c78083e3c74814673ea5185fd319` もそれぞれ開始時実測先端の親としてGit実体を確認し、各本文を実読したうえで、後続の実測先端 `d807ea...` と `b06ed...` の本文・parent・path/blobも照合した。これにより、511で分離された5 refの本文未検証状態を解消した。

511で未検証として分離されていた5 refそれぞれの本文とGit tupleは次のとおり確認した。上表の該当するcutoff行と重複する3件も、対象refとして再確認した。

| 分離ref | parent | subject | path | blob（tree / 再hash） |
|---|---|---|---|---|
| HQ `33056213a8a3c2353946416dfbf81e7b1336e50e` | `3a2b68383f8060fe8d73f5a3365294e1b7aa17d0` | `Record HQ patrol 518 verification` | `codex/returns/hq.md` | `b7eb698310755c716b11b999d429b2e3862af1ef` |
| 事業1–15 `47e05a5f195a47506fc175f1de5b6b406634425d` | `bc511a70a490f8daded58d0f7a5731c77c69df3a` | `Record patrol 528 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `723fd4f0650b68387f3034f0d6f17cb8c5149b25` |
| 事業51–100代替 `8c141187299f20ae2388c55dcdcacb6a846784af` | `6c228f10ae86c114afea64d02c1562484d6831b0` | `Record businesses 51–100 patrol 574 verification` | `codex/returns/businesses-51-100.md` | `96596e4a8360baca1fa5d701cde85193bdafdedb` |
| 商業 `fdca28130c6d6f900b9ee343fd624f60f4b4fe2a` | `0a6e7014a1c30ccb7e3e18c88713048f97daf16b` | `Record patrol 519 reconciliation` | `codex/returns/commercial.md` | `d00f214a50464472db31e85f732c1fb3e4d4473e` |
| CORE `249595a2c193c78083e3c74814673ea5185fd319` | `818411d4b5ade306efce72bd587c0f055fb01a5b` | `Record patrol 541 evidence reconciliation` | `codex/returns/core.md` | `42cdb0456595674e503f743e1e206bc14ee112f1` |

本文から確認できた留保：HQ P466の直接確認・権威原典は依然未取得。事業1–15の記録はHQの独立証拠ではない。事業16–50はP427/P454/P466関連の独立根拠とSHA差を未解決のまま記録。B51は代替レーンで、通常レーンの証拠を示さない。商業P386・tracker正本/custodian/公式照合日と開始SHA差の権威原典は未取得。COREではWindows原票群1–11は`Not retrieved`、CMD1020は`BLOCKED`、「取得5群／未取得6群」の根拠も未取得と記載されている。推測による補完・判定変更はしていない。

## 読了後の再測定

照合後およびコミット前の再測定で、Build先端は開始時と同じ `d2a1ec313f4c73b5522ff3045b56f19f5a739f4c`。HQは `9fdba960d914e2dfe921b0adfacc79c57bc40655`、事業1–15は `5df34aa71df20c7b6813902bc07a0970fd3f37b2`、事業16–50は `e727a6febd9196a9a73b4db31a5a97a05a7d3f3e`、事業51–100代替は `fb82e5399da014f6ff95b7140f126cae4def07ce` に進んでいた。これら4 refはSHAのみ記録し、本文未読・未検証として締切照合と区別する。商業 `d807ea6185b0324d6062c11565313d3b416fe166` とCORE `b06ed7488339bbff3ca4391c8af76bd9bfe86802` は開始時から不変。読了後に進んだ4 refはfetch・本文照合していない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得情報は推測で埋めていない。

**やりのこしたことは？（巡回512）** 読了後に進んだHQ `9fdba960d914e2dfe921b0adfacc79c57bc40655`、事業1–15 `5df34aa71df20c7b6813902bc07a0970fd3f37b2`、事業16–50 `e727a6febd9196a9a73b4db31a5a97a05a7d3f3e`、事業51–100代替 `fb82e5399da014f6ff95b7140f126cae4def07ce` の本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常レーン、商業P386・tracker正本/custodian/公式照合日、Windows原票群1–11・CMD1020・「取得5群／未取得6群」一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録も未取得または未確認。

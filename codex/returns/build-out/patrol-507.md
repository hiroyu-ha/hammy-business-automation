# 巡回507 — 6レーン照合とP524後着確認

## 前回完了・開始時先端

開始時 `git ls-remote` 実測 `codex/build-out` = `5ae0ddf5565175cb04933bf95bd3d39b996c85bb` は巡回506完了SHAと一致した。巡回506のBuild commitは `5ae0ddf5565175cb04933bf95bd3d39b996c85bb`、parent `885172a20374dd8dbc81f8f1fa397f3f3faea794`、subject `Aggregate patrol 506 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。前回本文 `codex/returns/build-out/patrol-506.md` のblob `1700531a8ac7262bf6b32d492c07c9e4266141a8` はcommit treeと再hashで一致した。巡回506完了本文を実読した。

指定の開始時ref実測はBuildを含め7本すべて依頼文記載SHAと一致した。fetch後のBuild先端も同一だった。

## 締切6件の本文・親・path/blob

各commitの本文、parent、author/committer、subject、変更pathをGit実体で照合。各返却pathは対応する返却文書1件で、blob tree値と文書再hashが一致した。author/committerは全件 `LPアトリエハマ <lpatorieham@gmail.com>`。

| レーン | commit | parent | subject | path | blob（tree・再hash一致） |
|---|---|---|---|---|---|
| HQ | `8e640a94145e3f070b1f8620e1fddcb9c0acdc4e` | `0456a6cfc4aeb411aa0fc4ecf2a7b111cc5fe798` | `Record HQ patrol 513 verification` | `codex/returns/hq.md` | `a75d1e8f125ebc04e2728bcce80459a790d037e8` |
| 事業1–15 | `15b92739790fc0b0d71cc3344471f5a42f473ea1` | `464efa81317944b038717d2461202c877fe3e227` | `Record patrol 523 P466 follow-up` | `codex/returns/businesses-1-15.md` | `f9b63fda85393bccd05f92cf28d4432ad16d8716` |
| 事業16–50 | `0ed6736417e4793dc0a89e44f1016efc0d008523` | `129846a6474427a695b954e3ef70e7bc2a1dde7c` | `Record patrol 524 verification` | `codex/returns/businesses-16-50.md` | `d33896a7ff6c59840544f5ca47f59feaeb273f4f` |
| 事業51–100（代替） | `3100c9c2f7add8336f374f9f83980a894e180d42` | `7b6aecc53428b2d397ab19f3056c85d2330fb385` | `Record businesses 51–100 patrol 569 verification` | `codex/returns/businesses-51-100.md` | `9f28d60d283408d347e3a433aa43a886850a066b` |
| 商業 | `d8df12ccd2319ca2b4339800cdbba41c1059009c` | `c1eafd95b537210fdcdf461546c4cee7922a7206` | `Record patrol 514 reconciliation` | `codex/returns/commercial.md` | `f7b111dd04d4403e422887710160e1924b824b51` |
| CORE | `146cb2212e9ba52baff6649c0de00a227ad0e5e8` | `86158ae087bd078ebf184be6968b76fa6fb073f0` | `Record patrol 536 evidence reconciliation` | `codex/returns/core.md` | `9cff594aaf5d3c3b4ca4382ff4f4fe39da2d48cc` |

## 巡回506で分離された後着5 ref

巡回506で分離されていた以下5 refは今回本文まで確認し、未検証状態を解消した。commit・parent・path/blobを再照合し、各body hashも一致した。

| レーン | ref | parent | path | blob |
|---|---|---|---|---|
| 事業1–15 P522 | `464efa81317944b038717d2461202c877fe3e227` | `76503c8a4cbe2f3da9fcf0b0de8e3508922c79f1` | `codex/returns/businesses-1-15.md` | `d92b0f7e5cc0847b4591eb786df4f07d9b209168` |
| 事業16–50 P523 | `129846a6474427a695b954e3ef70e7bc2a1dde7c` | `f7de74ea5e949c79d13550382f9bd76dca8a56b8` | `codex/returns/businesses-16-50.md` | `96ec40b6c354461fa56f14edaf261c709197246c` |
| 事業51–100代替 P568 | `7b6aecc53428b2d397ab19f3056c85d2330fb385` | `a39fb3ef868e5a808a13f11d4f021b82ae680647` | `codex/returns/businesses-51-100.md` | `385ca4ac7d5f10f1ab75f0dae59926f2c467fb88` |
| 商業 P513 | `c1eafd95b537210fdcdf461546c4cee7922a7206` | `1c42466a659158483489bc28da196b2a3613127c` | `codex/returns/commercial.md` | `6d61a4944f011350765dad302c07b5f9f94dc50c` |
| CORE P535 | `86158ae087bd078ebf184be6968b76fa6fb073f0` | `752dbb129e86629472c2be284a4296a5c3406852` | `codex/returns/core.md` | `3bbf306ff52c9359d7a698e173252f5726a38abb` |

本文の内容も確認した。P522/P523はP466/HQ差の追跡であり、別laneの記録をHQの独立確認に読み替えない。P568は代替laneのみで通常B51の証拠ではない。P513は商業P386を未検証のまま維持。P535はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` とし、「取得5群／未取得6群」の説明根拠は未取得とする。

## 事業16–50 P524後着ref

事業16–50 P524 `0ed6736417e4793dc0a89e44f1016efc0d008523` は巡回506完了（14:50:53 JST）後の15:02:17 JSTにcommitされた。したがってP524は明示依頼どおり後着refとして照合し、同時に今回開始時の6 lane締切refでもある。P524のparentはP523 `129846a6474427a695b954e3ef70e7bc2a1dde7c` で、P523完了本文・親子関係・返却path/blobを照合した。本文はP523完了本文の追跡と最新cutoffの自己点検を記録し、P466/HQ独立証跡やP427/P454の独立根拠は未確認・未解決としている。新しい一次原票・HQ独立確認を示すものではない。

## 強化14・読了後の前進

巡回505本文の強化14について、依頼文で示された実読結果（対象7語は本人の作業として現れず非該当）を記録した。今回の照合で判定変更はしていない。

本文照合後に `git ls-remote` を再実測した結果、Build `5ae0ddf5565175cb04933bf95bd3d39b996c85bb`、HQ `8e640a94145e3f070b1f8620e1fddcb9c0acdc4e`、事業1–15 `15b92739790fc0b0d71cc3344471f5a42f473ea1`、事業16–50 `0ed6736417e4793dc0a89e44f1016efc0d008523`、B51代替 `3100c9c2f7add8336f374f9f83980a894e180d42`、商業 `d8df12ccd2319ca2b4339800cdbba41c1059009c`、CORE `146cb2212e9ba52baff6649c0de00a227ad0e5e8`。開始時からの追加前進なし。読了後に新たに分離するrefはない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得は推測で補っていない。

**やりのこしたことは？（巡回507）** P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差・P466/HQ差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386とtracker証跡、Windows原票群1–11・CMD1020の根拠、「取得5群／未取得6群」の説明原典、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。

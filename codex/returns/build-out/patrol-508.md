# 巡回508 — 6レーン照合と後着refの区分

## 前回完了本文・開始時先端

巡回507完了commit `8e6c3cac9da17b53de48918f5d0188b5da72bd89` を実読した。commit parentは `5ae0ddf5565175cb04933bf95bd3d39b996c85bb`、subjectは `Aggregate patrol 507 lane returns`、author/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。本文 `codex/returns/build-out/patrol-507.md` のblobは `c7a74018869f092a8180a1251775a2aeaf4c9b69` で、commit tree値と再hashが一致した。

作業開始時の `git ls-remote` を根拠にfetchした。Build先端 `8e6c3cac9da17b53de48918f5d0188b5da72bd89` は巡回507完了SHAと一致。部門6先端も開始時点で依頼記載のSHAと全件一致した。

## 締切6件 — commit・parent・path/blob

各返却本文を実読し、commit、parent、author/committer、subject、変更path、commit tree blobと文書再hashを照合した。下表のblob値はtreeと再hashで一致。

| レーン | commit | parent | subject | path | blob |
|---|---|---|---|---|---|
| 経営HQ | `e0f7d4b6a4b3f93a31e8c0ee168697ed5b80756c` | `8e640a94145e3f070b1f8620e1fddcb9c0acdc4e` | `Record HQ patrol 514 verification` | `codex/returns/hq.md` | `3490c3696798979ff3acb70e8752be99c245e16d` |
| 事業1–15 | `69ddc7c0fa95fe8c727ff91922f1201fe4533c88` | `15b92739790fc0b0d71cc3344471f5a42f473ea1` | `Record patrol 524 HQ P466 verification` | `codex/returns/businesses-1-15.md` | `0fe12b06d62c89628a096a21548bbb7f14d112a0` |
| 事業16–50 | `ed002d9b52f351450649a29d1abd36d057674b56` | `0ed6736417e4793dc0a89e44f1016efc0d008523` | `Record patrol 525 reconciliation` | `codex/returns/businesses-16-50.md` | `6c7f1d4743862af81bd30159fda503b8294ffa80` |
| 事業51–100（代替） | `70d98ebbec9444532bc0ff1f99bef3cb6b4738e5` | `3100c9c2f7add8336f374f9f83980a894e180d42` | `Record businesses 51–100 patrol 570 verification` | `codex/returns/businesses-51-100.md` | `2f7a3d0ac15db803d1d143e8c62200ed9cca6164` |
| 商業 | `3c83630058c9c450273d24cf716d71f12ae426f6` | `d8df12ccd2319ca2b4339800cdbba41c1059009c` | `Record patrol 515 reconciliation` | `codex/returns/commercial.md` | `b81aa5ef8deb14d9236b20c989b0c1b40e13b5ec` |
| CORE | `fd793d6462782a6c7344423d1374a2fc3e2bb1b4` | `146cb2212e9ba52baff6649c0de00a227ad0e5e8` | `Record patrol 537 lane reconciliation` | `codex/returns/core.md` | `b3b77f39f3078857e8e0e905eba02b28b353d2ef` |

### 本文で確認した範囲と証拠上の制約

- HQ P514は独立した業務原票・owner/claim・receipt/QAを新たに確認した記録ではなく、P466/HQの独立検証も未確認としている。
- 事業1–15はP524のP466/HQ追跡を記録するが、別レーンの参照をHQ直接確認と読み替えていない。
- 事業16–50 P525はP523等との照合・自己点検。HQ独立証跡の追加ではなく、既存差異は未解決。
- 事業51–100は代替レーンのP570相当。B51通常レーンの証拠を示さず、通常レーンは未確認。
- 商業P515ではP386、正規tracker/custodian/公式照合日、業務原票・receipt/QAが未取得または未確認。
- CORE P537はWindows原票群1–11を`Not retrieved`、CMD1020を`BLOCKED`とし、「取得5群／未取得6群」の根拠も未取得としている。

## 巡回507に記録された後着ref

巡回507本文末尾の再開後観測では、HQ以外の5 ref（B1 `69ddc7c0fa95fe8c727ff91922f1201fe4533c88`、B16 `ed002d9b52f351450649a29d1abd36d057674b56`、B51代替 `70d98ebbec9444532bc0ff1f99bef3cb6b4738e5`、商業 `3c83630058c9c450273d24cf716d71f12ae426f6`、CORE `fd793d6462782a6c7344423d1374a2fc3e2bb1b4`）をSHAのみ・本文未読・未検証として分離していた。5件はいずれも今回の締切refと同一であり、上表の本文・parent・path/blob照合によって未検証状態を解消した。HQは同観測で旧先端のままであり、この後着群には含まれていない。

## 読了後の先端再測定

6件の締切本文を読了後に `git ls-remote` を再実測したところ、Buildは `8e6c3cac9da17b53de48918f5d0188b5da72bd89` のまま。HQ `20b07ee28ded7a73d358da588f9d6d1e24c96e08`、B51代替 `4ed1181b25e53c6fbaed603016ee8a9766c284ff`、商業 `ae1e420b44e4e1bb93976bcaf1f22d4154cb693e` は開始cutoffから前進していたため、SHAのみ記録し本文未読・未検証として受入照合から分離する。B1、B16、COREは締切SHAのまま。

## 維持事項・残件

STOP・HOLD50を維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま扱い、未取得情報を推測で補っていない。

**やりのこしたことは？（巡回508）** P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386とtracker証跡、Windows原票群1–11・CMD1020および「取得5群／未取得6群」の根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。読了後に前進したHQ・B51代替・商業refの本文照合も未了。

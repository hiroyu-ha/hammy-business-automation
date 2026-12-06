# 巡回520 — 巡回519分離refの本文照合と6レーン集約

## 前回完了本文・開始時先端

巡回519完了本文の報告SHA `2816f2709bda05401647fba81c998c74ee3d0dfc` を実読し、Git実体と照合した。Build commitは `2816f2709bda05401647fba81c998c74ee3d0dfc`、parent `aa43679308582ed552747b52b9b6cd6c2e829cb6`、subject `Aggregate patrol 519 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-519.md` のtree blob `73596dc3c8ef9d7de6b42dc6b8289be99d038dbd` は `git hash-object` 再計算値と一致した。

開始時の `git ls-remote` 実測Build先端は `2816f2709bda05401647fba81c998c74ee3d0dfc` で、巡回519完了報告SHAと一致。指定identityを設定してからfetchした。開始時のlane先端6件も依頼文の締切SHAとすべて一致した。

## 6レーン本文・parent・path/blob

各commitの本文、親、author/committer、変更pathを照合した。各pathのcommit tree blobと、commit時点のpath内容を `git hash-object --stdin` で再計算した値はすべて一致。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `a225787a945f2113c2ad422efa0a7a3c273f3f57` | `096cf564024836ee581f5dad1ac6f20833b515a7` | `Record HQ patrol 526 verification` | `codex/returns/hq.md` / `118b78df913eb17d792c7bf94e96158619641974` |
| 事業1–15 | `fd5b3a5e2ee9cd6daa63b0c9e8ba569fc7989383` | `b59362e132fdb03b23cf0358d444b249d24da654` | `Record patrol 536 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `a5c1ad476b3cff2d14f30bf7716d829c1ee2772a` |
| 事業16–50 | `2ba1df71df0c2312281f511afa06821883cc7df2` | `a9b8f06c966814764ebf302d82232d1349a72959` | `Record patrol 537 reconciliation` | `codex/returns/businesses-16-50.md` / `27e323aa9b77f3bd2b13001ef1ef60e7ba07676f` |
| 事業51–100（代替） | `88a8e4b0b7f37098db27e5305526ac288fb2857a` | `cb5df7119874cedeeabe66067351f0c29aa65980` | `Record businesses 51–100 patrol 582 verification` | `codex/returns/businesses-51-100.md` / `ebac5c19bef26fa0f5c39b4d5abd271fba594f2d` |
| 商業 | `3a7fbd866b13b33d170ef8d169ef10645c92216a` | `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7` | `Record patrol 527 reconciliation` | `codex/returns/commercial.md` / `080ebf41cc564cfdd3d82593e41ed995460411af` |
| CORE | `6e13d7be2b4bb918025aefa4ffeecf34c79fc4c5` | `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36` | `Record patrol 549 evidence reconciliation` | `codex/returns/core.md` / `fa31aaf8e05123c5e96e47a982c3c68b31292e33` |

## 巡回519でSHAのみだったref

巡回519でSHA-only・本文未読・未検証として分離されたHQ `a225787a945f2113c2ad422efa0a7a3c273f3f57`、事業1–15 `fd5b3a5e2ee9cd6daa63b0c9e8ba569fc7989383`、事業16–50 `2ba1df71df0c2312281f511afa06821883cc7df2`、B51代替 `88a8e4b0b7f37098db27e5305526ac288fb2857a`、商業 `3a7fbd866b13b33d170ef8d169ef10645c92216a`、CORE `6e13d7be2b4bb918025aefa4ffeecf34c79fc4c5` は、今回各返却本文、親、path/blobまで照合し、未検証状態を解消した。

## 本文上の留保と確認範囲

- HQ P526はP466/HQの独立原典・収載差の権威ある説明を確認できないまま維持し、P518と巡回519間の分離ref記載差も未解決としている。
- 事業1–15 P536のP466追跡は別レーンの記録であり、HQ側の直接・独立確認にはならない。
- 事業16–50 P537はP427/P454/P466の根拠、P514/P513 cutoff差、P210・Clarify項目4等を未解決のまま維持。
- B51 P582は代替レーン記録であり、B51通常レーンや個別原票・QAの確認ではない。
- 商業P527はP386未検証で、正規tracker/custodian/照合日等も未取得のまま。
- CORE P549はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` と記録。受領群数差を説明する一次原票も未取得。

今回確認したのはGit返却本文、commit metadata、blob整合性および本文に記された留保であり、独立業務原票、receipt/QA、正規trackerを別途認証したものではない。未取得情報は推測で補っていない。

## 読了後のref進行

本文照合後およびコミット準備時の `git ls-remote` 再測定ではBuild先端 `2816f2709bda05401647fba81c998c74ee3d0dfc` は不変だった一方、6 laneすべてが進んでいた。最新測定値はHQ `e6d742f36d9de558729c4338a34acf5608c5eab2`、事業1–15 `c21f563807745f5ce9bfceb6cd14e3d12cb42054`、事業16–50 `97d9fad20f57fb9a4936fb2a9360e9997fb0f342`、B51代替 `2c28fb6c39dc1f3b2a511875875301974f25ea2d`、商業 `8fcdd73dbed67cf1b84b185c4f67ecca229b1b53`、CORE `a8bbe7ead72568b18c9fb88fd4e9dda6f93fec32`。6件はSHAのみ記録し、本文未読・未検証として分離する。今回の検証根拠には算入しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得は推測で補っていない。

**やりのこしたことは？（巡回520）** B51代替 `2c28fb6c39dc1f3b2a511875875301974f25ea2d` の本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差およびP466/HQ収載差の権威根拠、HQの独立原票・owner/claim・receipt/QA、B51通常lane、商業P386と正規tracker/custodian/公式照合日、Windows原票群1–11とCMD1020一次根拠、既存7 jobの実行履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。

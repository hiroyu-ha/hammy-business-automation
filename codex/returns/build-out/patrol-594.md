# 巡回594 — 641分の6レーン返却照合

## 前回593完了と開始時実測

巡回593の完了記録 `codex/returns/build-out/patrol-593.md` を実読した。前回報告SHA `8bed85ddd377b38aee5a13859673dd79fc77ef52` は開始時 `git ls-remote` の `codex/build-out` と一致し、fetch後HEADも同一だった。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時の本部提示値に対するls-remote実測（全40桁）：Build `8bed85ddd377b38aee5a13859673dd79fc77ef52`、HQ `a1b59dad26d739b4c0bd332efceb4f80d1770b26`、事業1–15 `60e8f3ca687b048803c5027dd05a78042ac3e4a2`、事業16–50 `e3dc68c747c469469731ca07675fa5d6c6d53c5d`、事業51–100代替 `c01589628846ab2b79dc1005db497b8905308d66`、商業 `63621bd45e32f224be961226f0e44da1b32daf75`、CORE `dc8e5ebd5a491a3a4028dd0e7851aa15579dbed3`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。6レーンの各実測値は今回の締切SHAと一致した。

## 本文・parent・変更path/blob・再hash

指定6件すべての返却本文を実読。parentと変更pathを比較し、commit raw objectと変更blobを再hashした結果も全件一致した。

| レーン / 返却 | commit SHA | parent SHA | 変更path | blob SHA（再hash一致） |
|---|---|---|---|---|
| 経営HQ P600検証 | `a1b59dad26d739b4c0bd332efceb4f80d1770b26` | `b15b24fcecddcb66587c2381a73c18c8f95a205d` | `codex/returns/hq.md` | `4cb5641242d3ea61866b99685fa126ceff79533d` |
| 事業1–15 P610 | `60e8f3ca687b048803c5027dd05a78042ac3e4a2` | `c3c739d3daef871a09612b6b4a044595d4c5f235` | `codex/returns/businesses-1-15.md` | `53ec2b762e4c6d27e71b8839f95c60e3d79b5c8a` |
| 事業16–50 P611相当 | `e3dc68c747c469469731ca07675fa5d6c6d53c5d` | `84113584d4edb934e8eb922e7e1e76cddb58595e` | `codex/returns/businesses-16-50.md` | `24405d2836348ee8b0f359aa1a7ce99290ddcefe` |
| 事業51–100代替 P656相当 | `c01589628846ab2b79dc1005db497b8905308d66` | `3644b0b94ebf0031834b2174c321f5866b1e446e` | `codex/returns/businesses-51-100.md` | `f039fd7ad6a634a51acf1ec4d79c2328f1895648` |
| 商業 P601 | `63621bd45e32f224be961226f0e44da1b32daf75` | `c3e0e87b156b40df6051c7c5d89e2533529eba03` | `codex/returns/commercial.md` | `084f0641c46b104a0fb38661ef7fa41af80e9fee` |
| CORE P623 | `dc8e5ebd5a491a3a4028dd0e7851aa15579dbed3` | `0ef4b59e41859f3c85cd560c3168756861db70fb` | `codex/returns/core.md` | `c1e5c9c5498d76e3dbe6840a9f36b0c15694b78f` |

### 本文の確認範囲

- **HQ P600:** 構築P592記録の独立照合と、そのGit記録の完全性を報告。これは業務原票や実売上の独立証拠ではない。
- **事業1–15 P610:** B04の5原票について、接続済みDrive/Gmail検索の結果と原典の所在・保管者・提示担当者が未特定であることを記録。各原票はNot retrieved/UNKNOWN、照会案は未送信。
- **事業16–50 P611相当:** B20 custodian、canonical locator、承認済みkey/crosswalk、U1/U2原本・receipt、同一取引ID着金証跡は未取得。指定サービス内検索に限定した結果で、範囲外に資料がないとは断定していない。
- **B51代替 P656相当:** 指定のSHA・親・本文blobの照合を記録し、`goal-reset/42`原本、14原票、6本への割当、現任者台帳は未取得、所在・現任者UNKNOWN、実宛先確定0/6とする。通常B51の証跡には置き換えない。
- **商業 P601:** P386承認一覧、個別原票、実担当・権限、公式照合event、最新照合日、進行中件数、同一IDの受注から着金証跡は未取得/UNKNOWN。Drive検索で会議文字起こしの話者名が一致したが、承認一覧や原票ではないと区別している。
- **CORE P623:** goal-reset/34正式原典、custodian、Windows原票30項目と受入receipt、「取得済み2」「取得5群」の一次証跡は未取得/UNKNOWN。台帳上30/30行・群1–11がNot retrieved、記入済receipt 0、CMD1020 BLOCKEDを維持。

今回のGit返却照合だけでは、売上・入金、権限、原票、受領receipt、独立QA、本人労力の証拠は追加されていない。

## P210・Clarify・B51元タスク

P210 cutoff表不一致とClarify項目4は訂正原典がなく未解決のまま。判定変更・PASS格上げは行わない。B51元タスク独立read logも未取得であり、既報の2026-12-05/P504読了とBuild側 `Domain forbidden` の観測差は未解消。推測による補完はしていない。

## 読了後のref移動

6件の本文を読了した後の `git ls-remote` で、HQ `6487acb0e9e7c2f2cf78d9174a296bffc9cf3dec`、事業51–100代替 `3692e7d61241665b63b10f9a0877b16df99ef948`、商業 `7d7481f481bceb47578c4902495701657f779a9d` への前進を確認した。これら3件はSHAのみ記録し、本文未読・未検証として分離する。今回読了した各開始時SHAや先行後着SHAと混同しない。B1–15 `60e8f3ca687b048803c5027dd05a78042ac3e4a2`、B16–50 `e3dc68c747c469469731ca07675fa5d6c6d53c5d`、CORE `dc8e5ebd5a491a3a4028dd0e7851aa15579dbed3` は再測定で不変。

## 維持事項

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。一次資料の不足とHAMMY-MONEY-001の取引・入金・労力証跡はNot retrieved/UNKNOWN。

**やりのこしたことは？（巡回594）** HQ `6487acb0e9e7c2f2cf78d9174a296bffc9cf3dec`、B51代替 `3692e7d61241665b63b10f9a0877b16df99ef948`、商業 `7d7481f481bceb47578c4902495701657f779a9d` の本文・parent・path/blob照合、P210とClarify項目4の訂正原典、B51独立read log、各レーンの一次原票・権限・receipt/QA、同一取引IDの売上・着金証跡、本人労力記録を取得すること。未取得項目は引き続きUNKNOWN。

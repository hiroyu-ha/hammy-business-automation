# 巡回503 — 6レーン照合と前回記録の訂正追跡

## 前回完了本文と開始先端

巡回502完了報告（2026-12-06 14:06:58、Worked 3m45s、新SHA `e16499a8042473b0ac3a3c1c90e8096e3401c7e2`）を実読した。開始時 `git ls-remote` の `codex/build-out` は同SHAで一致。巡回502 commitはparent `b89ab314ccd1a44b80e6e9b9041216a3e4e3ea2c`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`、subject `Aggregate patrol 502 lane returns`。`codex/returns/build-out/patrol-502.md` のcommit時blobと再hashは `8341ba47554fc8f88f9ec703c73b485708644007` で一致した。

## 巡回502の開始SHA記載の矛盾

巡回502本文は開始先端を `850e0c3e8185cd7010a966cb949f90ba38000852` と書きながら、巡回501報告SHA `b89ab314ccd1a44b80e6e9b9041216a3e4e3ea2c` と「一致」と記載している。この二つのSHAは異なる。Git履歴では `b89ab314…`（巡回501）のparentが `850e0c3…`（巡回500）であり、`e16499a…`（巡回502）のparentが `b89ab314…`。したがって本文の「一致」は誤記である。

前巡回の操作ログでは、最初のls-remote観測が `850e0c3…`、その後のコミット前再測定が `b89ab314…` だった。二つの観測時点の間にrefが進んだ可能性と整合するが、巡回502本文は測定を区別していない。今回の開始時実測 `e16499a…` は巡回502完了SHAとの照合値として別に記録する。過去の記述を黙って改変せず、この訂正を本巡回に残す。

## 締切6件のGit実体

開始時に実測した6レーン先端は依頼記載SHAと全件一致した。各commitの本文・parent・author/committer・subject・変更pathを確認し、pathのtree blobと本文の再hashも一致した。各commitは対応レーンの返却文書1件のみを変更している。

| lane | commit | parent | subject | path | blob（tree = 再hash） |
|---|---|---|---|---|---|
| HQ | `2ab335eef48d6dd443f4cdd6e2482e37b61795ec` | `c0062fb87395cb5122ce9b59cd0d5c48952f8e38` | `Record HQ patrol 509 verification` | `codex/returns/hq.md` | `ff66887a4237930f8d5366170a3c8e7fc0c9d389` |
| 事業1–15 | `ff2f403ce3c73d5f1d5ee2bd5f4ec20066818184` | `f83aeff4c343ff39e0e3375078dedb0943a701d1` | `Record patrol 519 P466 follow-up` | `codex/returns/businesses-1-15.md` | `d32dac35b22ec5d92e12c383c2a120a690e307e8` |
| 事業16–50 | `ce2cbd741b8b491cacc75e9cf210c06ad5626188` | `35b0cd33d34394a8f2fc6779eba7fd6889aec160` | `Record patrol 520 self-review` | `codex/returns/businesses-16-50.md` | `07ba7f1802f128ad7524ecd78cb57b5fae6f9cca` |
| 事業51–100（代替） | `ff4a63fdd16743e110d27c2818ca196ec94484f2` | `034b77f10a7138cd2cb03e813c464f0ddf3a1b30` | `Record businesses 51–100 patrol 565 verification` | `codex/returns/businesses-51-100.md` | `45fac37113b48419e4b3d09c72936078df4cac14` |
| 商業 | `8b47e28bdd3e25aa35388f81effc40dcdd4f1fe7` | `7e55bb4691dd48fe2c951bfcc23667873b138e57` | `Record patrol 510 reconciliation` | `codex/returns/commercial.md` | `37aa34a3a6be5c6738bed6b83cc00337ca92d606` |
| CORE | `81fd6bed902c894918a5e1dc7a56b4439ffe2eb4` | `9798b375225f7ed8b73d0dea4e6b4cd480110fa1` | `Record patrol 532 evidence reconciliation` | `codex/returns/core.md` | `3312e8fc813aea0342297ab413befcd42a2f3566` |

各commitのauthor/committerはいずれも `LPアトリエハマ <lpatorieham@gmail.com>`。

## 本文確認と巡回502後着ref

- HQ P509はP508とBuild P501のGit実体を記録。独立業務原票・owner/claim・receipt/QAの真正性・十分性は未検証。
- 事業1–15 P519はP466/HQ記載差を追跡。HQ P508本文に自部門P466の完全SHAは見当たらず、HQ独立確認は未解決。Buildや他laneの収載をHQ確認へ読み替えない。
- 事業16–50 P520はP519自己点検。HQ P427/P454/P466の独立原典・訂正根拠は未確認。
- 事業51–100代替P565はP564本文とBuild P501を照合し、P563欄のblob不一致を明示している。実treeでP563 `b34b632ab134824eb11544ab9f5835588caa4959` のpath blobは `2f2c796e0d61181059aff41dbe65eedeb8a8c8ca`。Build P501表記の `5cc03f93323d4c1623028dd5592abf3119979add` は親P562 `ab4f1eb815c843e28478ce250e5f0fc562795153` のpath blobで、P563ではない。
- Commercial P510はP509のGit実体照合を記録。商業P386は未検証、正規tracker/custodian/公式照合日および業務原票は未取得。
- CORE P532はP531の自己点検。Windows原票群1–11は `Not retrieved`、CMD1020は `BLOCKED`。「取得5群／未取得6群」の差を説明する原票・receiptは未取得。

巡回502で分離されていたHQ `2ab335eef48d6dd443f4cdd6e2482e37b61795ec`、B51代替 `ff4a63fdd16743e110d27c2818ca196ec94484f2`、商業 `8b47e28bdd3e25aa35388f81effc40dcdd4f1fe7`、CORE `81fd6bed902c894918a5e1dc7a56b4439ffe2eb4` の4refは、今回それぞれの返却本文を読み、Git tuple/path/blobも照合した。

代替P565の指摘以前にBuild側の訂正記録は見つからなかった。本巡回は誤ったP501表を遡及改変せず、正しいP563/P562 blob対応をこの訂正記録に明示する。従って訂正記録は本巡回で追加した。Build側の代替P564収載確認は未了。

## 読了後の前進

読了後の `git ls-remote` ではBuild `e16499a8042473b0ac3a3c1c90e8096e3401c7e2`、B1 `ff2f403ce3c73d5f1d5ee2bd5f4ec20066818184`、B16 `ce2cbd741b8b491cacc75e9cf210c06ad5626188`、商業 `8b47e28bdd3e25aa35388f81effc40dcdd4f1fe7`、CORE `81fd6bed902c894918a5e1dc7a56b4439ffe2eb4` は不変。HQは `fb204961f89e51c028b6d120c48a8f964d687a15`、B51代替は `b43a019630c49c265e8ac023957f3b82305e5cc0` へ前進していた。これら2件はSHAのみ記録し、本文未読・未検証として分離する。

STOP・HOLD50維持。対外送信なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得は推測で補っていない。

**やりのこしたことは？（巡回503）** 読了後のHQ・B51代替refの本文照合、P210とClarify項目4の訂正原典、P391/P390・SHA出所差・P466/HQ記載差の根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・tracker証跡、Windows原票群1–11/CMD1020、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が残る。

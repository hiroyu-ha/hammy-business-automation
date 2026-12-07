# 巡回596 — 643分の6レーン返却照合

## 前回595完了と開始時測定

巡回595完了本文 `codex/returns/build-out/patrol-595.md` を実読した。報告されたBuild先端 `ae2924d371e4148a8e5cdfc1e57b1abbc1e1def8` は開始時の `git ls-remote` と一致し、fetch後HEADも一致。identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時実測（すべて40桁）：Build `ae2924d371e4148a8e5cdfc1e57b1abbc1e1def8`、HQ `0bf78784a51665d9a39ea0e05e465817e8a1183a`、事業1–15 `80fd56f127fb560153b52ca7b44aa9089755d00c`、事業16–50 `bf8571451e927c63346ae4b2421c171e3eab2127`、B51代替 `241f1f18c953f66e83675af4a99b863b7b56c4d3`、商業 `4ce83fe9fd8d100274547e896bdbf16d3897efd6`、CORE `86fa2373128053c2821721c797119d2a222e637d`。各レーンは依頼の締切SHAと一致。main `a1644a1d8de6782ea75cea07f8a26602598bc80d`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。

## 返却本文・parent・path/blob・再hash

6件の返却本文を実読した。commit raw objectと変更blobを再hashし、parent・変更path/blobをGit treeと比較した結果は全件一致。

| レーン / 返却 | commit SHA | parent SHA | 変更path | blob SHA（再hash一致） |
|---|---|---|---|---|
| 経営HQ P602独立検証 | `0bf78784a51665d9a39ea0e05e465817e8a1183a` | `6487acb0e9e7c2f2cf78d9174a296bffc9cf3dec` | `codex/returns/hq.md` | `706042e7bcad6b3f0df75283693ac6f99a4479a8` |
| 事業1–15 P612 | `80fd56f127fb560153b52ca7b44aa9089755d00c` | `b41f15e423a1bcc8bc6ee8cff2bcb6c5205d8c5a` | `codex/returns/businesses-1-15.md` | `6c6e125680707bbd0ce5968c004bf46c2cb7405e` |
| 事業16–50 P613相当 | `bf8571451e927c63346ae4b2421c171e3eab2127` | `ee6f0b27ff4be5f191b58695f4c6a874dc2b2d50` | `codex/returns/businesses-16-50.md` | `5bc0e0891a8202dd12e84562e2a4f1df909c691a` |
| B51代替 P658相当 | `241f1f18c953f66e83675af4a99b863b7b56c4d3` | `3692e7d61241665b63b10f9a0877b16df99ef948` | `codex/returns/businesses-51-100.md` | `d329de71b4ef856be9791051c607fbd7a612b921` |
| 商業 P603 | `4ce83fe9fd8d100274547e896bdbf16d3897efd6` | `7d7481f481bceb47578c4902495701657f779a9d` | `codex/returns/commercial.md` | `b6b584416f9503d6ec39803f94f0e77a0f08719b` |
| CORE P625 | `86fa2373128053c2821721c797119d2a222e637d` | `f11e52df99084b46c5fcbae84c735993ee3613d6` | `codex/returns/core.md` | `e43a998dd4e14cea1e3a9ebea0a7e8790f27335d` |

594で未読・未検証だったHQ `6487acb0…` とB51代替 `3692e7d6…` は巡回595で本文確認済みであり、その後続の今回対象も照合した。商業P602についても本文照合済み。

### 返却本文の主な取得状態

- **HQ P602:** Build P593独立照合記録をさらに照合した。これはGit記録の照合であり、業務実績・売上の独立証拠ではない。
- **事業1–15 P612:** B04の5原票（個別決裁票、承認者、現任責任者、owner/claim receipt、編集権限receipt）と保管/提示経路はNot retrieved/UNKNOWN。技術受入資料を決裁・権限receiptとは扱わず、外部送信なし。
- **事業16–50 P612相当追補:** 進捗シート「入力」tabの指定範囲を走査した検索補足。語句の一致とB20の証拠を区別し、U2/owner/claimの一致行をB20証跡に転用していない。独立のB20原票・custodian・承認key・U1/U2 receipt・入金証跡は未取得/UNKNOWN。
- **B51代替 P658相当:** 依頼された元の代替refの本文・親・blobを照合。goal-reset/42原本、14原票、割当、現任者台帳は未取得。過去のSHA転記差をチャット実画面で確認できたという証拠もなく、未確認のまま。
- **商業 P603:** P386承認一覧・対象別原票・権限/担当・公式照合event/最新日・進行中取引件数・同一ID受注から着金までの原票はNot retrieved/UNKNOWN。会議話者ラベル一致を業務証拠とみなしていない。
- **CORE P625:** goal-reset/34正式原典・custodian、Windows原票30項目・受入receipt、「取得済み2」「取得5群」の一次証跡は未取得/UNKNOWN。台帳30/30、11群がNot retrieved、記入済receipt 0、CMD1020 BLOCKEDを維持。

今回の返却本文・Git履歴照合は、業務原票、権限、receipt/QA、実入金、本人労力の新しい独立証拠を追加しない。

## 未解決状態

B51元タスク独立read logは未取得。本部側の2026-12-05/P504読了申告とBuild側 `Domain forbidden` 観測の差は未解消。P210 cutoff表不一致とClarify項目4も訂正原典がなく未解決。いずれも推測で埋めていない。

## 読了後ref

読了後の `git ls-remote` ではBuildと5レーンに追加移動はなく、B51代替が `a603076b0f39d1376a4724dceb56a411cff0845e` に進んでいた。このSHAはSHAのみ記録し、本文未読・未検証として次巡回へ分離する。

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。

**やりのこしたことは？（巡回596）** B51代替 `a603076b0f39d1376a4724dceb56a411cff0845e` の本文・parent・path/blob照合、B51元タスク独立read log取得と観測差解消、P210・Clarify項目4の訂正原典、各レーン一次原票・権限・receipt/QA、同一取引IDの入金証跡、本人労力ログを取得すること。

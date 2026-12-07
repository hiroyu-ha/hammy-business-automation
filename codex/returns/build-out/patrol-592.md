# 巡回592 — 639分の6レーン照合

## 前回完了・開始先端

巡回591完了記録 `codex/returns/build-out/patrol-591.md` を実読した。報告SHA `da167b0656315b261f7bc485bc22430e16d8ed42` は開始時 `git ls-remote` の `codex/build-out` と一致し、fetch後HEADも一致した。identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時main `a1644a1d8de6782ea75cea07f8a26602598bc80d`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。指定6 lane先端はすべて本部提示SHAと一致し、計測後にfetchした。

## 本文・parent・path/blob照合

各commitの返却本文、parent、変更pathを確認し、raw commit objectと変更blobのSHAを再計算した。commit/blobの実測値と再hashは全件一致した。

| lane / 完了 | commit | parent | 変更path | blob（再hash一致） |
|---|---|---|---|---|
| 経営HQ P598 | `b9d617c1138dc8fea8a4ac6cdb73e9f32843315c` | `8a9f52e84e68086091ea6259cbe513cfb0673040` | `codex/returns/hq.md` | `ace90d988ee4dc25ba358b1d4cd628fdf5e547db` |
| 事業1–15 P608 | `ef2b7cabf290b822571fabd73bbd7dee116295f6` | `3b2cf2ab9741cfd82577678e569d1134020b6e93` | `codex/returns/businesses-1-15.md` | `e1c4fced93e1c8f254f09ff1e61c31e6b40c55ed` |
| 事業16–50 P609相当 | `92654e4b5568ab24c303f13f6b64d4135d9e3626` | `66c7f6817410898605fb0fe15b0406806a41e19e` | `codex/returns/businesses-16-50.md` | `ca85dc35b7ec03d3af31d5c2f98469f1e83d7543` |
| 事業51–100代替 P654相当 | `3a54d5697b18b11c0c90a9e312475b034aebbaf0` | `3c6d8f7505832927f56dfe27af847f6674b2554b` | `codex/returns/businesses-51-100.md` | `9e063f50e1261d747a02a55059e70a31cd55046f` |
| 商業 P599 | `fc883be19902fa7794601364e977e8da9ddc8893` | `1c677ea6539d0d91235a92569ee1ca497fd74ce8` | `codex/returns/commercial.md` | `fb39d7ce67139c264497f4e23fa1a2936a0956c7` |
| CORE P621 | `f0d15acb8f618cf0664aa1b51e365d229c1e3f52` | `e8524aca607d9e90d9d44b06730413c59827a6f6` | `codex/returns/core.md` | `f3b2faa7a14491fe2156fb95afce26e7f3174bac` |

## 本文で確認した取得状態

- **HQ P598:** Build P590のGit記録を独立照合したという内容。業務原票や実売上の独立証拠ではない。
- **事業1–15 P608:** B04価格決裁・価格承認者・現任責任者・owner/claim・編集権限の5原票および保管/提示担当者はNot retrieved/UNKNOWNまたはNot identified。v303技術受入は販売・権限証拠に代替しない。照会案は未送信。
- **事業16–50 P609相当:** v76は匿名・非本番の待ち日数QAであり、承認済みB20 keyや本番原票ではない。custodian、canonical locator、B20 crosswalk、U1/U2原本・receipt、同一ID入金証拠はNot retrieved/UNKNOWN。P603完了時刻/Workedの独立ログも未取得。
- **B51代替 P654相当:** `goal-reset/42`承認本文、原票14件、6本への割当、現任者台帳は未取得。所在地・現任者UNKNOWN、実宛先確定0/6。通常B51返却と同一視しない。
- **商業 P599:** P386承認済み対象一覧、対象別原票、権限、公式照合event/最新日、同一取引IDの受注から入金までの証跡はNot retrieved/UNKNOWN。取引件数はUNKNOWNで、0件とは推定しない。
- **CORE P621:** 既存台帳はWindows原票30/30行・群1–11すべてNot retrieved、記入済receipt 0件。「取得済み2」「取得5群」の一次出所・対象群はUNKNOWN/未解決。CMD1020はBLOCKED維持。

このGit照合だけでは原票、権限、receipt/QA、実取引、入金または本人労力の新証拠は得ていない。

## B51元タスク独立read log

今回の作業範囲で元タスク本文・独立read logは取得できなかった。リポジトリ内の既存記録も、画面本文そのものではなく本部側の「2026-12-05 23:37/P504まで読めた」申告と、構築側の `Domain forbidden` 観測を記録しているだけである。両観測を独立証跡で照合できず、差は未解消。読了範囲を推測で延長しない。

## 読了後先端・維持事項

読了後の `git ls-remote` でBuildと6 laneを再測定し、すべて開始時と同じSHAだった。後着の未読・未検証refは最終測定で確認されていない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT定期jobの変更・新規作成・再有効化なし。mainへの直接pushなし。判定変更・PASS格上げなし。P210 cutoff表不一致、Clarify項目4、B51画面観測差、P603時刻/Worked記録、各レーン原票・権限・receipt/QA、取引入金・本人労力証跡は未解決またはNot retrieved/UNKNOWN。

**やりのこしたことは？（巡回592）**

- B51元タスクの独立画面/read logを取得して観測差を解消する。
- P210 cutoff不一致、Clarify項目4の訂正原典と、P603時刻/Workedの独立実行記録を取得する。
- 各レーンの一次原票、権限、receipt/QA、同一取引IDの入金証跡、本人労力ログを取得する。

# 巡回593 — 640分の6レーン返却照合

## 前回完了と開始時実測

巡回592完了本文 `codex/returns/build-out/patrol-592.md` を実読した。報告されたBuild先端 `1e4a9c0bd9fef0fc96e07caa43e0aad4af39203f` は、作業開始時の `git ls-remote` 実測値と一致し、fetch後の `codex/build-out` HEADも同一だった。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

開始時の本部測定に対する実測（40桁）は次のとおり。Build `1e4a9c0bd9fef0fc96e07caa43e0aad4af39203f`、HQ `b15b24fcecddcb66587c2381a73c18c8f95a205d`、事業1–15 `c3c739d3daef871a09612b6b4a044595d4c5f235`、事業16–50 `84113584d4edb934e8eb922e7e1e76cddb58595e`、事業51–100代替 `3644b0b94ebf0031834b2174c321f5866b1e446e`、商業 `c3e0e87b156b40df6051c7c5d89e2533529eba03`、CORE `0ef4b59e41859f3c85cd560c3168756861db70fb`、main `a1644a1d8de6782ea75cea07f8a26602598bc80d`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。前回巡回592の報告ではBuild開始先端と6レーン先端が既知のcutoffとして記録されている。

## 640分の本文・Gitオブジェクト照合

各指定返却の本文、parent、変更path/blobを確認し、commit objectとblobのSHAを再計算した。記載値は全件一致。

| レーン / 返却 | commit SHA | parent SHA | 変更path | blob SHA（再hash一致） |
|---|---|---|---|---|
| 経営HQ P599 | `b15b24fcecddcb66587c2381a73c18c8f95a205d` | `b9d617c1138dc8fea8a4ac6cdb73e9f32843315c` | `codex/returns/hq.md` | `49a678ba8d40fd27e9e13a86937bd994fcf1a7bd` |
| 事業1–15 P609 | `c3c739d3daef871a09612b6b4a044595d4c5f235` | `ef2b7cabf290b822571fabd73bbd7dee116295f6` | `codex/returns/businesses-1-15.md` | `0aaad03a747fb946614018b8354c3eb69b1bea0f` |
| 事業16–50 P610相当 | `84113584d4edb934e8eb922e7e1e76cddb58595e` | `92654e4b5568ab24c303f13f6b64d4135d9e3626` | `codex/returns/businesses-16-50.md` | `a321a70947bfc20921e2501d4659544946638ed5` |
| 事業51–100代替 P655相当 | `3644b0b94ebf0031834b2174c321f5866b1e446e` | `3a54d5697b18b11c0c90a9e312475b034aebbaf0` | `codex/returns/businesses-51-100.md` | `ba0d0058a79db9eb8492a1706d5ffa38a2351d9c` |
| 商業 P600 | `c3e0e87b156b40df6051c7c5d89e2533529eba03` | `fc883be19902fa7794601364e977e8da9ddc8893` | `codex/returns/commercial.md` | `d59d15a7f15b907920d2ce545633ea6941dc7797` |
| CORE P622 | `0ef4b59e41859f3c85cd560c3168756861db70fb` | `f0d15acb8f618cf0664aa1b51e365d229c1e3f52` | `codex/returns/core.md` | `f48628e2157ed9548a262a52bbd64c05439ecd4e` |

### 本文が報告する状態（新しい実業証跡とは扱わない）

- HQ P599は巡回591のBuild Git記録との照合を記す。取引原票・実売上の独立証拠ではない。
- 事業1–15 P609は技術候補の受入記載を扱うが、B04承認、価格・権利・保管責任者等の原票はNot retrieved/UNKNOWN。外部送信なし。
- 事業16–50 P610相当はv76の匿名・非本番QAを扱う。承認済B20 key、custodian、canonical locator、B20 crosswalk、U1/U2原本・receipt、同一ID着金証跡はNot retrieved/UNKNOWN。P603の完了時刻/Workedの独立記録も未取得。
- 事業51–100代替P655相当はgoal-reset/42原本、14原票、6対象への割当、現任者台帳が未取得。実宛先確定0/6との記載は通常レーンの受領証明に置き換えない。
- 商業P600はP386対象一覧、対象別原票、権限、公式照合event/最新日、同一取引IDの受注から入金までの証跡がNot retrieved/UNKNOWN。取引数もUNKNOWNで、ゼロとは推定しない。
- CORE P622はWindows原票30/30、群1–11がNot retrieved、完了receipt 0件と記録。「2取得」「5群」の出所/対象群はUNKNOWN、CMD1020はBLOCKED。

これらは返却文書の内容照合であり、売上、権限、原票、receipt/QA、実行、入金、本人労力の独立証跡を新たに取得したものではない。

## B51元タスク独立read log

今回のリポジトリ内確認で元タスク本文または独立read logは取得できなかった。既存記録には本部側の「2026-12-05 23:37/P504まで読めた」という申告と、構築側の `Domain forbidden` 観測があるが、元画面の独立ログはなく観測差を解消できない。最新活動や読了範囲を推測で補わず、Not retrieved / UNKNOWNとして維持する。

## 読了後のref移動

作業開始時の6レーン先端を本文照合した後の再測定では、HQが `a1b59dad26d739b4c0bd332efceb4f80d1770b26`、事業51–100代替が `c01589628846ab2b79dc1005db497b8905308d66` に進んでいた。これらはSHAのみ記録し、本文未読・未検証として分離する。残るB1–15 `c3c739d3daef871a09612b6b4a044595d4c5f235`、B16–50 `84113584d4edb934e8eb922e7e1e76cddb58595e`、商業 `c3e0e87b156b40df6051c7c5d89e2533529eba03`、CORE `0ef4b59e41859f3c85cd560c3168756861db70fb` はこの再測定時に開始値から不変だった。後着2件の本文はこの巡回で読んでいない。

## 維持状態・残件

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典を得ておらず未解決のまま。B51独立read log、P603時刻の独立記録、各レーンの一次原票・権限・receipt/QA、同一取引IDの受注から着金までの証跡、本人労力記録もNot retrieved/UNKNOWN。

**やりのこしたことは？（巡回593）**

- HQ `a1b59dad26d739b4c0bd332efceb4f80d1770b26` とB51代替 `c01589628846ab2b79dc1005db497b8905308d66` の本文・parent・path/blob照合。
- B51元タスクの独立read logを取得し、2026-12-05/P504読了申告と `Domain forbidden` 観測差を解消する。
- P210 cutoff不一致、Clarify項目4、P603時刻/Worked差の訂正原典または独立記録を取得する。
- 各レーン一次原票・権限・receipt/QA、同一取引IDの売上・着金証跡、本人労力ログを取得する。

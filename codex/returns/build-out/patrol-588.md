# 巡回588 — 635分の返却照合とP603時刻差

## 前回本文・開始時先端

巡回587の `codex/returns/build-out/patrol-587.md` を実読した。報告Build先端 `17298ac51caf437182c2e768aea7b34d42b7b3cf` は開始時の `git ls-remote` 値およびfetch後HEADと一致した。Git identityは `LPアトリエハマ <lpatorieham@gmail.com>`。

今回引き継いだ指定6 SHA（HQ `0ae039344a0ccc79e6135f19079c2955262424c5`、1–15 `3b3a354e76e6f641b78afab66a6f7614be664917`、16–50 `94e6874cdfe96a67714f9803b623b3d7319e6a99`、B51代替 `6bd0d49c9a3dd21e814458f73b24dc11163e4220`、商業 `cdf0a294512292a8e5c3734eb32f65f68fa15c0b`、CORE `e1184f0923a06b8746ad1612bf411d834a13b2aa`）を照合対象として保持した。

実測した最初のlane先端は、HQ `d1ab5b2f9762ab2d433a82fe9dcd281d49e03e5`、1–15 `2ef21c5d97c1e4a0cff3408281b213d13471804c`、16–50 `1785ab71751fef99c91b00354652dbc30d5da174`、B51代替 `4d50e7537ee288156d9dd6f2d17d043d7efa6143`、商業 `629ea23ee543eb485a2e3e8038631ef3c10c92f9`、CORE `e1184f0923a06b8746ad1612bf411d834a13b2aa`。Buildは前回SHAと一致。main `a1644a1d8de6782ea75cea07f8a26602598bc80d`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。refを測定後にfetchした。

## 返却本文・Git object照合

指定6 commitと、開始時に既に存在した後続5 commitを本文・parent・変更path・blobで確認し、raw commitと変更blobを再hashした。すべて表示SHAと再hashが一致した。指定SHAから開始時最新SHAへの親関係も連続している。

| lane | 指定SHA・巡回 | 開始時最新SHA・巡回 | parent | 変更path | blob（再hash一致） |
|---|---|---|---|---|---|
| HQ | `0ae039344a0ccc79e6135f19079c2955262424c5` P594 | `d1ab5b2f9762ab2d433a82fe9dcd281d49e03e5` P595 | `247fbe042dc9d76354644d03816d6b1d8048c2ba` / P595 parent `0ae039344a0ccc79e6135f19079c2955262424c5` | `codex/returns/hq.md` | `64c60e585b14fe848289a238b3c80bce3f844fc8` / `64e50718b07fc9d1867eacb1e5647119f8436aea` |
| 事業1–15 | `3b3a354e76e6f641b78afab66a6f7614be664917` P604 | `2ef21c5d97c1e4a0cff3408281b213d13471804c` P605 | `7c97ba75abd3dbfedb1ddfa3b261ca1c227e79ed` / P605 parent `3b3a354e76e6f641b78afab66a6f7614be664917` | `codex/returns/businesses-1-15.md` | `dec229b4bea3f5f2aa877da203ba126496b1d95c` / `1aa3f94b1b3d921ea3b52479fb4a0e51d754d947` |
| 事業16–50 | `94e6874cdfe96a67714f9803b623b3d7319e6a99` P605相当 | `1785ab71751fef99c91b00354652dbc30d5da174` P606相当 | `88120b2eccb79ec1a505891805aabda88a0d9e12` / P606 parent `94e6874cdfe96a67714f9803b623b3d7319e6a99` | `codex/returns/businesses-16-50.md` | `7e6433a5a7cd4d8b244a695653984e31c46333a3` / `aa9c0b8b6b325f25796b40af578519d9f5596a63` |
| 事業51–100代替 | `6bd0d49c9a3dd21e814458f73b24dc11163e4220` P650相当 | `4d50e7537ee288156d9dd6f2d17d043d7efa6143` P651相当 | `d59a618c34f388cd5fb02cc7a3e56cbacb70cff0` / P651 parent `6bd0d49c9a3dd21e814458f73b24dc11163e4220` | `codex/returns/businesses-51-100.md` | `b65fc9ef6df64d74addb888fa0fa377b62e5a57a` / `7eddc083eb228970fbf959aae23e305106a20876` |
| 商業 | `cdf0a294512292a8e5c3734eb32f65f68fa15c0b` P595 | `629ea23ee543eb485a2e3e8038631ef3c10c92f9` P596 | `92c5129c0f5c09e89d47d8edc472e2d2fa6b7072` / P596 parent `cdf0a294512292a8e5c3734eb32f65f68fa15c0b` | `codex/returns/commercial.md` | `6692d666f6f809dc067f88007a6a00c525b787c8` / `a88b5f44ee9be88d92bfb6dc44757cf449fe81cf` |
| CORE | `e1184f0923a06b8746ad1612bf411d834a13b2aa` P617 | 同左 | `62dc326761c096822798f6171aa39c4ecab24131` | `codex/returns/core.md` | `7a64b08d3172255bb1b2b53a01ab121f4aec05fc` |

## 内容・証拠の状態

- **HQ P594/P595:** P594の独立照合対象はBuild P586のGit記録。P595はBuild P587記録を独立照合したとするが、いずれも業務原票・売上の独立証明ではない。
- **事業1–15 P604/P605:** ¥980資料は確認済みでも、¥30,000/¥50,000の個別価格承認、現任責任者、owner/claim・編集権限receipt等は未取得/UNKNOWN。P605は接続資料で見つかった横断indexの記載を更新したが、正式決裁原票の代替ではない。外部照会は未送信。
- **事業16–50 P605/P606:** B20 custodian、canonical locator/key、U1/U2原票・権限・receipt、入金証跡はNot retrieved/UNKNOWN。P606はP603時刻差について独立実行ログを再探索したが、確認可能な作業ツリー・返却記録では別ログを得ていない。
- **B51代替 P650/P651:** `goal-reset/42`承認本文、原票14件、6本への割当、現任者台帳はNot retrieved。実宛先0/6はUNKNOWNであり、通常B51の証拠とは扱わない。
- **商業 P595/P596:** P386承認対象一覧、対象別原票・正規locator、権限、公式照合event/最新日、同一IDの受注から入金までの証跡はNot retrieved/UNKNOWN。進行中取引はUNKNOWN（0件を意味しない）。
- **CORE P617:** 参照台帳ではWindows原票30/30行、群1–11すべてNot retrieved、記入済receipt 0件。「取得済み2」「取得5群」の出所・対象群を示す一次証跡は未取得。CMD1020はBLOCKED維持。

このGit照合は業務原票、権限、receipt、QA、売上、同一取引IDの入金または本人労力の独立証拠を追加しない。安定日数・収益達成を計上しない。

## P603相当の完了時刻差

P605/P606は、P603表示として伝えられた `2026-12-07 12:00:08 JST` / Worked `5m 12s` と、P603返却末尾の `11:40 JST頃` / Worked未計測を別の報告値として記録する。P603 commit時刻 `11:59:50 JST` はGit commitイベントであり、タスク完了時刻やWorkedの独立証拠ではない。P606の再探索では、アクセス可能な `/workspace` のリポジトリ・返却記録に別のタスク実行ログは見つからなかった。今回のrepo検索でも該当箇所は過去の巡回記録のみ。画面値は提示値として保持し、どちらかへ推測で統一しない。独立完了時刻・Worked記録はNot retrieved、差は未解決。

## 読了後の先端・未解決事項

開始時の6 lane先端（上表の開始時最新SHA）を読了後に再度 `git ls-remote` で測定したところ、6件とも同じSHAで、読了後の追加前進はなかった。未読・未検証の新refは今回の最終測定では確認されていない。

P210 cutoff表不一致、Clarify項目4、B51元タスク画面の独立観測差（申告は2026-12-05 23:37/P504まで、過去の構築観測はDomain forbidden）、P603の独立完了記録、各レーンの業務原票・権限・receipt/QA、同一取引IDの入金、本人労力10–15%の記録は未解決またはNot retrieved。STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。未取得を推測で補っていない。

**やりのこしたことは？（巡回588）**

- P603時刻/Workedの独立実行記録を取得し、画面表示報告との観測差を解消する。
- P210 cutoff不一致の訂正原典、Clarify項目4の訂正回答を取得する。
- B51元タスクの再現可能な画面/read logを取得し、Domain forbiddenとの観測差を解消する。
- B04、B20、B51通常/代替、商業P386、COREの原票・権限・receipt/QAを取得する。
- 同一取引IDの受注・納品・請求・実入金証跡と本人労力ログを取得する。

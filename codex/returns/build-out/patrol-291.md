# 巡回291 集約（2026-12-04 JST）

## 前回完了・開始時先端

巡回290の完了本文 `codex/returns/build-out/patrol-290.md`（blob `152ef681b43261c81f1eccc9494780beb11b1f55`）を実読した。報告SHA `6c56fd7c5c57b344f3d70de0c9a990e155f8a802` と、開始時に`git ls-remote`で測定した`codex/build-out`先端は一致。前回commit parentは巡回289 `efc693d11bd7ec8d73583c3c5e22516c56bd72f3`、identityは`LPアトリエハマ <lpatorieham@gmail.com>`。巡回290本文の残件を引き継いだ。巡回290完了本文は集約作業の報告で、強化14対象を主体とする作業ではないという確認も引き継ぐ。

## 開始時に測定・fetchした返却cutoff

開始時の`git ls-remote --heads origin`で実測した先端をfetchし、commit/parent、対象path/blob、本文を照合した。以下のGit文書確認は、別画面の完了状態、業務原票、受入・QAの独立確認と区別する。

| lane / cutoff | commit / parent | 実読path — blob | 記録した範囲 |
|---|---|---|---|
| Build P290（開始先端） | `6c56fd7c5c57b344f3d70de0c9a990e155f8a802` / `efc693d11bd7ec8d73583c3c5e22516c56bd72f3` | `codex/returns/build-out/patrol-290.md` — `152ef681b43261c81f1eccc9494780beb11b1f55` | 前回完了報告SHA・開始先端一致。 |
| HQ P296 | `8c8f21a6cfa3bd25a8bea2f8b54cc076ba1b21b6` / P295 `b7d17ba1496f7db7a2e98f595de3e849fe011c0c` | `codex/returns/hq.md` — `e4c6e01adff7c728e7521657e1252f3998c1fe1b` | P296検証本文を実読。後着HQ P297は別cutoff。 |
| 事業1–15 P310 | `1911cb7edcf712d06751672b6fba8031952aa569` / P309 `e743ebb99eb1df8d7d2e477c16494615b727147c` | `codex/returns/businesses-1-15.md` — `1a2b8d27e3ed83678329de23d51a5c4b9da46349` | 本部提示の完了時刻13:22:17とGit commit時刻13:22:11+09:00を区別して記録。P310本文はP309参照・P291 CORE収載の未確認・B04/B06/item08等の原票未取得を記載。 |
| 事業16–50 P308 | `b26c24f5d8b13e7ebf39ca82e050d399d6a27956` / P307 `c8eb7b53b8a6a533e3975812c1cead94270d044c` | `codex/returns/businesses-16-50.md` — `f632424ad58c92973b10e9df2218d300be1c7fca` | P307照合と6社対応・owner/claim等の継続未取得を実読。 |
| 事業51–100代替 P346相当 | `2e59fdeb8cde82b0fa4a30cd3608c28e0798ffb7` / P345 `41a212d28f37abc93e0b5dd1ed7cd5d7354bd5da` | `codex/returns/businesses-51-100-alt.md` — `d15567126b8e3a34cd212ce4835d36bb9d520ed6` | P346要旨を実読。通常laneの返却・業務原票には代用しない。通常path `businesses-51-100.md` はblob `88e54edfef2845a68937cdfed037e07e70a2d5c9`のまま。 |
| 商業P309 | `f37bf9191e40fb63e084f5c706b25453c5a2307b` / P308 `01d1cb14c3ff34304a20eda1fac30f8779e3c8d6` | `codex/returns/commercial-execution.md` — `602f1d38c1c293a18069209a1518100e26491192`; `codex/returns/commercial-owner-handoff.md` — `dd94ffa8eb81d24e130f473a583f33cedb46bf11`; `divisions/commercial-execution.md` — `3bba4dc8b7cf856ce4d3bf2ebbabad795ca6441f` | 3文書のP309差分を実読。限定Drive検索で正規tracker・custodian・公式日付field/audit原票を特定できず、公式照合日は未取得。 |
| CORE P318 | `632b78ba64adf80e6ba5509b73fa49905d184644` / P317 `e5af6db58cc869c239b48f55d1ecf6e533392240` | `codex/returns/core.md` — `dd0e8ccea3c135c22497a659d8e608410541e0c0` | P317照合・checklistクロスウォーク、Windows/CMD1020・job証跡の未取得を実読。後着CORE P319は別cutoff。 |
| Clarify | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 既知ref/blob不変。項目4の訂正commit/private全ref inventoryは未取得。 |
| feat基準 | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | `acceptance/checklist-20.md` — `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e`（CORE文書の記録を照合） | 固定基準refとして識別。20項目のstatus変更は行わない。 |

## P310の収載確認

巡回290のBuild commitは13:19:32+09:00、事業1–15 P310 commitは13:22:11+09:00（本部報告の完了時刻は13:22:17）。したがってP310は巡回290の開始cutoffにも、そのBuild本文にも含まれていない。今回P310の本文・parent・blobを実読し、巡回291のcutoffとして新規登録した。

作業中後着のHQ P297とCORE P319も別cutoffとしてfetch・実読した。両本文にP310の完全SHA `1911cb7edcf712d06751672b6fba8031952aa569`、parent P309 `e743ebb99eb1df8d7d2e477c16494615b727147c`、path、blob `1a2b8d27e3ed83678329de23d51a5c4b9da46349`の組がある。これは後続のHQ/CORE Git文書上でP310を収載した確認であり、B04/B06等の業務原票受領・QAや売上の確認ではない。CORE P319本文のP310/P317/P318照合も文書参照の範囲に留める。

## 作業中後着cutoff

初回測定後の再`git ls-remote`でHQ・COREが前進していたため、fetchして別cutoffで記録した。

| lane / 後着cutoff | commit / parent | 実読path — blob | 確認内容 |
|---|---|---|---|
| HQ P297 | `b69b6231747d71138a6947e9e85dc1022c7ee8b0` / P296 `8c8f21a6cfa3bd25a8bea2f8b54cc076ba1b21b6` | `codex/returns/hq.md` — `8bfb9877cbb52a577cc83d978a64fd7d9f12c003` | P297本文を実読。表はP310・B51代替P346を記載し、Build P290ほかの時点差・未取得を区別。P210/Clarify訂正原典は未解消。 |
| CORE P319 | `04c54514731df020eda08cc812a08bd00438fd14` / P318 `632b78ba64adf80e6ba5509b73fa49905d184644` | `codex/returns/core.md` — `2e6f9949e5ae0e6c93ef1d58e7fe07cce7f5d988` | P318照合とP310参照、20項目status/Windows/CMD1020/job証跡を実読。新しい業務原票・受領証跡は確認できない。 |

最終再測定でこれらの先端と他の対象refは変わっていない。Build P290はP310より前のcutoffとして保持し、後着P297/P319による参照を遡及収載とは扱わない。

## 未取得・未解消（巡回290から継続）

- P210等の訂正原典・権威ある時点記録、P210/既知のparent/blob/番号/SHA参照差を解く作成元証跡。
- Clarify項目4の訂正commitとprivate全ref inventory。
- 各部門の現owner/claim、個別業務原票、receipt/QA。B51通常laneの正規ref・現行本文・完了証跡。
- Windows原票11群とCMD1020のissuer ACK・実行・receiver証跡。CMD1020は`BLOCKED`維持。
- 既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合・7日連続安定記録。
- 商業trackerの正規所在・custodian・公式照合日field・audit原票。
- 事業16–50 P307、事業51–100代替P344/P345の独立したタスク完了状態。P310は本部提示の完了時刻とGit本文を照合したが、業務原票や各事業の受入証拠は未取得。

公開Gitのcommit/parent/path/blob/本文照合だけを行い、未取得原票・private refを推測で補っていない。20項目の判定・PASS変更なし。STOP・HOLD50維持。対外送信・応募・投稿・納品なし。job・モデル・設定変更なし。

**やりのこしたことは？（巡回291）** P210・参照差の訂正原典、Clarify #4/private全ref、各部門owner/claim・原票・receipt/QA、B51通常lane、Windows/CMD1020証跡、7 job証跡と7日安定、商業tracker正規情報を取得・照合する。事業16–50 P307およびB51代替P344/P345のタスク完了状態も独立確認する。


## さらに作業中に到着 — 事業16–50 P309

再`git ls-remote`後に事業16–50がP308からP309へ進んでいたため、fetchし返却追記を実読した。commit `6139f229317af2a79f95b57272964f604d1132df`、parent P308 `b26c24f5d8b13e7ebf39ca82e050d399d6a27956`、`codex/returns/businesses-16-50.md` blob `c81fe0111b9312349c0c91903abb679299b5b9a9`。本文はP307の完全tupleをHQ P297、B1 P310、Commercial P309、CORE P319の各文書に確認し、Build P290・B51代替P346では確認できなかったと記録。P307の完了画面はHQ本文も未確認としており、Git参照の集約と独立した業務完了確認を分ける。P289の6社一覧・現行原票等は依然未取得。

P310・P311後着cutoffを追加し、P307の後続収載範囲を補記した。その他refの先端は最後の再測定で不変。

# 巡回566 — 565以降のレーン返却照合

記録日：2026-12-07 JST

## 前回完了本文と開始時先端

巡回565完了本文 `codex/returns/build-out/patrol-565.md` を実読した。報告Build SHA `37a006056e85daa2d05abd183d3f7fb964a2b7cf` は、開始時 `git ls-remote origin refs/heads/codex/build-out` 実測値と40桁一致した。Git identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定した。開始前のBuild作業木はclean。

開始時に実測した値：

| ref | SHA |
|---|---|
| `codex/build-out` | `37a006056e85daa2d05abd183d3f7fb964a2b7cf` |
| `codex/hq-return` | `0bda0b16bbb40930286c4766c8644cfbcc509563` |
| `codex/businesses-1-15-return` | `b9f956fddc5d068a49536732d7e8c18f9367d737` |
| `codex/businesses-16-50-return` | `901cf3c864dd4d006c1a93493cde91bde786e750` |
| `codex/businesses-51-100-return` | `a3afda02b191ba5676c50d09b17730f1ae7d33ff` |
| `codex/commercial-return` | `2fadec97d34b0950485b0d65867888a23b7aa816` |
| `codex/core-return` | `b69dfbf91168903402070ab101f006b86e8af36c` |
| `feat/initial-handover-index` | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` |

FetchのタイミングでHQが `5f0207e97e4bdafc6873f9e3b62b5dc39cac564e`、B51代替が `e45a75765eb08dcbdb5c758d4da6be487dcf900f` に進んでいた。さらに本文照合中の再測定とfetchでB1–15が `cffda6df406cdd22fe667c4a115c08199f53d792`、B16–50が `0b96e85195928dea6d2dbe97746766cefa627b46`、COREが `b1c528cf1a6210834415bfe5dfda243f4cfb15c7`、商業が `c6b56f6a6b613a3d31b807d557d52faef9e973be` に進んだため、各開始時SHAに加えてこの後続本文も確認した。最終読了後の `git ls-remote` は下表の最新先端と一致し、以後の追加前進は観測されなかった。

## 本文・commit parent・path/blob・再hash

各返却本文を読んだ。commit objectを `git cat-file commit | git hash-object -t commit --stdin` で再hashしSHAと一致、変更pathのtree blobと同blob内容の再hashも一致した。

| レーン／報告 | commit — parent | 変更path — tree blob = 内容再hash | 結果 |
|---|---|---|---|
| HQ P572 | `0bda0b16bbb40930286c4766c8644cfbcc509563` — `592eaed9d6e21a135917729b1f7cb64a0c3474fe` | `codex/returns/hq.md` — `96e425fb1a7b2c965e542e2e6b85f5bac62ca286` | 一致 |
| HQ P573（後続） | `5f0207e97e4bdafc6873f9e3b62b5dc39cac564e` — `0bda0b16bbb40930286c4766c8644cfbcc509563` | `codex/returns/hq.md` — `84dd0ae6075e9ebadc49538d86a94bcfb7ac5660` | 一致 |
| 事業1–15 P582 | `b9f956fddc5d068a49536732d7e8c18f9367d737` — `ae1e789bfe09980f18d137788e5a5aaf3a77c4d2` | `codex/returns/businesses-1-15.md` — `c3c7c705150df457708b75594c05d135e6833578` | 一致 |
| 事業1–15 P583（後続） | `cffda6df406cdd22fe667c4a115c08199f53d792` — `b9f956fddc5d068a49536732d7e8c18f9367d737` | `codex/returns/businesses-1-15.md` — `2b06bf9fef0176e6f1520cc8a5c13300874bd475` | 一致 |
| 事業16–50 P583相当 | `901cf3c864dd4d006c1a93493cde91bde786e750` — `4f428c64eea7c3afbcd853bd49791943036f5b1d` | `codex/returns/businesses-16-50.md` — `430b8992a95ddbc27ae82fe548e685e88c631379` | 一致 |
| 事業16–50 P584（後続） | `0b96e85195928dea6d2dbe97746766cefa627b46` — `901cf3c864dd4d006c1a93493cde91bde786e750` | `codex/returns/businesses-16-50.md` — `8973b75d1d6bfcd87b76daaa5e43cff4c903a2b0` | 一致 |
| 事業51–100代替 P628相当 | `a3afda02b191ba5676c50d09b17730f1ae7d33ff` — `8fd405bfc4b4ccd51214de2008b6602f3f2dd34a` | `codex/returns/businesses-51-100.md` — `d0a7427b67315bc61018cef448d3f3311768f9ca` | 一致 |
| 事業51–100代替 P629相当（後続） | `e45a75765eb08dcbdb5c758d4da6be487dcf900f` — `a3afda02b191ba5676c50d09b17730f1ae7d33ff` | `codex/returns/businesses-51-100.md` — `a6c53c75e201f3f391726314f196f739b5808d93` | 一致 |
| 商業 P573 | `2fadec97d34b0950485b0d65867888a23b7aa816` — `9de0ce10003249aafdccad482af3d656aa8d9d38` | `codex/returns/commercial.md` — `213ca5c9d52491c67ba55a7ef7cd7dfd72262544` | 一致 |
| 商業 P574（後続） | `c6b56f6a6b613a3d31b807d557d52faef9e973be` — `2fadec97d34b0950485b0d65867888a23b7aa816` | `codex/returns/commercial.md` — `5e3865cbb00b44e1dddb54cc8156dbbd79b11182` | 一致 |
| CORE P595 | `b69dfbf91168903402070ab101f006b86e8af36c` — `6c722e33e8983ee07cc379dd7e8ad2aedecf4618` | `codex/returns/core.md` — `04fb6587abe71039ce555dbea4fd7f5ded7b1141` | 一致 |
| CORE P596（後続） | `b1c528cf1a6210834415bfe5dfda243f4cfb15c7` — `b69dfbf91168903402070ab101f006b86e8af36c` | `codex/returns/core.md` — `48514e996803ad9bb53892aaad1d969f1c2a4bb1` | 一致 |

### 内容の要点と証拠境界

- **HQ P572/P573：** P572はBuild P564とB51代替P627相当の照合、P573はBuild P565およびB51代替P628相当の照合を記録。B51承認済み原文・14件明細/割当・現任者台帳・実宛先と、元タスク/着信画面は未取得としている。
- **事業1–15 P582/P583：** B04価格承認票、現任商品責任者・価格承認者、owner/claim/edit権限receiptと提示担当者は未取得。P466完全SHAのHQ直接receiptも未確認。検索に返ったマスター類や候補Drive folderは決裁原票ではなく、folder全件走査も未実施。
- **事業16–50 P583/P584相当：** v42候補の入力検収は352–370行の欠測19件（18件は数値0、1件は型不一致）とclaim未取得・本番書込みなしを記録。該当範囲・Drive revisionは候補資料の確認に限られる。custodian/権限、canonical正本/cutoff、B20 stable key、U1/U2の定義・原票・担当・receiptは未取得。
- **事業51–100代替 P628/P629相当：** 承認済みgoal-reset/42、14件の明細・6本への割当、現任者台帳は未取得、6候補の実宛先は未確定。元タスク本文・着信画面も確認されていない。今回解消したのは返却ブランチ文書のGit照合のみ。
- **商業 P573/P574：** P386承認済み一覧、原票対応、owner/権限、公式照合event、tracker状態/件数は未取得。進行中取引は0件ではなく`UNKNOWN`、P386未検証、照会文未送信。P574は原典の提示役割・閉鎖条件を具体化したが、新たな業務原票は未取得。
- **CORE P595/P596：** goal-reset/34とcustodianは未取得/UNKNOWN。Windows原票11群30項目は30/30 `not retrieved`、受領receiptは0。「取得5群」との差は未解決で、CMD1020はBLOCKED。

これらは返却文書・Git objectの照合であり、独立業務原票、権限、receipt/QA、画面の独立確認、同一取引IDの実入金、本人労力10–15%の証跡ではない。未取得情報を補完・推定せず、判定変更・PASS格上げもしていない。

## 元タスク画面の再読可否と主張差

巡回565の既存記録は、共有Chrome/CDPにタブがなくB51元タスク画面を未取得としている。本巡回の画面再確認でもブラウザーのタブ一覧は空で、画面を開けなかった。一方、今回の指示にある本部/HQ実読の「元タスクは開いて読めているが、最新範囲は2026-12-05まで」という報告は、別の読取主体・時点についての申告として記録する。今回取得できた返却本文（HQ P572/P573、B51代替P628/P629相当）も元タスク画面を独立確認したとは述べていない。読取ログ・画面本文・時刻/範囲を結ぶ共有可能な証跡がないため、両記載は**今回も未照合・未解消**。本部の申告を否定せず、共有ブラウザーでの未取得を維持し、12/05以降の最新範囲は未確認とする。

## 維持事項と残件

HAMMY-MONEY-001のゴール（1事業で月5万円から月20万円の証跡付き入金、本人労力10–15%）を目標として維持。今回のGit文書確認を収益・入金・工程労力・安定稼働実績に算入しない。STOP・HOLD50維持（B04限定部分解除の行使なし）。対外送信・応募・投稿・納品、定期ジョブの変更・新規作成・再有効化、mainへの直接push、判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典未取得のため未解決。

**やりのこしたことは？（巡回567）** 元タスク画面の共有可能な読取証跡と12/05以降の最新範囲を確認し、今回記録した主張差を照合すること。B04/B20/B51/P386/COREの未取得原票・権限・custodian・receipt/QA、P210とClarify項目4の訂正原典、同一取引IDで紐づく実入金と本人労力10–15%の証拠を取得すること。

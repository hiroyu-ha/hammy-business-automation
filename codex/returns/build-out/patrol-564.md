# 巡回564 — P563後の6レーン返却と分離ref照合

記録日：2026-12-07 JST

## 前回完了本文・開始時先端

`codex/returns/build-out/patrol-563.md` を実読した。巡回563の報告SHA `6c97422a48fe4eb5cce6d53c065057dad460c111` は、作業開始時 `git ls-remote origin refs/heads/codex/build-out` の実測値と40桁で一致した。先端を再測定した後にfetchし、作業ツリーがcleanであることを確認した。Git identityは `LPアトリエハマ <lpatorieham@gmail.com>` に設定。最初の新規commit前に `git log --show-signature` を確認し、直近commitのauthor/committerは指定identity、署名状態は `N`（暗号署名なし）だった。

開始時の `git ls-remote` 実測値：

| ref | SHA |
|---|---|
| `codex/build-out` | `6c97422a48fe4eb5cce6d53c065057dad460c111` |
| `codex/hq-return` | `592eaed9d6e21a135917729b1f7cb64a0c3474fe` |
| `codex/businesses-1-15-return` | `625992d017077acb78bc4e1ce399fe81837e6fde` |
| `codex/businesses-16-50-return` | `3676668402b50541de36a0aa12f616370ad42bf9` |
| `codex/businesses-51-100-return` | `8fd405bfc4b4ccd51214de2008b6602f3f2dd34a` |
| `codex/commercial-return` | `4f11d970659b37f0dfc3734b95015af7444eacdf` |
| `codex/core-return` | `2d4fcb508b1872f5ae4df2f89ee109a3c554de36` |

## 指定refの本文・parent・path/blob・再hash

各commit objectを `git cat-file` で再hashし、変更path、tree内blobと `git hash-object --stdin` による本文再hashを照合した。全て一致した。各laneの返却ファイルを実読し、該当する巡回節を確認した。

| lane / report | commit — parent | subject | path — blob = content rehash |
|---|---|---|---|
| HQ / P570 | `dbd5ea2510d7b8d15c908e291d0167a0e8c7a703` — `3396d3246d96516dcd2445e30c0fd70b2e9f4abc` | `Record patrol 570 independent verification` | `codex/returns/hq.md` — `a2fe5c78f21817b518c2d9d1ed21ab9e9bfd9e4b` |
| B1–15 / P580 | `625992d017077acb78bc4e1ce399fe81837e6fde` — `ee9ca663bed6556cb97ab761416bae575eeefca1` | `Record patrol 580 B04 and P466 source rechecks` | `codex/returns/businesses-1-15.md` — `cfa2e9a6fb0f4c47369845586e1874c793acd519` |
| B16–50 / P581相当 | `3676668402b50541de36a0aa12f616370ad42bf9` — `b4a50fb0d9d2d9fc8604509186f049f62642b6b1` | `Record patrol 581 B20 source range verification` | `codex/returns/businesses-16-50.md` — `32e5182d88019afdaca27db1cad0a0316321213d` |
| B51–100代替 / P626相当 | `ceb6f9e9a484fbb07443dc08869f848252fdb251` — `f84f7fb72bbcde3d0a0adfeee72d91a58ce7c051` | `Record patrol 626 evidence status and return cross-check` | `codex/returns/businesses-51-100.md` — `683e62c4ed613f24cbd4bea15e3862ea475bab2e` |
| Commercial / P571 | `4f11d970659b37f0dfc3734b95015af7444eacdf` — `2c24790a32659c3421502fd191d7727b09d07e17` | `Record patrol 571 P386 transaction evidence status` | `codex/returns/commercial.md` — `15ffa38d0d60ca1a5b46039f8935b1f9659f8477` |
| CORE / P593 | `2d4fcb508b1872f5ae4df2f89ee109a3c554de36` — `b3d8b339ade85a57d61ab9a74ae56cec76b10a0b` | `Record patrol 593 original intake status` | `codex/returns/core.md` — `00d5e7eac7b7916134faddcb757820ce8401b0c4` |

### 指定時点より新しいHQ・B51代替の到着分

開始時に測ったHQ先端 `592eaed9d6e21a135917729b1f7cb64a0c3474fe` は指定P570の子commitで、P571節を追加していた。B51代替先端 `8fd405bfc4b4ccd51214de2008b6602f3f2dd34a` は指定P626相当の子commitで、P627相当節を追加していた。両方の後続本文も今回実読・照合した。

| lane / report | commit — parent | subject | path — blob = content rehash |
|---|---|---|---|
| HQ / P571 | `592eaed9d6e21a135917729b1f7cb64a0c3474fe` — `dbd5ea2510d7b8d15c908e291d0167a0e8c7a703` | `Record patrol 571 independent verification` | `codex/returns/hq.md` — `87364c2a67d948a9fb32e0acd8f400500f15ec69` |
| B51–100代替 / P627相当 | `8fd405bfc4b4ccd51214de2008b6602f3f2dd34a` — `ceb6f9e9a484fbb07443dc08869f848252fdb251` | `Record patrol 627 approval and custodian evidence status` | `codex/returns/businesses-51-100.md` — `a49c59dd17fb7d7a37340e6622948fbe6711351b` |

このため、563でSHA-only・本文未読として分離されていたHQ `dbd5ea…`、B16 `367666…`、B51代替 `ceb6f9…`、Commercial `4f11d9…` の4件は、Git返却本文・commit/parent/path/blob照合の範囲で解消した。HQ/B51の指定SHA以降の一段分も開始時cutoffとして読了・照合済み。

## 本文所見と未取得事項

- **HQ P570/P571:** 巡回563や各返却のGit照合を記録。P466完全SHAのHQ直接確認receiptと記録担当者は未取得。B04価格承認原票、現任責任者・承認者、page owner/claim receiptも未取得。Drive資料の既存記事や別サービスの比較記載を原票・入金証拠へ読み替えていない。
- **事業1–15 P580:** B04価格承認・現任owner・claim原票、P466のHQ直接確認receipt等を検索したが未取得。参考文書や価格比較は決裁原票ではない。画面自体の独立再読は今回もできていない。
- **事業16–50 P581:** HQ受入の行範囲とダッシュボード入力範囲を照合。B20安定キー、custodian任命/権限、canonical正本指定、U1/U2原票ID・担当・native export/receiptは `UNKNOWN / Not retrieved`。
- **事業51–100代替 P626/P627相当:** `goal-reset/42` 承認本文、14件明細・6本割当、現任者台帳は未取得。候補先の実宛先は `UNKNOWN`。元タスク本文と着信画面も未取得。
- **Commercial P571:** P386の承認済み対象一覧、各事業の原票対応、実担当者/権限、有効期間、公式照合event、正規trackerの取引有無・件数は未取得/UNKNOWN。未検索の範囲や0件不存在の断定はしていない。記載されたステージ済み履歴削除は変更していない。
- **CORE P593:** goal-reset/34正式原典とcustodianは未取得。Windows原票11群30項目、記入済receipt、「取得5群」の一次証跡はいずれも未取得。群7独立検証資料とgroup6 verifier/issuer証跡も不足し、CMD1020はBLOCKED維持。

HAMMY-MONEY-001の目標（対象1事業でまず月5万円、最終月20万円の証跡付き入金、本人労力10–15%）は維持。今回のGit返却照合は実入金、同一取引IDでの受注から入金までの証跡、本人労力の測定、job実行/receipt、独立QA、7日安定記録を示さず、目標達成や安定性へ算入しない。

## 元タスク画面の独立再読

B51–100元タスク画面の独立再読は**未解消 / Not retrieved**。共有ブラウザーの状態確認ではブラウザーは存在するがtabsは0件で、対象会話本文は画面に表示されなかった。返却Git本文の記述を元タスク画面の読了とは扱わない。

## 読了後の先端測定

本文読了後に `git ls-remote` を再測定。Build、HQ、B1–15、B16–50、B51代替、COREは開始時SHAと同じだった。Commercialは開始時に読んだP571 commit `4f11d970659b37f0dfc3734b95015af7444eacdf` から `9de0ce10003249aafdccad482af3d656aa8d9d38` へ前進していた。この後着SHAは今回の本文/object照合に含めず、SHA-only・本文未読・未検証として分離する。

## 維持・引継ぎ

STOP・HOLD50維持。B04限定部分解除の行使なし。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典未取得のため未解決。未取得事項を推測で補っていない。

**やりのこしたことは？（巡回564）** Commercial後着 `9de0ce10003249aafdccad482af3d656aa8d9d38` の本文・parent/path/blob照合。B51元タスク画面の独立再読。各laneの未取得原票・custodian/権限・receipt/QA、P210・Clarify項目4の訂正原典、同一取引ID入金と本人労力10–15%の証跡。「取得5群」と11群未取得の記載差の一次根拠。

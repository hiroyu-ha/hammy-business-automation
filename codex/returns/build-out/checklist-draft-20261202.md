# acceptance/checklist-20.md 項目別反映案（本部照合用）

- 対象チェックリスト: `feat/initial-handover-index@e9d285465edd0edfcb094a947046b0ca3486d224`, blob `d53ddff2e40158caaff766e5ad20af2839ba7462`。
- 作業ブランチ: `codex/build-out`。この案を作成した時点のHEAD: `9951df654a4185cf65c5d370323c9673f95d18f5`。
- `acceptance/checklist-20.md` 本体は編集していない。以下は適用前の提案であり、判定の適用はHQ照合待ち。
- GitHubの部門返却証拠は各行にbranch先端SHAを記載。Claude本部の実画面観測はCodexの直接観測ではなく、出典を併記。
- 既存STOPと研究部門HOLD50を維持。ジョブは変更していない。

## 20項目

| # | 現在の判定 | 変更後の提案 | 根拠（返却ファイル・コミットSHA／観測出典）と理由 |
|---|---|---|---|
| 01 | PASS (recorded in START_HERE) | PASSを維持 | 引継ぎ元 `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `START_HERE.md`。今回の部門返却は上位目標の原記録を変更する証拠ではない。 |
| 02 | PASS (workspace/repo facts recorded) | In progress | [FINAL-v2.md](FINAL-v2.md) の作業時点情報に対し、判定根拠の元記載は `feat@e9d285465edd0edfcb094a947046b0ca3486d224` の `acceptance/checklist-20.md` と `ledger/decisions.md`。現行ブランチの状態は確認できるが、既存のPASS記載はmain HEAD/a1644a1での確認であり、最新アクセス記録の再照合根拠が今回の部門返却にはない。チェックリスト提案 `checklist-proposal.md` もIn progress。 |
| 03 | PASS (64/64 blob match; 2 migration files) | PASSを維持 | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `manifest/fixed-tree-diff.md`。今回のACK返却は固定木比較を覆す差分を報告していない。 |
| 04 | In progress | In progressを維持 | [FINAL-v2.md](FINAL-v2.md)、`codex/sessions/registry.md` の6返却先端（HQ `d28a2c65a88ceae9a09994e50a82620f064cdf55`、1–15 `6d800451f3d0be2c4a68c9dc7515a1dbde009b9c`、16–50 `5f721630be9eedf216ea2bcb890f10d027e4cb2b`、51–100 `cb18fa395135cb4451ca48414da68938277dcc00`、商業 `5b4ee1ec6fca3623808a3d0aeaec77d89fa9c9c3`、CORE `bfcb014cc45afedd3ff94355e96ca028f47d1129`）および `feat@e9d285...`。関連repo/PR/tag/local未移行作業の全域調査は限定的なまま。 |
| 05 | Difference found | Difference foundを維持 | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `manifest/content-collation-20261201.md`、`manifest/collation-details-20261201.md`。6返却branchはACKの読了範囲を示すが、Drive原票の全行単位差分は埋めない。 |
| 06 | Not retrieved | Not retrievedを維持 | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `codex/returns/hq.md` 等。今回取得した返却にも44 GOAL / 89 WBSの全IDと現在進捗を照合した原票一式はない。 |
| 07 | Not retrieved | Not retrievedを維持 | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `divisions/` 5部門資料。今回の6部門ACK返却は101事業・共有資産の全件ギャップ/重複台帳ではない。 |
| 08 | Not retrieved | Not retrievedを維持 | 6返却branch先端（#04記載のSHA群）と `feat@e9d285465edd0edfcb094a947046b0ca3486d224` の部門資料。kickoff読了は各事業の最新進捗・確認日・原典・次アクションの現行一覧を証明しない。 |
| 09 | Not retrieved | In progress | 6返却branch先端（#04記載のSHA群）の各 `codex/returns/*.md` と、Claude本部実画面観測（2026-12-02 01:05–01:07 JST、後続のfetch/read指示は本部から伝達）。返却とACKから一部STOP/HOLD・旧状態を追跡できるため作業着手は確認できるが、履歴全体の原票網羅は未取得。 |
| 10 | Not retrieved | In progress | `codex/returns/hq.md` @ `d28a2c65a88ceae9a09994e50a82620f064cdf55`、1–15 @ `6d800451f3d0be2c4a68c9dc7515a1dbde009b9c`、16–50 @ `5f721630be9eedf216ea2bcb890f10d027e4cb2b`、51–100 @ `cb18fa395135cb4451ca48414da68938277dcc00`、商業 @ `5b4ee1ec6fca3623808a3d0aeaec77d89fa9c9c3`、CORE @ `bfcb014cc45afedd3ff94355e96ca028f47d1129`。加えてClaude本部実画面観測 2026-12-02 01:05–01:07 JST（全6本に最終メッセージ、稼働中なし。Codex側から会話本文は403で取得不可）。返却と観測の記録がある一方、旧チャット保管等は未取得。 |
| 11 | In progress | In progressを維持 | 5部門ページと6返却branch先端（#04記載SHA群）。読む範囲や一部STOP/HOLDは記録済みだが、現owner/claim・権限の正規原票が不足。 |
| 12 | Not retrieved | In progress | 6返却ファイル（#04記載の各branch先端SHA）。全6タスクのkickoff ACK範囲を登録簿に記録し、51–100には独立ACK節を確認。これはkickoff読了の限定証拠で、実行・結果回収・HQ受領は未証明。Claude本部実画面観測 2026-12-02 01:05–01:07 JSTは初回の限定ACK/拒否を示す履歴であり、後続ACKの根拠は各branch返却。 |
| 13 | Not retrieved | Not retrievedを維持 | 商業返却 `codex/commercial-return@5b4ee1ec6fca3623808a3d0aeaec77d89fa9c9c3` と `feat@e9d285465edd0edfcb094a947046b0ca3486d224` の `divisions/commercial-execution.md`。顧客連絡・受注・納品・精算の原記録を本返却で取得していない。 |
| 14 | Not retrieved | Not retrievedを維持 | CORE返却 `codex/core-return@bfcb014cc45afedd3ff94355e96ca028f47d1129`、`operations/windows-operator-pack.md`（`feat@e9d285465edd0edfcb094a947046b0ca3486d224`）。手順書/キットは実機原票ではない。 |
| 15 | Not retrieved | Not retrievedを維持 | CORE返却 @ `bfcb014cc45afedd3ff94355e96ca028f47d1129`、`operations/stability-ledger.md`。実機FLEET/IDLE/S01等の原票が未取得。 |
| 16 | Not retrieved | In progress | [stability-ledger.md](../../../operations/stability-ledger.md) と [jobs-dossier.md](jobs-dossier.md)。2026-12-02 02:28 JSTのID指定read-only peekで既存7 IDの状態・次回・最新runを再確認（6 enabled、1 disabled、各receipt unknown）。設定と監査履歴、配信receiptが不足。 |
| 17 | Not retrieved | In progress | `codex/sessions/registry.md` と `feat/initial-handover-index@8624e1d394d2a0ae8eceb2dacd6cad2a30a2b00e` の `codex/sessions/created-20261202.md`（タスク作成条件の記録）。Luna/GPT-6と最低エフォートの記録はあるが、速度設定・追加費用なしの条件は確認できない。 |
| 18 | Not retrieved | In progress | `codex/returns/build-out/round-trip-*.md`（`codex/build-out@9951df654a4185cf65c5d370323c9673f95d18f5`時点）にあるファイル単位の検証記録。限定範囲で索引・再読の作業はあるが、全5部門すべての必要な往復/復元範囲を満たした証拠はなく、特に1–15・実行環境の復旧は未立証。 |
| 19 | PASS with fixes applied | In progress（提案） | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `acceptance/tsukkomi-review-20261201.md` は旧PASS根拠、ただし [verification.md](verification.md) と部門返却6先端（#04記載SHA群）の今回照合結果は本部のチェックリスト案受入待ち。厳密な独立再検証・本部受入を含めた提案上はIn progressとする。既存PASSを維持する判定をHQが選ぶ場合は、評価対象を「既存reviewの指摘修正」へ限定した根拠の再確認が必要。 |
| 20 | In progress | In progressを維持 | `feat@e9d285465edd0edfcb094a947046b0ca3486d224`: `acceptance/checklist-20.md`、`ledger/decisions.md`、および本台帳・登録簿。レーン切替、7日記録、旧チャット保管、後継HQ受入は未取得。 |

## 未取得・判定上の注意

- 本体チェックリストは変更していない。HQは必要な行だけを確認して適用してください。
- 未取得のまま維持する原票: 現owner/claim、商業の最新照合日、Windows実機原票11件、7ジョブの配信receipt/監査履歴、7日安定証拠、各部門個別原票。
- 事業51–100のACKはkickoff読了の宣言であり、数秒でのタスク応答についてリポジトリ資料全件の再読を証明するものではありません。
- 変更しない項目は、直近の部門返却が当該基準を改善/反証する証拠を持たないため、元の判定を維持しています。
- 全ファイルの出典: GitHubの上記コミットSHAを参照。Drive原票のファイル名・版・更新日時は `manifest/drive-sources.md` に記録済みの範囲のみを指し、本案で新しいDrive内容を取得したとは扱いません。

## HQ反映の確認 — 2026-12-02 JST

GitHub `feat/initial-handover-index@fe5ba14f1178441a83f56d46c457271a40fcfeaa` の `acceptance/checklist-20.md` を実読し、本案の判定変更が反映されたことを確認しました。項目02・19はPASSからIn progress、09・10・12・16・17・18はNot retrievedからIn progress、他は変更なし、PASS格上げは0件です。上表は作成時点の現行判定と提案を残す履歴で、現在の本体判定はこのHQ反映記録が優先します。

# 統合返却 — build-out

## 記録範囲

- リポジトリ: `hiroyu-ha/hammy-business-automation`
- 作業ブランチ: `codex/build-out`
- このファイル作成直前に GitHub API で確認したブランチ先端: `c0b0f743bb952c98ec2b14781029e79e571b972f`
- 判断基準: `feat/initial-handover-index` の `START_HERE.md`（blob `d5bb37808c3749f357b6f23511830ee7f15c7ee6`）および同ブランチの BOOTSTRAP_V2 に関する記述。BOOTSTRAP_V2 原本は取得できず、内容を推測していない。
- 確認元コミット: `feat/initial-handover-index` `d056517533b0d6d04561c6f731d6b8bea7be0214`。優先読込資料は同コミット上の START_HERE、ledger、manifest一式、5部門ページ、Windows operator pack、acceptance資料、NEXT_ACTIONS、Codex README/requests。各成果物内にファイルごとのソース情報を記録。
- 過去のCodex照合: `codex/clarify-unknowns` `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`。4つの返却は、01 `7de2ef93f201f197e5e2778fbb2fa96b5338f559`、02 `5fdb5184cf707299728e1dd0c491df254c274f7a`、03 `e02a2d7d33849ec9a6a84441dc4bfaeee7191836`、04 `b3bd2e08367619e43e9f36cb759e918d2113ca7a`。
- 設定: この実行面ではモデル選択UI/APIがなく、Luna・低エフォート・標準速度を選択できなかった。モデル名やセッションIDは主張しない。

## 作成物

以下はこのブランチの追跡済み作成物。各ファイルに利用情報源、確認事項、未取得事項を記載している。

### セッション準備

- `codex/sessions/registry.md`
- `codex/sessions/kickoff-hq.md`
- `codex/sessions/kickoff-businesses-1-15.md`
- `codex/sessions/kickoff-businesses-16-50.md`
- `codex/sessions/kickoff-businesses-51-100.md`
- `codex/sessions/kickoff-commercial-execution.md`
- `codex/sessions/kickoff-core.md`

部門キックオフ6件を用意した。Codexタスク/セッションを作成するネイティブ機能がこの実行面にないため、セッションは6件とも未作成。実ID、タイトル、作成日時、キックオフ後ACKは未取得であり、創作していない。既存定期ジョブをセッションとして扱っていない。

### 部門引継ぎ

- `codex/returns/build-out/hq-handover.md`（HQおよび1〜15）
- `codex/returns/build-out/businesses-16-50-handover.md`
- `codex/returns/build-out/businesses-51-100-handover.md`
- `codex/returns/build-out/commercial-execution-handover.md`
- `codex/returns/build-out/core-handover.md`

証跡付き現状、確認可能な原票目録、未完了事項と情報源、再開手順、STOP/HOLDを整理した。Drive原本一式や実機原票は取得済みとはしていない。部門ごとの状態は「引継ぎ資料を構築。レーン移行は未確認」。

### ジョブ、Windows、商業参照、検収

- `codex/returns/build-out/jobs-dossier.md`: 7ジョブIDを使った状態・周期・最新run確認。現在の6有効/1無効（集中枠終了）というスナップショット、各結果、delivery receipt未確認、管理画面で必要な値を記録。新規作成・再有効化・変更なし。
- `codex/returns/build-out/windows-kit/`: 読み取り専用PowerShell回収スクリプト群、manifest雛形、運用者向け手順。実機上では実行していない。取得対象の実ファイルや自然2周期分の証跡は未収集。
- `codex/returns/build-out/commercial-reference-request.md`: 案件追跡表の参照名・所在と、照合日が読めないこと、商業担当への状態記入依頼。案件データは含めていない。
- `codex/returns/build-out/checklist-proposal.md`: 20項目の提案状態と証拠リンク。引継ぎブランチのチェックリスト自体は変更していない。
- `codex/returns/build-out/source-indexes/`: 部門資料のファイル索引。
- `codex/returns/build-out/round-trip-*.md` 5本: 各部門でGitHub上の入力ファイルを読み、索引を作成して再読し、件数とblob SHAを照合。件数はHQ 6/6、16–50 5/5、51–100 5/5、商業4/4、CORE 5/5、不一致0。これはファイル復元の往復であり、販売・本番運用テストではない。

### 安定稼働台帳

- `operations/stability-ledger.md`

7日様式を作成。0日目にはこの実行で取得したジョブ状態/runの範囲を記録し、将来日は空欄。取得応答に実行完了記録はあるが配送確認はunknown、重複の全件走査と復旧履歴の独立検証はできていない。7日安定を認定していない。

## 定期ジョブ確認の証拠

ジョブ個別のID・周期・最新run IDと結果要旨は `jobs-dossier.md` が正本。確認時の管理APIスナップショットは2026-12-01 23:48 JST頃。Driveの履歴資料として `20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md`（v2、更新 2026-11-29 17:44 UTC）と HQ master `20261128_1645_HQ_MASTER_DELTA_v42`（v584、更新 2026-12-01 12:43 UTC）を参照。11/30の7件実測・最終検証と12/01 HQ末尾の6有効/集中終了の差は、集中枠を含む時間差の状態記録として扱い、現在APIスナップショットでは6有効/集中枠無効。最新runの配信・受領までは証明しない。

## 未取得リストと閉じる情報源

1. **BOOTSTRAP_V2原本** — GitHubの既知パス/参照先が404。HQまたは所有者から正規ファイル（公開可否を確認済み）と正確なpath/refまたはアクセス可能な提供元を受け取る。
2. **部門Codexタスク6件の実ID・日時・ACK** — この実行面にCodexタスク作成機能がない。hammy-business-automation 環境のネイティブタスク作成面で各キックオフを投入し、作成記録と実ACKを registry に転記する。
3. **ジョブdelivery receiptと管理側完全履歴** — 各ジョブの管理画面からジョブ詳細のenabled/paused、schedule/timezone/next run、latest run ID/status/start/completion/result, delivery/recipient receiptをエクスポートまたは画面証跡で取得する。既存7件のみ。変更操作は禁止。
4. **CORE/Windows原票群** — 対象Windows機の運用者が承認済み読み取り専用キットをローカルで実行し、S01配備版/hash一式、自然2周期のrunログ/OSイベント、queue/traceback/source/schema、validator/source/issuer logs、CMD1020 hash、CMD2342 raw bytes/recalculationを公開可能性確認後に提供する。現時点で実機証跡はない。
5. **商業案件追跡表の最新照合日** — 商業担当が `commercial-reference-request.md` の記入欄に、案件値を含めずマスター側で記録された最新照合日とその根拠ファイル名・版・日時を返す。
6. **外部Drive原票群** — 各引継ぎ書の原票目録に取得不可とした資料を、それぞれの記載された部門owner/Drive所在から取得し、ファイル名・版・更新日時・公開可否を確認してから反映する。顧客値、個人情報、認証情報、公開可否未確認の原本は公開リポジトリへ複製しない。
7. **往復試験に含まれていないDrive原本** — 元ファイルを取得可能な権限付きDrive接続から輸出/内容読取し、プライバシー確認後、索引とハッシュを再生成する。
8. **商業実行の外部案件追跡表内容** — 参照先情報のみを保持する。案件内容の公開リポジトリへの転記は対象外で、実施していない。

## 最後に残る未完了事項

レーン切替（本人/後継HQの証明付き受入を含む）、7日間連続の安定記録、旧チャットのアーカイブ、到達範囲外にある原票の回収は未完了。各部門は移行済みではない。商業送信・応募・投稿・納品は行っていない。既存STOPと研究部門HOLD50を維持し、定期ジョブの新規作成・再有効化・変更をしていない。

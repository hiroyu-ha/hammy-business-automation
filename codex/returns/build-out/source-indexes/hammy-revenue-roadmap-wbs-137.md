# 売上到達ロードマップ WBS（137段階）

**版:** 2026-12-03 JST  
**状態:** 計画案。日程・担当者名・価格・顧客・商品を確定した文書ではない。現在のSTOP/HOLD・対外送信なしの境界では、ここで営業・契約・納品を実行せず、売上発生を報告しない。  
**対象:** この引継ぎ記録で示された「案件取得→受注→制作→納品→支払→利益」を、選定済みの事業ライン一つについて証跡付きで追跡するまで。既存のSTOP、研究部門HOLD50、外部送信禁止、既存7ジョブを変更しない条件を保つ。  
**売上の完了定義:** 「売上機会」「応募」「返信」「契約/注文」「提供/検収」「会計上の売上」「入金」「実利益」を別々に記録する。この引継ぎで取引結果を確認するには、同一の取引IDに結び付いた注文・提供・支払の原票を照合する。会計上の売上認識時点は適用会計方針と履行義務の証拠に従い、入金時点と同一とは限らない。資料制作、テスト、移行、公開だけでは売上としない。  
**期間:** 提示しない。意思決定、権限、原票の到着所要時間が未確認のため、所要日数を作らない。

## 現在地と前提

- 事業の上位目的と取引IDによる証跡基準は、feat/initial-handover-index 7c5bc3676093a65d7c60865734f8ca683a3f5dc5 の START_HERE.md（blob d5bb37808c3749f357b6f23511830ee7f15c7ee6）に記録。
- 同じ先端の NEXT_ACTIONS.md（blob 5b7af9b21e687040afd3e16dea8ba6e335e0eccd）は、事業別原票、Windows 11原票、既存ジョブreceipt/audit、商業tracker照合、部門テストを未完了としている。
- baseline/README.md（feat @ 7c5bc3676093a65d7c60865734f8ca683a3f5dc5、blob 494fb4bd27c3e9ceaa07a1766edd1980ad091d21）は44 GOAL、89 WBS、101事業行という2026-11-30時点の歴史記録を述べるが、実WBS本文は当該リポジトリに見つからず、現在の売上・利益も証明しない。
- 巡回203集約 codex/build-out @ 1c00052f4b7b4a13c1c27d6f57ae9f27e3a86714、FINAL-v2 blob 5b9ce62d69c350528a36b9d512f0108dc2e78873 は、現owner/claim、事業別原票、Windows原票11群、7ジョブの配信receipt/settings audit/独立重複照合、商業tracker最新照合日、7日安定記録、後継HQ受入を未取得としている。部門返却は文書証跡であって、原票を独立取得した確認ではない。
- 商品/サービス、顧客セグメント、売上目標、価格、粗利基準、チャネル、formal owner/claimは現在の読めた記録だけでは確定していない。WBSはこれらを先に決めるゲートを置く。
- 最新の個別記録は巡回203開始cutoffの各Git tip/blobに基づく。HQ ef5c236207f5a0bd0706f0d7de3da65d87f73311 / codex/returns/hq.md blob ed61fe4eacce933f9f5a418877867e04fef1d0bd、B1–15 b65c480abb3ed50842912d1dde9b1b44c7c7e079 / businesses-1-15.md blob e06ef15e88996782fce979f1398ae750a3406831、B16–50 47267be42a19cec3227555050d71dda3c9691eab / businesses-16-50.md blob 14c550456a7294056505dce93e9ba6a67a425c5e、B51–100 30915cfd56c3165ce7c93b92371b4685080d2463 / businesses-51-100-patrol205.md blob 2bd7a542008377f138c7ae1b5a77deac51d465a1、commercial 1fd8521a9777d76986aa8ee7a61c3644834fc76f / commercial-execution.md blob 9c5601baff7f7588895c2aa24052b1c6a658ee49、CORE 76b6110eee9f7903aca098966184704793155bfe / core.md blob 1b5e70a13f251b1c027616a223be712ea53be009。各部門の返却は文書報告であり、HQ201の検証cutoffもこれらの最新tip以前。
- 事業51–100はHOLD50維持。既存STOPと商業STOPも解除されていない。対外送信・応募・投稿・納品はこの作業の対象外。
- P203の開始cutoff後、13:39 JSTのls-remoteでB16–50がf3f4ef1ca45baf2f329622c7907719edc4d8c5c7、B51–100がd2c2b0c47b1439ed59e886fd466aff89ef51d9b9へ前進したことをSHAのみ確認。いずれも未fetch・未読で、このWBSの根拠範囲には含めない。

## 使い方・責任区分

各行の先行IDは論理依存で、同一期間で直列に進める指示ではない。独立して準備できる読取り・下書き・テストは並行可能だが、ゲートが閉じるまでは後続の外部行為へ進まない。役割は担当候補であり、実名owner/claimを確認した意味ではない。

適用区分: 001–017と033–070は初回レーンの定義/価値/採算ゲート。018–031は選定レーンまたは引継ぎ課題に関係する範囲で必要。071–078と101–130は選定モードの最低限手順。081–095/098は作るソフト・データ/配信系をpilotで使う場合だけ適用。079–100の自動化/scale確認は反復運用を選ぶ場合の追加ゲート。Windows原票096、受信receipt/重複試験097、7日安定135、後継HQ受入136はそれぞれWindows/自動配信/継続切替に該当する場合の条件付きまたは後段工程で、手動の初回販売へ自動的に課す条件ではない。

- **AIで進められる:** 読取り可能な資料の索引・差分・計算・草案・合成データでのテスト・証跡照合・QA。出力には出典と未確認を付ける。
- **本人/HQ承認が要る:** 事業レーン、顧客、価格、採算条件、予算、優先順位、STOP/HOLD/claim/権限、対外接触・契約・納品の許可。
- **外部/権限者待ち:** private原票、顧客/媒体の応答、契約・決済・検収記録、Windows実機証跡、ジョブreceipt、商業tracker原票。
- **状態:** 文書確認済=リポジトリ記録で確認。未取得=原票待ち。要判断=本人/HQ決定待ち。未着手=工程案のみ。許可ゲート=明示承認が出るまで対外行為禁止。

## WBS

| ID | 作業項目 | 先行 | 責任役割 | AIができること / 人が必要なこと | 完了条件と証跡 | 現状 |
|---:|---|---|---|---|---|---|
| 001 | 上位目的を売上・利益・本人時間に分解 | — | HQ | AI: 出典を要約 / 人: 目標の優先順位を決める | 承認済みKGI定義と根拠 | 文書上の目的確認済、数値KGIは要判断 |
| 002 | 売上・入金・利益の区別を定義 | 001 | HQ/経理 | AI: 用語表案 / 人: 会計方針を承認 | 指標定義書、同一取引IDとの結び付け | 定義案あり、適用会計方針と数値基準は未承認 |
| 003 | 公開/非公開情報の境界を登録 | 001 | HQ/CORE | AI: 機密区分チェック / 人: 公開承認 | 公開版の許容情報とprivate保管先の承認 | 文書上の境界確認済、各成果物の公開可否は別判断 |
| 004 | 全レーンのSTOP/HOLD/禁止事項を一覧化 | 003 | HQ | AI: 文書照合 / 人: 解除権限と例外を明示 | 現行STOP/HOLD台帳への参照 | 現行記録を確認済、解除承認なし |
| 005 | 現在の証跡cutoffと未取得一覧を固定 | 004 | HQ | AI: commit/blob索引 / 人: 原票の管理者を割当 | 日付付きcutoffと未取得表 | P203 cutoff記録済、業務原票は未取得 |
| 006 | 本人介入時間の計測ルールを定める | 001 | HQ/運用 | AI: 記録様式案 / 人: 対象作業と計測承認 | 作業ごとの分/担当/出典を記録する定義 | 要判断 |
| 007 | 実利益の計算範囲を定める | 002,006 | HQ/経理 | AI: 算式・費目案 / 人: 費用範囲を承認 | 売上−手数料−原価−返金等の承認済み式 | 要判断 |
| 008 | 売上到達点を段階定義する | 002,007 | HQ/経理 | AI: 状態遷移案 / 人: 会計・業務定義を承認 | 機会/受注/納品/計上/入金/利益の状態表 | 要判断 |
| 009 | 予算・損失上限・時間上限を決める | 006,007 | 本人/HQ | AI: 条件比較案 / 人: 金額・時間を決裁 | 決裁記録と超過時停止条件 | 要判断 |
| 010 | 事業選定ゲートを承認する | 004–009 | 本人/HQ | AI: 未解決点を提示 / 人: 一つの初回レーンを選ぶ | レーンID、owner、目的、制限を含む承認 | 要判断 |
| 011 | 候補レーンごとの情報源地図を作る | 005,010 | 各部門/CORE | AI: repo/manifest索引 / 人: private保管先を指定 | 参照先・版・更新日・取得状態一覧 | 未着手 |
| 012 | 選定レーンのowner台帳行を特定する | 010,011 | HQ/レーンowner | AI: 記録検索 / 人: 権限者が本人を確認 | 現owner・scope・有効期間の原票 | 未取得 |
| 013 | 選定レーンのclaimと権限履歴を照合 | 012 | HQ/権限管理者 | AI: 履歴差分 / 人: claimを承認 | claim ID・holder・scope・発効/失効の原票 | 未取得 |
| 014 | STOP/HOLDの対象scopeと解除権者を照合 | 013 | HQ | AI: 適用範囲表案 / 人: 権限者の明示決定 | 適用中制約と決裁原票 | 未取得、解除しない |
| 015 | 事業51–100のHOLD50境界を実装計画へ反映 | 010 | HQ/研究 | AI: チェック / 人: HOLD範囲を確認 | HOLDを維持した対象一覧 | 文書確認済、HOLD維持 |
| 016 | 取引・顧客データのprivate保管先を確認 | 011,012 | 各データcustodian | AI: 参照パス整理 / 人: ACL・用途を確認 | private locator、閲覧権限、保持条件 | 未取得 |
| 017 | 同一取引IDに必要な原票項目を定義 | 008,016 | HQ/経理/CORE | AI: schema案 / 人: 業務・会計項目を承認 | 注文・納品・支払を結ぶID schema | 未着手 |
| 018 | B04/B06の正規注文・宛先記録を確認 | 012,017 | B1–15 owner/custodian | AI: locator差分 / 人: 権限付き原票を提示 | 各事業の個別order/recipient記録 | 未取得 |
| 019 | B20の本番追記writerと監査記録を確認 | 012,017 | B16–50 owner/Sheets custodian | AI: source/path/hash照合 / 人: 本番auditを提示 | writer版・実行主体・同key append log | 未取得 |
| 020 | B35/B44受付I/Oとclaimを事業別照合 | 012,013,017 | B16–50 owner/custodian | AI: schema/input-output比較 / 人: 受付原票・claim提示 | B35/B44別々のinput/output/receipt証跡 | 未取得 |
| 021 | B41/B45の現在状態と決定原票を照合 | 012,013 | B16–50 owner/custodian | AI: 差分整理 / 人: 権限者の決定原票を確認 | 現状態・根拠・通知/移管の個別証跡 | 未取得 |
| 022 | B73の仕様・adapter・配備・QA一式を確認 | 012,013 | B51–100 owner/CORE | AI: version diff / 人: private原票提示・HOLD維持 | 現行spec/code/deploy/QAの対応表 | 未取得、HOLD50維持 |
| 023 | Windows原票11群のcustodian/取得経路を確定 | 011,016 | CORE/Windows operator | AI: kitとmanifest照合 / 人: 実機担当が原票を回収 | 11群別のowner、locator、取得可否 | 未取得 |
| 024 | CMD1020 BLOCKED後の状態・ACK原票を確認 | 004,023 | CORE/issuer/recipient custodian | AI: hash/時系列検算 / 人: 原本・ACKを取得 | 現在状態、全ACK、保存先検索記録 | 未取得、BLOCKED維持 |
| 025 | 既存7ジョブの全run履歴を取得 | 011 | HQ/automation admin | AI: ID・時刻照合 / 人: 管理API/画面をread-only取得 | 7 IDのrun履歴と取得時刻 | 未取得 |
| 026 | 7ジョブの設定変更監査を取得 | 025 | automation admin | AI: 旧新値差分 / 人: 監査権限者が記録を提示 | actor/time/old-new scheduleのaudit | 未取得 |
| 027 | 7ジョブの配信receipt/宛先結果を取得 | 025 | automation/delivery custodian | AI: receipt照合 / 人: 管理面・受信側recordを提示 | run IDごとのreceipt・宛先・結果 | 未取得 |
| 028 | 重複の独立照合キーを決める | 017,025 | HQ/CORE/data custodian | AI: stable key候補 / 人: 正式な業務IDを承認 | 一意ID/idempotency keyの根拠定義 | 未着手 |
| 029 | 受信側ログで同一IDの二重適用を照合 | 027,028 | recipient custodian/HQ | AI: 重複候補抽出 / 人: 受信側ログへ権限アクセス | 同一期間の受信・適用・拒否ログ照合 | 未取得 |
| 030 | 商業trackerの正式名称・所在・照合日を確定 | 011,012 | 商業owner/tracker custodian | AI: 索引照合 / 人: 正規trackerのfield/log確認 | 名前・private locator・date field定義・値 | 未取得 |
| 031 | clarify項目4の矛盾訂正と全branch inventoryを取得 | 005 | 作成者/private repo custodian | AI: commit diff検査 / 人: 訂正文と全branch一覧を提供 | 矛盾を解消する訂正commitとinventory | 未取得 |
| 032 | HQへsource index/未取得表を提示し受入確認 | 011–031のうち選定レーンに必要な項目 | HQ | AI: evidence manifest / 人: HQが範囲・責任を確認 | 適用項目のsource indexと未取得表に対するHQ受領記録。未選定事業の個別原票確認を初回pilotの前提にしない。受入は切替完了を意味しない | 未着手 |
| 033 | 対象顧客セグメントを仮説化 | 010,012 | 商品owner/営業 | AI: 分析可能範囲で仮説案 / 人: 顧客範囲を決める | セグメント定義と根拠/留保 | 要判断 |
| 034 | 解決する顧客課題を一文で定義 | 033 | 商品owner | AI: 文言案 / 人: 顧客課題を承認 | 誰の何の課題をどう変えるか | 要判断 |
| 035 | 課題の頻度・損失・現状代替を確認 | 034,016 | 顧客研究担当 | AI: ACL内の集計・公開資料比較 / 人: source用途を確認 | 権限内の既存問い合わせ/取引/利用原票、または公開資料、または許可済み調査のいずれかを選び、期間・分母・取得範囲を記録。需要の十分性は推定で埋めない | 未取得 |
| 036 | 顧客理解の質問票を下書き | 034 | AI/営業担当 | AI: 質問案 / 人: 調査目的とプライバシー承認 | 未送信質問票、回答保存ルール | 準備可能 |
| 037 | 顧客インタビュー許可と対象者を承認 | 036 | 本人/営業責任者 | AI: 同意項目案 / 人: 接触許可と対象を承認 | 対象・方法・同意記録 | 許可ゲート |
| 038 | 必要な場合のみ顧客調査を実施・記録 | 037 | 営業/調査担当 | AI: 許可済み記録の要約・匿名化 / 人: 面談と同意管理 | 既存の権限付き需要原票または公開資料で判断できない場合に限り、別許可後の同意付き記録を使用。許可なしなら未実施として残し、外部接触を行わない | 条件付き許可ゲート
| 039 | 反証・別解釈・不確実性を整理 | 035; 038は新規調査を許可・実施した場合のみ | AI/商品owner | AI: 反証表 / 人: 主張範囲を決定 | 選定した需要証拠経路について仮説/事実の区分と不足証拠を記録。038を使わない場合は、その理由と代替証拠を明示 | 未着手 |
| 040 | 問題の優先順位を判断 | 039 | 本人/HQ | AI: 根拠付き選択肢 / 人: 顧客価値と実行可能性を選ぶ | 承認済み優先課題 | 要判断 |
| 041 | 提供価値と測定可能な成果を定義 | 040 | 商品owner | AI: 指標候補 / 人: 成果を承認 | 顧客価値指標と測定根拠 | 要判断 |
| 042 | 競合・内製・現状維持との比較 | 035,041 | 商品/営業 | AI: 出典比較 / 人: 競合範囲を確認 | 比較表、未確認事項、取得日 | 未着手 |
| 043 | 代替案を少なくとも二つ比較 | 041,042 | HQ/商品owner | AI: 選択肢/トレードオフ案 / 人: 選択 | 不採用理由を含む判断記録 | 未着手 |
| 044 | 初回提供範囲を小さく切る | 041,043 | 商品owner/開発 | AI: 最小範囲案 / 人: 対象外を決める | 作るもの/作らないもの一覧 | 未着手 |
| 045 | 初回利用者・利用状況・成果の定義 | 044 | 商品owner | AI: scenario draft / 人: 利用条件承認 | 受入可能な利用シナリオ | 未着手 |
| 046 | 市場規模や需要の算式を検証 | 035,042 | 分析/経理 | AI: 算式検算 / 人: 入力sourceと範囲承認 | 分母・期間・単位・出典が揃う計算 | 未着手 |
| 047 | 支払意思の証拠経路を選ぶ | 041,046 | HQ/営業責任者 | AI: 既存価格記録・公開資料の照合、または許可申請案 / 人: 証拠の妥当性と外部調査の要否を決定 | 権限内の既存有料取引、公開された価格/規約、または別許可を得た価格調査から選択。外部接触は別許可がない限り行わず、支払意思を推測で確定しない | 要判断
| 048 | 顧客データの利用目的・保持期間を決める | 003,016 | privacy owner | AI: データフロー案 / 人: 法務/権限者判断 | 適用法域・利用目的・保持/削除・アクセス条件の承認記録 | 未着手 |
| 049 | 主張と販売表現の証拠マップ作成 | 035,039,041 | AI/営業 | AI: 各主張を証跡へ紐付け / 人: 表現承認 | 根拠・留保・禁止表現を含むclaim map | 未着手 |
| 050 | 顧客課題・価値仮説ゲート | 040–046,048–049; 047で選定した証拠経路 | 本人/HQ | AI: 完成度/欠落指摘 / 人: 続行・修正・停止決裁 | 035の許可済み証拠経路と反証を審査。038の顧客調査は既存/公開証拠で足りない場合のみ別許可後に適用。支払意思の不足が判断を変える場合は未確定/HOLDとする | 要判断 |
| 051 | パッケージ形態を選ぶ（ソフト/支援/運用） | 010,050 | 本人/HQ | AI: 比較 / 人: 商品形態とscopeを選ぶ | 選択理由と権限範囲 | 要判断 |
| 052 | 提供物・成果物・サービス作業を定義 | 051 | 商品owner | AI: deliverable schema / 人: 内容確定 | 提供物一覧とversion policy | 未着手 |
| 053 | 顧客側の前提・入力条件を定義 | 052 | 商品/営業 | AI: prerequisite案 / 人: 顧客責任を確認 | 前提と未達時の処理 | 未着手 |
| 054 | 除外範囲・追加料金条件を定義 | 052 | 商品/経理 | AI: scope matrix案 / 人: 条件承認 | 境界と変更管理ルール | 未着手 |
| 055 | 提供能力・稼働上限を見積もる | 052,053 | 運用owner | AI: workload model案 / 人: 実工数根拠提示 | capacity表と測定根拠 | 未着手 |
| 056 | 納期・応答条件を決める | 055 | 運用/営業 | AI: SLA案 / 人: 実行可能性承認 | 約束可能な期限・例外条件 | 要判断 |
| 057 | 受入基準と不具合修正範囲を定義 | 052,054 | QA/商品 | AI: acceptance criteria案 / 人: 合否を承認 | testableな受入基準 | 未着手 |
| 058 | 納品証拠と顧客receiptの様式を定義 | 017,057 | CORE/運用 | AI: manifest/schema案 / 人: 保存先承認 | 同一transaction IDのreceipt schema | 未着手 |
| 059 | サポート・返金・中止条件を定義 | 054,056 | HQ/運用/経理 | AI: case table / 人: 方針を決定 | support/refund/stop policy | 要判断 |
| 060 | 商品仕様baselineと権利/法域レビューを承認 | 051–059 | 本人/HQ/法務担当 | AI: gap review / 人: 該当法域の専門家・権利者が確認 | versioned scope・cost・capacity・acceptance、知財/入力データ利用権、適用法域・規約review | 要判断 |
| 061 | 価格構成案と単位を定義 | 060 | 経理/商品owner | AI: 価格案と算術 / 人: 販売条件決定 | 税込/税別・単位を含む価格表案 | 未着手 |
| 062 | 直接原価と可変費を原票から集める | 055,061 | 経理/運用 | AI: 費目整理 / 人: 実コスト原票提示 | 取引単位の費用source list | 未取得 |
| 063 | 媒体手数料・決済費を取得 | 061,062 | 経理/媒体担当 | AI: 算式 / 人: 最新料率原典確認 | rate・version・適用条件 | 未取得 |
| 064 | 返金・取消・未収リスクをモデル化 | 059,062,063 | 経理/HQ | AI: scenarios / 人: 許容リスク決定 | downside表と停止閾値 | 未着手 |
| 065 | 価格シナリオを感度分析 | 061–064 | AI/経理 | AI: 感度表 / 人: 入力仮定を承認 | 数式・入力source・感度範囲 | 未着手 |
| 066 | 1件あたり粗利/限界利益を計算 | 062–065 | 経理 | AI: 計算 / 人: 費用範囲承認 | 丸め前計算と取引単位の式 | 未着手 |
| 067 | 本人時間を含む実利益シナリオ計算 | 006,066 | 経理/HQ | AI: time-cost model / 人: 時間評価承認 | 粗利と本人時間後の利益を別表示 | 未着手 |
| 068 | 目標売上から必要量を逆算 | 008,061,066 | AI/経理 | AI: 変数付き逆算 / 人: 目標を承認 | 数式、分母、転換率仮定、必要顧客数 | 要判断 |
| 069 | 資金繰り・支払サイトを検討 | 063,064,066 | 経理 | AI: cash timing / 人: 資金条件を確認 | 入金/費用/返金の時系列表 | 未着手 |
| 070 | 採算ゲートを決裁 | 064–069 | 本人/HQ | AI: 反証/感度説明 / 人: 利益・リスク閾値を決める | 承認済み価格、損失上限、撤退条件 | 要判断 |
| 071 | 取引状態遷移を設計 | 017,060,070 | CORE/運用 | AI: state model / 人: 状態の正式定義 | lead→order→paid→delivered→accepted→settledの状態表 | 未着手 |
| 072 | 注文・納品・支払の一意ID設計 | 017,071 | CORE/データowner | AI: schema案 / 人: ID authority承認 | 一意性・再利用禁止・外部ID対応規則 | 未着手 |
| 073 | 二重処理防止のidempotency設計 | 028,072 | CORE/開発 | AI: key/constraint案 / 人: 外部API仕様確認 | duplicate/retry testable rules | 未着手 |
| 074 | 権限分離と承認フロー設計 | 013,014,071 | CORE/HQ | AI: role matrix案 / 人: 権限者承認 | read/write/send/approve分離表 | 未着手 |
| 075 | 個人/顧客データの最小化設計 | 003,048,074 | CORE/privacy owner | AI: data inventory / 人: 保持/削除承認 | public/private field map | 未着手 |
| 076 | 注文入力・顧客連絡の承認ゲート設計 | 071,074 | CORE/営業 | AI: workflow test / 人: 送信権限を決定 | 未承認では送信不可の制御 | 未着手 |
| 077 | 配送・受入receiptの保存設計 | 058,072 | CORE/運用 | AI: manifest/checksum plan / 人: 正本保管先決定 | 取引IDとreceipt/hashの保存仕様 | 未着手 |
| 078 | 監査ログ・設定変更履歴を設計 | 026,074 | CORE/HQ | AI: audit schema案 / 人: 管理API可否確認 | actor/time/old-new/eventの追跡仕様 | 未着手 |
| 079 | 既存7 jobとの依存・重複を棚卸（選定フローが使う場合） | 025,028 | HQ/CORE | AI: current IDsをread-only照合 / 人: job ownersが責任を確認 | 既存jobと新flowの境界図。設定不変更。jobを使わないmanual pilotではscale pathのみ | 未取得 |
| 080 | 技術/運用設計ゲート | 071–079 | CORE/HQ | AI: threat/failure review / 人: 実行権限と移行方針を決裁 | versioned design・risk register | 未着手 |
| 081 | 最小提供物の実装計画を分割 | 060,070,080 | 商品/開発 | AI: issue/WBS案 / 人: scope/capacity承認 | build sequenceとrollback条件 | 未着手 |
| 082 | 開発環境と権限を安全に準備 | 074,080 | CORE | AI: config scan案 / 人: ownerがaccessを付与 | access record、secret保管・除外確認 | 未着手 |
| 083 | 合成データで注文・提供フローを実装 | 072,073,081,082 | 開発 | AI: code generation/review / 人: merge承認 | source commit、synthetic-only test | 未着手 |
| 084 | 提供物/作業手順を作成 | 052,081 | 商品/開発 | AI: draft/asset generation / 人: 品質・権利確認 | versioned deliverable、license/source record | 未着手 |
| 085 | 支払・返金の照合モジュールを実装 | 071,072,077,081 | 開発/経理 | AI: parser/reconciliation logic / 人: 会計要件承認 | test transactionで期待値一致 | 未着手 |
| 086 | 受入receipt生成・保存を実装 | 058,072,077,081 | 開発/運用 | AI: receipt metadata / 人: private storage権限確認 | stable ID・時刻・hashを保存 | 未着手 |
| 087 | API/外部連携のread-only範囲を実装 | 074,080,082 | 開発/CORE | AI: connector code案 / 人: scope/credentials発行 | least-privilege scopeでread test | 未着手 |
| 088 | 例外・retry・manual reviewを実装 | 073,078,083–087 | 開発/運用 | AI: state handling / 人: reject/rollback rules承認 | 冪等性・失敗状態・人へのhandoff test | 未着手 |
| 089 | 新job/既存job利用可否を権限者に照会 | 079,088 | HQ/automation owner | AI: impact note / 人: 明示決裁 | 変更可否の書面決定。現条件では新設なし | 許可ゲート、現在禁止 |
| 090 | 自動化build gateレビューとversion freeze | 083–089 | CORE/HQ | AI: diff/trace QA / 人: release approval | approved commit/hash・rollback package。手動pilotには自動化build gateを必須にしない | 未着手 |
| 091 | 開発者テストを実行 | 083–088 | QA/開発 | AI: unit/property tests / 人: test plan承認 | test run ID・期待値・結果 | 未着手 |
| 092 | 選定フローのorder-to-fulfillmentと支払イベントを合成統合テスト | 085–087,091 | QA/経理 | AI: workflow simulation / 人: reconciliation criteria確認 | synthetic transaction IDごとに注文・履行・受入・支払の状態を別々に期待値照合 | 未着手 |
| 093 | 重複・再送・並行実行テスト | 073,088,092 | QA/CORE | AI: fault injection案 / 人: acceptance threshold承認 | duplicate never posts twice in test | 未着手 |
| 094 | STOP/HOLD権限逸脱テスト | 014,074,091 | QA/HQ | AI: negative cases / 人: 制約ownerが期待拒否を確認 | STOP/HOLD操作がdenyされる証跡 | 未着手 |
| 095 | 個人/顧客データ漏えいテスト | 075,091 | QA/privacy owner | AI: repo scan案 / 人: privacy review | secret/PII scan results、例外承認なし | 未着手 |
| 096 | Windows回収キットを非侵襲に検証（Windows依存時のみ） | 023,091 | CORE/Windows operator | AI: script static review / 人: 実機担当がread-only実行 | Windowsを選定提供で使う場合に限り実機未変更と11群manifest/hash証跡 | 未取得。非該当なら初回手動pilotのblockerではない |
| 097 | 自動配信receiptと受信側重複判定を試験（選定チャネル依存時） | 027,029,092 | QA/delivery custodian | AI: same-ID comparison / 人: test recipient/permission | 自動配信を使う選定チャネルでreceipt IDからrecipient eventまで一致 | 未取得。手動引渡しなら自動化scale gate |
| 098 | 災害復旧・バックアップ復元テスト | 077,078,091 | CORE | AI: restore checklist / 人: restore access / approval | source hash一致のrestore record | 未着手 |
| 099 | 実際のpilot/運用で本人介入時間と負荷を測る | 006,091–098（該当する試験のみ） | HQ/運用 | AI: logs集計 / 人: 実作業時間を記録 | 実際のpilotまたは選定モードの試験で介入分・例外数を測定。結果は初回販売前の一律gateにしない | 未着手 |
| 100 | 選定モード別readiness gate（手動pilot / 自動化scale） | 手動:071–078 + 081–095/098のうち使う機能に必要な項目; 自動化:079–098のうち選定方式に該当する項目 | 本人/HQ/CORE | AI: evidence completeness review / 人: 選定モードと許可を決裁 | 手動pilot必須=正規owner/claim・許可・private記録・人手QA・受入/receipt・容量・STOP/rollback。開発者/統合/重複/restore試験は対応するソフト/保管/配信機能を使う場合だけ条件付き。099測定はpilot中/後。自動化scaleは該当機能の冪等性・audit・recipient receiptを確認。外部接触許可は別承認 | 要判断、現境界下で停止 |
| 101 | 商品名・説明・制約の草案作成 | 049,060,070 | AI/営業 | AI: evidence-backed draft / 人: 表現と条件を承認 | 未公開のsource-linked offer draft | 準備可能 |
| 102 | 営業対象/リード条件を定義 | 033,040,050 | 営業/HQ | AI: criteria案 / 人: 対象・除外条件を承認 | qualified lead rubric | 要判断 |
| 103 | 獲得チャネル候補を比較 | 042,061,070 | 営業/本人 | AI: fee/reach comparison / 人: 媒体と権限判断 | 比較根拠・規約・費用・STOP conflict | 未着手 |
| 104 | 顧客-facing資料を原典照合 | 049,101 | AI/営業/法務 | AI: claim-source audit / 人: 法務/事業責任者承認 | 各主張に根拠・留保・版 | 未着手 |
| 105 | 初回提案の価格・範囲パックを作る | 052,061,101,104 | AI/営業 | AI: proposal draft / 人: price/terms approve | unsent offer version + acceptance terms | 準備可能 |
| 106 | FAQ・異議・解約・返金回答を準備 | 059,104 | AI/営業/CS | AI: response library / 人: policy approve | evidence-backed answer set | 未着手 |
| 107 | 実績・ケーススタディの利用可否確認 | 003,049,104 | privacy/営業 | AI: source trace / 人: customer/public consent | 公開許可原票または利用除外 | 未取得 |
| 108 | 営業パイプラインとsource fields設計 | 017,072,102 | 営業/CORE | AI: field schema / 人: private system選択 | lead→transaction linkと権限 | 未着手 |
| 109 | 契約・法域/税務・消費者条件・知財・注文/取消条件のレビュー | 059,061,104 | 法務/経理/HQ | AI: missing-terms list / 人: 該当法域の専門家/権利者/権限者承認 | 適用法令・媒体規約・税/請求・消費者条件・IP権利とapproved terms version | 未着手 |
| 110 | 営業ready gateを通す | 100,102–109 | 本人/HQ | AI: objection check / 人: 対外活動を明示承認 | contact/quote authority、対象scope | 許可ゲート、現在禁止 |
| 111 | 選定した獲得経路の対象/受付記録を準備 | 102,103,110 | 営業owner | AI: authorized filter / 人: lawful source/ACL確認 | outboundを選ぶ場合はprivate lead listと出所・利用権。customer-originated inboundを使う場合は、権限内の受信原票locatorと処理範囲。利用可能なinbound原票の存在は未取得 | 許可ゲート
| 112 | outbound候補またはinbound送信者をSTOP/重複照合 | 111 | 営業/HQ | AI: authorized identity candidate check / 人: customer identity confirm | outbound候補または受信済み問い合わせについて、同一顧客/STOPとの衝突を権限内で照合。外部への返信はまだ行わない | 許可ゲート
| 113 | outbound文面の送信前レビュー・本人承認 | 110–112 | 本人/HQ | AI: content/risk review / 人: final approve | outbound経路の場合のみ、承認ID・recipient・exact message/version。inbound受信の記録経路では非該当だが、返信/見積は別途権限承認が必要 | 条件付き許可ゲート
| 114 | outboundを選んだ場合のみ最初の営業接触を実行 | 113 | 正規営業owner | AI: 承認済み内容の補助のみ / 人: 送信主体 | 明示承認済みrecipient/message/versionの送信receipt/time。customer-originated inbound pathでは非該当 | 現依頼では禁止
| 115 | inbound問い合わせまたはoutboundへの応答を同一lead IDへ記録 | 112; outboundなら114 / inboundなら権限内のcustomer-originated原票 | 営業owner | AI: classify/summarize / 人: source recordを照合 | inbound原票locator、timestamp、statusとsource routeを記録。inbound原票が取得できるとは仮定しない。返信/見積は人の権限承認後 | 許可後
| 116 | 適格性を会話・要件原票で判定 | 115 | 営業owner | AI: qualification matrix / 人: 顧客事情・authority判断 | criterion-by-criterion evidence | 許可後 |
| 117 | 課題・利用条件・購買authorityを確認 | 116 | 営業/顧客 | AI: meeting notes draft / 人: 顧客確認・同意 | scope, stakeholder, constraints evidence | 許可ゲート |
| 118 | 見積・提案をtransaction IDへ結び付ける | 109,116,117 | 営業/経理 | AI: arithmetic / 人: pricing sign-off | versioned quote, approved margin, transaction ID | 許可ゲート |
| 119 | 提案・契約の合意を記録 | 118 | 本人/営業/顧客 | AI: clause diff / 人: authorized signature | 双方合意の注文/契約原票 | 許可ゲート |
| 120 | 最初の注文を受領し成立条件を確認 | 119 | 営業/経理 | AI: order/payment cross-check / 人: order validity approve | 有効order ID、権限、キャンセル条件 | 許可ゲート |
| 121 | 注文成立条件とtransaction IDを確定し支払状態を別記録 | 120 | 経理/CORE | AI: event join / 人: contract/order source confirm | order/contract source joined by ID。支払前提の条件と入金eventは別記録 | 許可ゲート |
| 122 | 提供枠・原価・納期を再確認 | 120,121 | 運用owner | AI: capacity check / 人: capacity commitment | capacity reservationと原価/納期承認 | 許可ゲート |
| 123 | 制作/実作業をversion管理して実施 | 122 | 正規delivery owner | AI: deliverable work/QA assist / 人: critical work and rights approval | artifact/version/worker/time records | 許可ゲート |
| 124 | 出荷前QAを受入基準に対して行う | 057,123 | QA/owner | AI: test/report / 人: exception acceptance | test results and sign-off | 許可ゲート |
| 125 | 納品を承認済みrecipientへ実施 | 124 | 正規delivery owner | AI: approved packet preparation / 人: actual send/submit | delivery receipt, recipient, time, transaction ID | 現依頼では禁止 |
| 126 | 顧客受領・検収・修正要求を確認 | 125 | 営業/CS | AI: receipt/status extraction / 人: source event verify | acceptance/objection/changes original record | 許可後 |
| 127 | 請求・決済・媒体settlementを追跡 | 121,126 | 経理/媒体owner | AI: reconcile fields / 人: statement owner verifies | invoice/payment/settlement/cash source by transaction ID。売上認識と別状態 | 許可ゲート |
| 128 | 適用会計方針で売上認識を判定 | 002,109,121,126 | 経理 | AI: 履行証拠の候補結合 / 人: accounting authority decision | 正式transaction IDでorder/contractと履行証拠を結合し、履行義務・適用方針に基づくrecognized revenue recordと根拠を残す。支払/settlement/入金は独立状態 | 許可ゲート |
| 129 | 入金と返金・手数料を確定 | 127,128 | 経理 | AI: reconciliation / 人: bank/processor source verify | cash receipt, fees, refunds, transaction ID | 許可ゲート |
| 130 | 実利益・現金収支・本人時間を分けて最終照合 | 006,007,017,128; 029は選定フローが非同期/共有配信を使う場合、129は現金収支を確認する場合のみ | HQ/経理 | AI: compute and anomaly check / 人: source sign-off | 承認済み会計方針による売上認識と発生費用/本人時間で利益を照合し、入金・返金・手数料はcash欄に別表示。使わない配信方式のreceiptを利益算定の必須条件にしない。各状態を同一IDで追跡 | 許可ゲート |
| 131 | 1件目の結果と計画差をレビュー | 130 | 本人/HQ | AI: variance analysis / 人: continue/change/stop | decision log, no unverified causal claim | 未着手 |
| 132 | 再現性のある運用手順と監視を承認 | 091–100,130,131 | HQ/CORE | AI: docs/alert draft / 人: operational owner accepts | versioned SOP, monitoring owner, rollback | 未着手 |
| 133 | 再注文/継続条件と顧客価値を検討 | 131,132 | 本人/HQ/営業 | AI: retention cohorts if sourced / 人: renew decision | repeat transaction evidence and approval | 未着手 |
| 134 | 本人介入時間の削減を実測 | 099,130–133 | HQ/運用 | AI: compare logs / 人: time records verify | baseline vs observed minutes, same scope | 未着手 |
| 135 | 7日運用観測と異常/重複/復旧を記録 | 132 | HQ/CORE | AI: read-only monitor and reconcile / 人: receipt/owner confirm | 7 consecutive day-by-day evidence; no prefill | 未取得 |
| 136 | 後継HQ受入と旧記録保管を判定 | 135 | 本人/後継HQ | AI: evidence checklist / 人: accept/custody decision | explicit acceptance, archive/retention evidence | 未取得 |
| 137 | 初回停止・同一レーン拡大・レーン切替を別判断する | 停止/継続:130–131; 同一レーン拡大:130–132の該当項目; レーン切替:135–136 | 本人/HQ | AI: actual-evidence scenario comparison / 人: budget, risk, lane decision | 初回停止/継続は130–131の検証済み損益・損失上限で判断し、7日/後継受入を待たない。同一レーン拡大は実利益・容量・運用証跡で判断。レーン切替は7日連続記録と後継HQ受入の両方が揃うまで実行しない | 未着手 |

**合計: 137段階。** 初回の手動pilotと自動化/反復運用は別経路。初回売上の論理経路は001–017→033–070→071–078→081–095（選定モードに必要なQAのみ）→100の手動pilot gate→101–110→111–126→128（会計売上認識）。請求・入金の127/129は並行して照合し、実利益は130で確認する。自動化/反復運用は079–100、選定方式に必要な096/097試験、132–137を追加する。023–031のWindows・CMD1020・ジョブ・tracker等は選定レーンに必要な場合だけ関係し、未取得項目として別管理する。

G2の顧客根拠は、権限内の問い合わせ/取引/利用原票、公開市場資料、許可済み調査から選んだ証拠経路で確認する。現時点でどの既存原票が利用可能かは未取得であり、その存在を前提にしない。顧客面談・価格調査は必須方式ではなく、既存/公開証拠で判断できず結論を左右する場合にだけ、037/038/047の許可を経て行う。証拠不足なら未確定のままレーン/提案を止め、需要を作り話にしない。

## クリティカルパスとゲート

### 論理クリティカルパス

1. **G0: 目的と指標** — 001–010。売上定義、利益定義、本人時間、損失上限、初回レーン選定が決まらない限り、商品・価格を確定しない。
2. **G1: 権限と原票** — 012–017。正式owner/claim、停止条件、private source locator、同一transaction IDが取れない限り、実業務を自動化しない。
3. **G2: 顧客価値** — 033–050。需要根拠、代替案、価値指標と反証が揃わない限り、作ったものを市場性のある商品と見なさない。
4. **G3: 提供可能性と利益** — 051–070。scope、capacity、原価、価格、返金・手数料、本人時間を確認し、最低採算/撤退条件を決裁。
5. **G4a: 手動pilot安全ゲート** — 071–078と、選定手動手順に必要な081–095/098だけを適用。取引ID、正規owner/claim、許可、private記録、人手QA、受領証跡、capacity、停止/rollbackを準備する。ソフトウェア/Windows/自動配信/新規保管系を使わない場合は、それらの実機原票や試験を初回売上の前提にしない。099の工数測定はpilot中または後に行う。
6. **G4b: 自動化/scaleゲート** — 079–100のうち、選定方式が使うjob・Windows・配信機能に関係する試験。冪等性、settings audit、recipient receiptを確認する。これは既存job変更や新規job作成の許可ではない。
7. **G5: 商業行為の明示許可** — 101–120。未送信資料、対象、重複STOP、提案・契約条件を承認し、送信者・recipient・文面・権限を具体的に許可するまで実送信しない。
8. **G6: 注文から利益の原票** — 121–130。注文・提供/検収・適用会計方針による売上認識を同じ取引IDで照合する。請求/入金/手数料は別状態で追跡し、実利益は承認済み算式と費用・本人時間の原票で確認する。
9. **G7: 継続可能性** — 131–137。初回取引後の停止/継続判断は検証済み損益と損失上限から先に行う。同一レーン内の拡大は実利益・提供容量・選定運用の証跡で判断する。7日記録と後継HQ受入はレーン切替・引継ぎのゲートであり、初回売上や同一レーン内の判断へ一律に課さない。

### 図

    G0 目的/レーン
      -> G1 owner・claim・原票
      -> G2 顧客課題・価値
      -> G3 提供能力・採算
      -> G4a 手動pilot安全確認 または G4b 自動化/scale確認
      -> G5 人の商業承認
      -> G6 注文・提供/検収・売上認識（会計基準）＋入金照合（別状態）
      -> G7a 初回取引後の停止/継続（130–131）
      -> G7b 同一レーン拡大（実利益/容量/運用証拠）
      -> G7c レーン切替（7日安定＋後継HQ受入後）

この依存図は論理経路であり、期間・資源見積りがないため日程上のcritical pathやfloatは未算出。検索・草案・合成データ検証は並行可能。外部依存はcustodianの原票提示、権限決裁、顧客/媒体の返信、決済/検収イベント。AIはこれらを作り出せない。日程・資源・floatの算出に必要なowner可用性、作業量、依存先応答時間は未取得。これらを取るまでは日付入りの実スケジュール/CPは作らず、論理経路をCP候補として扱う。

## AIで越える範囲 / 人が越える範囲

| 問題 | AIが自律的に進められる範囲 | 人/外部が必要なゲート |
|---|---|---|
| 資料が散らばる | authorized read-onlyの検索、パス/版/blob索引、差分、未取得一覧、hash検算 | private ACL、正規locator、原票真正性の確認 |
| 事業状態が古い/矛盾 | source-cutoff比較、更新履歴の差分、矛盾の検出 | current owner/claimの決裁と訂正commit |
| 商品案が曖昧 | 根拠に紐づいた選択肢、反証、scope/acceptance草案 | 顧客課題・販売対象・価値の決定 |
| 採算が見えない | source-backed formula, sensitivity, arithmetic QA | 価格、費用認識、粗利閾値、損失上限の承認 |
| 営業準備 | 未送信の提案/FAQ/異議回答を証拠付きで作成・検品 | 対象、媒体規約、宛先、送信・契約の明示許可 |
| 重複/配信 | run/receipt/transaction IDの候補照合、異常検出 | receiptの権威性とrecipient側の受領/適用ログ |
| 制作/納品 | approved scope内の生成・テスト・versioning・品質check | 権利、機密、最終納品、顧客受入 |
| 売上/利益 | 同一IDの照合候補と算式 | 注文/会計/銀行/費用の原票と責任者sign-off |
| 運用 | 既存7 IDのread-only状態監視、アラート草案、復旧候補 | 設定変更、新規job、停止解除は別の権限決裁が必要。既存の禁止を自動で越えない |

## 悪魔の代弁者（失敗条件）

- 「資料を作った」「候補者を抽出した」「送信した」「返信を受けた」「契約した」「注文を受けた」「会計売上を計上した」「入金した」「実利益が出た」は別状態。同一取引IDの根拠なしに一段飛ばししない。
- 受注数・注文金額を売上/入金や利益と呼ばない。手数料、原価、返金、未収、本人時間を含めずに利益と呼ばない。
- 既存ジョブのrun IDが別でも、同じtransaction IDを二重適用していない証明にはならない。recipient側ログを取る。
- 事業番号、行数、QA件数、WBS完了件数を売上実績へ変換しない。歴史baselineの44 GOAL/89 WBS/101行を現在の成果と誤認しない。
- 書面や画面の「completed」だけで顧客への配信・受領や業務上の成功を認定しない。receipt、受信側記録、取引状態を照合する。
- 市場規模、価格受容性、転換率、提供原価、継続率、ROIを仮説から確定値にしない。正式な母集団・期間・分母と計算を記録する。
- AIにowner/claim、権限、同意、契約、顧客の意図を推定させない。本人/HQの決裁と実際の原票を待つ。
- HOLD50、既存STOP、既存7 job禁止境界を工程表の都合で弱めない。営業・納品の行は承認ゲート付きで、現在は実行禁止。受信起点の経路も、権限内のinbound原票が見つかった場合のみ候補となり、存在を前提にしない。
- 7日連続安定と後継HQ受入がそろうまで、切替・旧記録保管を完了扱いにしない。

## 95点レビューの採点枠

数値を飾らないため、5軸各20点、合計100点で独立レビューする。95点を名乗るには採点者別の点数、根拠、重大欠陥なしをこのファイルへ記録する。

1. 事実/推論/未取得の分離と出典追跡
2. 依存関係・クリティカルパス・外部待ちの正確さ
3. Owner/権限/STOP/HOLD/人手承認ゲートの完全さ
4. Done条件・証跡・売上/入金/利益定義の測定可能性
5. AI化の実現可能性・重複/プライバシー/復旧リスクの反証

独立レビュー（2026-12-03 JST、現行137段階版、計画案としての品質評価）:
- 証跡・依存関係レビュー: 95/100。根拠/未取得19、依存/論理CP18、権限/STOP/HOLD19、証跡/会計20、AI/反証19。row137の早期停止・同一レーン拡大・切替分岐まで確認。
- 悪魔の代弁者レビュー: 95/100。根拠/出典19、依存/論理CP18、権限/STOP/HOLD19、売上/財務計測20、AI/安全19。row137を早期停止/継続と同一レーン拡大/レーン切替に分けた版を最終確認。計画案として95点以上を支持。
- 両レビューとも95点以上（95/100）を計画案として支持。ただし対象レーン/商品/顧客/owner・claim/価格・KGI/採算、需要原票、原価・本人時間、作業量・依存先応答時間は未取得。実行ready、売上予測、日付入りschedule、時間ベースcritical pathの認定ではない。

実行環境にモデル選択/effort/speedを指定するUIまたは呼出し引数がなく、指定設定を選べたとは記録しない。日程CP/floatはowner可用性・作業量・依存先応答時間が未取得のため未算出。

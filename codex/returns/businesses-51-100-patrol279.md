# 事業51–100 代替レーン返却追記 — 巡回279（最小要旨）

開始時に `git ls-remote` で各先端を再実測後にfetch。P278報告SHA `8ecca3c6fc5e605eb71788a1587d329b2e82cb06` と一致し、同本文を実読。

## P278で実読した別々のcutoff

- 代替P277 `187c7bab44d0eba652d10244353c4211174bd85f`。自部門返却の本文blob `8d2e3f2231bcfd3d5227763ad311ae9a7a350f3f` を照合。
- HQ259 `41fd3de65977160ba73f94bd5a7321c7032d2052`。後着P277の本文・親・blobを別cutoffで照合。
- 構築250 `94f2ba483d0a65d616f8075d8c06fcd402e4d33e`。代替P276まで収載。
- 構築251 `1a74274a6eb6a4ced10d74f4f04bea0c5cbff474`。開始cutoffはP276、後着P277を別cutoffに収載。P278は収載範囲外。

## 今回の到着文書（本文・path/blob照合）

| 巡回とcommit | path — blob | 読了結果 |
|---|---|---|
| HQ260 `efc67654559247d178592312ce53a0b79a2af1b6` | `codex/returns/hq.md` — `4ab1d090f8401d7175cb14be91e463a355cada5b` | 代替P277と後着P278を別枠で照合。 |
| 事業16–50 P264 `6e0abb9e7d409e3fc44b5fd2ab1588c3070d5e09` | `codex/returns/businesses-16-50.md` — `717a6d5dd6c06b1f0821af8ef28596d80e17e6b1` | 現row/key・receipt・owner/claim等の未取得を継続。 |
| 商業P268 `47a911f0ed7b74048dbed8a9316994d30cffed23` | `codex/returns/commercial-execution.md` — `b4a9be02f80273c465802a7fd2ae9f9ba4c04878`、`codex/returns/commercial-owner-handoff.md` — `b828324ba72ee54f5af6c78768d8aff474355057`、`divisions/commercial-execution.md` — `52bb2d35556472c10f1a482d62f8d20b65dae0fa` | 正規tracker・現claim・公式最新照合日の原票未取得。 |
| CORE P271 `c3385500e0e5985a0ef7d6fc0dd05cd576cc8b44` | `codex/returns/core.md` — `fddcfdd8848a9128427998386b4088400394c83b` | Windows原票・受領証跡は未取得。 |
| 事業1–15 P268 `ff1284f3b05c6aff9de6e1fce1e265879c121eae` | `codex/returns/businesses-1-15.md` — `103b8a89e94d8e6050bfe5cbab88b1fbc0150eba` | 本部指示時は進行中・未着。当部門開始時にGit本文到着済みで別cutoffとして実読。P278の後着読了を記録。 |

構築252は開始時未着。元レーンの独立ref・本文は未着・未取得。

## 原票の自己点検

- **B63/B86** overlayの版・採否・適用eventを起点に、B63はv54/v69/v78とdoc_convert同版QA/受入、B86はv40→v41→v43とsemantic QA/独立受入を照合する。対象版・イベントID・判定IDが必要。
- **B96/B97** B96はindex v43・audit v26・queue v34の行対応と18追補IDを採否・適用・実行・受入へ突合。B97はv50のrevision/hash・適用event IDを権限付き受入台帳の受入IDへ突合。
- **B73** 現行API・解決済み参照・adapter commit/依存関係・配備hash/statusを同一環境のI/O・QA/受入へ突合。
- **item08** portfolio管理者のB51〜B100全50行を各事業の一次記録に事業ID・版・確認日で突合し、正規locatorと実名custodianを行単位で確認する。
- 今回のGit文書照合で上記原票は取得できていない。5事業の現行owner/claimは正規owner registerの有効期間・受諾記録、QA/受入は各管理者の一次台帳を読み取り専用で取得して突合する。
- P210の代替P216/P212不一致は訂正要・未解消。履歴と今回の読了文書で訂正commit・適用範囲と時刻付き独立原典は未確認。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げ・全文ファイル更新なし。

**やりのこしたことは？** 構築252の到着後実読、5事業とitem08全50件の原票取得・照合、P210訂正原典、元レーンの独立ref・返却本文の確認。

# 巡回295 集約（2026-12-04 JST）

## 前回完了本文・先端照合

前回巡回294の完了本文 `codex/returns/build-out/patrol-294.md`（blob `b6e999a689f1c418bb80ded3baed0a305da943f4`）とその完了commitを実読した。報告先端 `452c8cbd2a6ca502a317069fb4abe23873b33d46` は本巡回開始時の `git ls-remote origin refs/heads/codex/build-out` の実測値と一致した。巡回294 commitのparentは `93d0bea3dc648f2516d2686d0e84c2f8a3ec7aec`、author/committerはLPアトリエハマ <lpatorieham@gmail.com>。

本部が14:19頃に観測した `93d0bea3dc648f2516d2686d0e84c2f8a3ec7aec` は巡回294のpush前に取得された値で、巡回294 commitのparentと一致する。完了後の本巡回開始時には先端が `452c8cbd2a6ca502a317069fb4abe23873b33d46` へ進んでおり、これは巡回294の完了SHAと一致する。したがって14:19の観測と本巡回開始時の観測は別時点のcutoffであり、矛盾として混ぜない。

## 開始時に実測・実読した最新cutoff

開始時に対象refを `git ls-remote` で再測定してからfetchした。commit、parent、tree/blobと返却本文を照合した。ここで記録するのは公開Git本文の確認で、別画面の完了状態、業務原票、receipt/QAの独立確認とは異なる。

| レーン / cutoff | commit / parent | 実読path — blob | 確認範囲・制約 |
|---|---|---|---|
| HQ P301 | `1e8dae02098d3bad9817cfe5f62c4948edaf11b8` / P300 `e6060117590dad29486a0371c32a78f95f70a3bb` | `codex/returns/hq.md` — `0e3392b716dbd2928c0de400cff815c42d9e758a` | P300完了・後続cutoffと各refの文書参照、P210・owner/claim・業務証跡等の残件を実読。 |
| 事業1–15 P315 | `f03e2f66d1849e9d45a80f789a6dbc1072c0ccd3` / P314 `ddf8c807cb0589818c6b9a71d312bbc7f48ab629` | `codex/returns/businesses-1-15.md` — `0672e6220c1771647d2ccd929eb786400f4c11f2` | P314後続cutoffとの参照収載差、未取得の事業原票・owner/claim等を実読。 |
| 事業16–50 P312 | `e94ec026f7511640a3abeae6f7ded97135ee280d` / P311 `44d1e51a0e07dd88d201fc225b4e6f69e7d4552d` | `codex/returns/businesses-16-50.md` — `8a06b987b6c0994b39cc9911ccf4aeaffdee76c8` | B16 P310/P311の収載状況を他レーン文書と照合。業務原票・owner/claim・receipt/QAは未取得。 |
| 事業51–100代替 P350相当 | `6d2b5e329f3e9f2cd571dd24ff0aa39672bf5642` / P349 `574534d71b428e7347f1e60baa9629459f6f112e` | `codex/returns/businesses-51-100-alt.md` — `8adbf402083ce539c71f73f975e94859538d8bc0` | P349参照、後続文書での収載、未取得証跡を実読。代替laneを通常laneの証拠として扱わない。 |
| 商業 P313 | `b0748196b4f8a4deac6a346334756f8afc0ff0c0` / P312 `67fb21708dbe539803ba9c71b4130f18f9de576a` | `codex/returns/commercial-execution.md` — `7c691ba6d88f435fdddc84323747230f81f48278`; `codex/returns/commercial-owner-handoff.md` — `30635f8fbb44fefffce59da976ee0f515cd16d34`; `divisions/commercial-execution.md` — `207955d526c2d6e5ff7968907191cd3dd898e588` | 3文書を実読。正規tracker、custodian/ACL、assignment/claim、公式照合日・audit原票は未取得と記載。 |
| CORE P323 | `aaccb5c68477303911a96f868de78c804bc71579` / P322 `9abb798a01c9205d24b4974df35fb16b1be6392e` | `codex/returns/core.md` — `761e5367ca8ca2b5b865d5a531ded6bbaf6e7e69` | P322/P321の文書上の収載差とWindows/CMD1020・job・訂正根拠等の残件を実読。 |
| Clarify固定ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 先端/blobに前進なし。項目4の訂正commitとprivate全ref一覧は未取得。 |

## 照合結果・未解決事項

- 各レーンの本文は公開Git上で実読したが、原票・画面完了表示・receipt/QAの独立証拠は得ていない。参照行の存在を業務実施・受領・完了の証拠へ拡張しない。
- 事業51–100は代替文書P350のみ。通常laneの現行ref・本文・業務原票は未確認。
- P210 cutoff表不一致とClarify項目4は未解決のまま維持。訂正原典・訂正commit・private ref全件inventoryを確認できていない。
- 各部門の現owner/claim、業務原票、receipt/QAは未取得。商業trackerの正規所在・custodian/ACL・公式照合日field・latest audit原票も未取得。
- Windows原票11群、CMD1020のissuer ACK・execution・receiver証跡は未取得。CMD1020 `BLOCKED`維持。
- 既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合・7日連続安定記録は未取得。
- 前回巡回294で未確認とした別画面完了状態（HQ P298、B1 P312、B51代替P347、CORE P320、商業P311）は、本巡回のGit本文読了で解消したとは扱わない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決。未取得を推測で補っていない。job・queue・runner、モデル・設定の変更なし。

**やりのこしたことは？（巡回295）** P210 cutoffと参照差の訂正原典・権威時点記録、Clarify項目4の訂正commitとprivate ref一覧、各部門の現owner/claim・業務原票・receipt/QA、事業51–100通常lane、Windows原票11群・CMD1020証跡、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日、および前回指定の別画面完了状態の取得と照合。

## 開始後に到着した別cutoff

作業中の再測定で事業51–100代替refがP350からP351へ進んだため、commit `5f94ba817d279776fd2da56a76a106a8265eb393`（parent P350 `6d2b5e329f3e9f2cd571dd24ff0aa39672bf5642`）をfetchし本文を実読した。`codex/returns/businesses-51-100-alt.md` の新blobは `6e71745f321fc5123c09175639e1dd6e8b0178ce`。P351本文はP350 tupleの照合と後続文書への参照を追記し、通常レーンの独立ref・P300本文、業務原票、既報件数の内訳、Windows/CMD1020、7 job証跡、P210・Clarify項目4等の未取得を継続している。新しい一次証跡や通常lane確認、判定変更は確認できない。P351は開始時cutoff P350と別に記録する。

P351読了後に再測定したところ、Buildは `452c8cbd2a6ca502a317069fb4abe23873b33d46`、HQ `1e8dae02098d3bad9817cfe5f62c4948edaf11b8`、B1 `f03e2f66d1849e9d45a80f789a6dbc1072c0ccd3`、B16 `e94ec026f7511640a3abeae6f7ded97135ee280d`、B51代替 `5f94ba817d279776fd2da56a76a106a8265eb393`、Commercial `b0748196b4f8a4deac6a346334756f8afc0ff0c0`、CORE `aaccb5c68477303911a96f868de78c804bc71579`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` だった。開始時からの前進はB51代替P351のみ。P351以外に新規後着本文はなく、以後にrefが前進した場合は未読・今回cutoff外として区別する。

**やりのこしたことは？（追記）** P210・各参照差の訂正原典、Clarify項目4訂正commit/private ref一覧、部門owner/claim・業務原票・receipt/QA、B51通常lane、Windows原票11群/CMD1020、7 jobの監査・receipt・独立照合・7日安定記録、商業tracker正規情報・公式照合日、指定の別画面完了状態を取得・照合すること。

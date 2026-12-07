# 巡回615 — 巡回662分の返却照合

## 前回完了と開始時cutoff

巡回614完了本文 `codex/returns/build-out/patrol-614.md` を実読。前回報告Build SHA `f96cc0001640a6e2934721ecfaec03cdbdacb1d0` は開始時 `git ls-remote origin refs/heads/codex/build-out` の実測値と一致した。fetch後のHEADも同じ。

作業identityは `LPアトリエハマ <lpatorieham@gmail.com>`。開始時の各lane `git ls-remote` は依頼のcutoffと一致した。

| lane / return | start-tip commit | parent | changed path | blob (content rehash) |
|---|---|---|---|---|
| 経営HQ P621検証 | `68ab90027aba684f366f7394322013bd05d9fe44` | `c45f2f1349e376e545d49d49db266408e8c9fff9` | `codex/returns/hq.md` | `df60de3668e39eb532eebafff7cae0d421de3f26` |
| 事業1–15 P631 | `3bde16d00fc510eb582c23283532171ca93733e5` | `d39e1921ddc425c5b212f0ccaee8d2feb18d4346` | `codex/returns/businesses-1-15.md` | `04bb39380ac9895a16b0981f6c7c5a992f111acb` |
| 事業16–50 P631相当 | `2f5ae5c2f084d957b6a87fc50e93d85c219f29a8` | `25df1e3505fa534f5c26da243c7855623f2bf962` | `codex/returns/businesses-16-50.md` | `600ea83e80b578553fe2f25125bb22f71f26bd40` |
| 事業51–100代替 P677相当 | `afe60b5fb64ea14186c0c548c5e321e8ad7e0187` | `844e3ed5a30dcbbaf629a2b13ff1c7d0600bbd1a` | `codex/returns/businesses-51-100.md` | `f1383a8342e8e41431579ff5aa03d2b0242a08ca` |
| 商業 P622 | `24eb27451c65cba4d2879285f8e88cf1a82f51de` | `9859d98e7f7f72a5f8ad3fb223fff307a3d033d8` | `codex/returns/commercial.md` | `74a0d5f4907f5a9f68ea297a705f50afd4ba01f8` |
| CORE P644 | `d822947b01ce34cda226e2ed36be535399072cb3` | `31020987f797444abd42cec887a832a1beca07e4` | `codex/returns/core.md` | `213b07f3049e3eb694d763b6faf256bfa55918ee` |

Raw commit objects were rehashed (`git cat-file commit | git hash-object -t commit --stdin`), parent and changed path checked, and each path's tree blob was compared with `git hash-object` of its content. All six commit and blob hashes matched the listed object IDs.

## 本文確認と証拠境界

- **HQ P621検証:** P613のBuild SHA対応、指定された `95e01…` と実際の集約履歴を区別している。P210 cutoff表とClarify項目4を確定する原典は未取得。
- **事業1–15 P631:** B04価格決定、承認者、現任責任者、claim/権限receipt、保管者・正規経路はNot retrieved/UNKNOWN。価格決定・照会送信なし。
- **事業16–50 P631相当:** E15/U15の345行由来の旧表示と346行の取消済状態が併存。承認・編集ゲートは未承認。custodian、canonical、B20 key/crosswalk、U1/U2、権限、receipt、同一取引IDの入金証拠はNot retrieved/UNKNOWN。P613見出し番号差は未解決。
- **事業51–100代替 P677相当:** goal-reset/42、14原票、6対象割当・現任者台帳の根拠は未取得。宛先確定0/6はUNKNOWNであり、不存在を意味しない。外部送信・納品なし。
- **商業 P622:** P386承認一覧・対象原票/locator・実担当/権限・scopeに合う公式event/日付・件数内訳・同一取引IDの入金証拠はNot retrieved/UNKNOWN。0件とは推定しない。
- **CORE P644:** goal-reset/34、個人custodian/claim/locatorはNot retrieved/UNKNOWN。Windows原票30/30・11群は未取得、receipt 0件。取得済み2/5群という記載の一次証拠は未確認、CMD1020はBLOCKED。

## 巡回613のBuild SHA・本文特定

報告された `3dab5fb5229ce241b1543faaf92e82b7d891f56c` はobjectとして存在しない（`git cat-file -t`で取得不可）。実在するcommitは `3dab5fb5229ce241b1543faaf92e82b7d801f56c`。そのraw objectを再hashして一致し、parentは `76b5d552875220022725e36d2e94fc600836b9ad`、subjectは `Aggregate patrol 613 lane verification`。変更pathはBuild集約記録、patrol-612、registry、stability ledgerの4件であり、独立した `patrol-613.md` はtracked files内にない。

指定 `95e01cd715b1a84d9c69e922c6d077c1881c315b` は実在するcommitだが、subjectは `Record patrol 612 late lane movements`、parentは `137f77f094303073bb2873228117d2a0ede82064`。HQ P621の記録と履歴から、これは巡回612後着refの記録であり、巡回613完了本文ではない。したがって613の独立完了本文と正規報告SHAの対応は未特定・未解決のまま残す。存在しないSHAを実在値へ黙って置き換えず、上記の1文字差を記録した。

## 事業16–50先端差

巡回614開始時は実測 `ed29685db04789acad3b81062cc96c4b5d4fa548`、依頼値は `25df1e3505fa534f5c26da243c7855623f2bf962`。巡回614で両方を確認し、25dfがed296の直接の子であることを記録済み。今回の開始cutoff `2f5ae5…` は25dfをparentとし、指定cutoffと実測値も一致する。従って今回の開始値に差はない。以前のed296/25dfの観測差は親子関係で説明できる範囲まで確認済みだが、元画面上での転記経路は未取得。

## 読了後のref移動

読了後の `git ls-remote` で以下の前進を観測。commit本文はこのcutoffでは開いておらず、SHAのみ・本文未読・未検証として次回へ分離する。

| lane | verified cutoff | later tip (SHA-only) |
|---|---|---|
| 事業1–15 | `3bde16d00fc510eb582c23283532171ca93733e5` | `65010561eb527e75572fcd1475232423d3b7b686` |
| 事業51–100代替 | `afe60b5fb64ea14186c0c548c5e321e8ad7e0187` | `ef27717ef386dad94df1322d1cb4d16827de88e6` |

その測定時点ではHQ `68ab90027aba684f366f7394322013bd05d9fe44`、事業16–50 `2f5ae5c2f084d957b6a87fc50e93d85c219f29a8`、商業 `24eb27451c65cba4d2879285f8e88cf1a82f51de`、CORE `d822947b01ce34cda226e2ed36be535399072cb3` は開始cutoffから不変。push後の再測定値は本記録の末尾およびbuild-out indexに追記する。

## 維持事項・残件

STOP/HOLD50維持。外部送信・応募・投稿・納品なし。ChatGPT定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致、Clarify項目4、P613独立本文/SHA対応、事業16–50見出し番号差、B51独立read log、B04/P386/CORE原票・権限・receipt、同一取引ID入金、本人労力の一次証拠は未解決またはNot retrieved/UNKNOWN。

**やりのこしたことは？** 後着B1–15・代替refの本文照合、P613独立完了本文と正規SHAの取得、P210/Clarify4の原典、B16 P613差の根拠、B51独立read log、B04/P386/COREの原票・権限・receipt、入金と労力の取引証跡取得。

## push後の先端測定（SHA-only）

push後の `git ls-remote` でBuild `87e9854745c6a473d95374979d7f5f6a549750a5` を確認。直前の読了後測定からさらに以下が進行していた。各後着本文は今回未読・未検証。

- 経営HQ: `05993130a240c19a37038ab447d1e79659694b86`
- 事業16–50: `f349c89630d85cf5528d4f9b8750e4596320bc8f`
- 商業: `138ae879b29f35c7bad240b21983b8eb4c718ca7`
- CORE: `a48c9b96e2325a41378540bac1149a089c6c7dc3`

B1–15 `65010561eb527e75572fcd1475232423d3b7b686` とB51代替 `ef27717ef386dad94df1322d1cb4d16827de88e6` は先の読了後測定から不変だが、cutoff本文照合対象より後着のためSHA-only・未読・未検証を維持する。Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` とmain `a1644a1d8de6782ea75cea07f8a26602598bc80d` は測定時点で不変。

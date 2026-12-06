# 巡回496 集約

## 開始時確認

- 巡回495完了本文：`4ac9f98da5241f86ec4c5a4bcc9b78afce12aa50`（2026-12-06 12:33:38、Worked 3m28s）。Git上で本文 `codex/returns/build-out/patrol-495.md`、親 `2af5664a6d9e313964566d35f52da2d8acb557e2`、blob `846f576651056e2c18a53eaf69ba68277eec0927` を確認し、blob hash-objectも一致。
- 作業開始時の `git ls-remote`：`codex/build-out` は `4ac9f98da5241f86ec4c5a4bcc9b78afce12aa50`。495報告SHAと一致。
- 指定された6レーンの締切SHAは、開始時の各 `codex/*-return` ls-remote値とすべて一致。fetch後にコミット・本文・親・変更ファイルを照合した。
- Git identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定。既存HEADの署名は同identity。

## 6レーン締切の照合

| レーン | SHA | 親commit | 本文path | blob |
|---|---|---|---|---|
| 経営HQ | `08334e45b7237cb954691abdf23563739d1b6d42` | `dd337db6a43844edf72a7df42482cbaccbceb5c6` | `codex/returns/hq.md` | `297d1e1ab14079d559564929910ee84aafa185ae` |
| 事業1–15 | `9600d7f2e1b44ed9bfd0ae569da10513df5cf311` | `97a92c5b47cc2adc5b214d9457d0347cafa8dd86` | `codex/returns/businesses-1-15.md` | `15fc94ee93220cc1b9ce52e62f0bfe83e73b2c25` |
| 事業16–50 | `5b33160aaead1672740894418fb221a21d9e8552` | `4ee4ccac6227892c012bd350bb8752b8962a0cff` | `codex/returns/businesses-16-50.md` | `d3ba41816788f64c046bc28a3e6402165f71b8af` |
| 事業51–100（代替） | `18fabdab330283959472994658622f92a7ec5108` | `0889b1fe06fe5daa193412f0de011dc1629ecb39` | `codex/returns/businesses-51-100.md` | `90a80d8744b4bd30959a1f226190eb5eb776a7ce` |
| 商業 | `13804c058f6e474ac965eb80e8d27c2084dd6630` | `6989b7419592b3a8040b4cadb54b3a5469b7d947` | `codex/returns/commercial.md` | `f641ca7a0a6a012ce60b5eb8f4559606ea551000` |
| CORE | `7a8c00f05cd7ee4417664947ba838d95ef414729` | `4ef06ec2c9a4760372de2910fbe807a6aed22110` | `codex/returns/core.md` | `f64224aae876c308b36c6d7b3ece74d087bc9a97` |

各commitのauthor/committerは指定identity。各commitは対応する返却文書への追記であり、表記のblobはGit treeのpathから確認。

## 本文照合の要点と未解決事項

- HQ P502は過去P501/P493のGit記録を追記。P210 cutoff表不一致、Clarify項目4、P466独立根拠などは未解決のまま。
- 事業1–15 P512はP466/HQ記載差の追跡を継続し、独立確認は未了。
- 事業16–50 P513はP509 tupleと文書参照を記録。P427/P454/P466の独立証拠は未取得。
- 事業51–100 P558は代替レーンの返却として記録。通常レーンの返却とは区別。
- 商業P503は照合記録を追記。P386、tracker、owner/date/sourceは未検証。
- CORE P525はWindows原票11群をすべて `Not retrieved`、CMD1020を `BLOCKED` と記録。「5 acquired/6 missing」との不整合も未解決。
- 巡回494で追跡されていたHQ P500 (`6660e75e41cd3c3c4507094052397bdd84552710`) はHQ P501 (`dd337db6a43844edf72a7df42482cbaccbceb5c6`) の親として確認。P501本文にP500の完全SHAとtupleがあり、Gitオブジェクトの系譜・記録は確認できた。P500自身の本文に自己SHAがない点は自己参照ではないためで、業務原票やHQ独立証拠を得たことにはならない。
- 事業1–15 P510 (`56c728cb9638bcf25555f27a130472cdf94e87aa`) はP511 (`97a92c5b47cc2adc5b214d9457d0347cafa8dd86`) の親として確認。P511本文にP510の完全SHA、親、subject、path/blob tupleが記録され、Git記録上の食い違いは追跡できた。業務原票など独立証拠は未取得。

## 締切後の進行分

読了・締切照合とは別に、後続refが進んでいることをls-remoteで観測。これらはSHAのみを記録し、本文未読・未検証として集約根拠に使用しない。

- HQ `b74e237cd8d78f17474b4d833c7a7fc94c4c54e7`
- 事業51–100（代替） `417aff2b60e3a0fe2908de68fe472695970352ee`
- 商業 `95aead2acf4e10be5e5d0b6fa05ca843073393bf`

他の3レーンの再測定先端は締切SHAと同じ。後続の本文は未取得。

## 維持事項

STOP・HOLD50を維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得情報を推測で補っていない。

やりのこしたこと：P210の訂正原典、Clarify項目4の訂正原典、P466等の独立根拠・業務原票、通常B51レーン、商業P386/tracker証跡、Windows原票11群とCMD1020証跡の取得・独立照合。

# 巡回497 集約

## 前回本文と開始時先端

巡回496完了本文 `e2f91b95b81748c072e3a673e33a3cedfde62bbc` を実読した。commit parentは `4ac9f98da5241f86ec4c5a4bcc9b78afce12aa50`、subjectは `Aggregate patrol 496 lane returns`、pathは `codex/returns/build-out/patrol-496.md`、blobは `e3c9278dc968690e26ab5f4b07e2a0f71b32491c` で、本文hash-objectと一致した。開始時 `git ls-remote` のBuild先端 `e2f91b95b81748c072e3a673e33a3cedfde62bbc` は巡回496の報告SHAと一致。

開始時に測定した6レーン先端も、今回指定の締切SHAとすべて一致した。各commitをfetch後に、親・subject・author/committer・変更path・tree blobを確認し、blob内容のhash-objectも再計算して一致した。

## 締切6件のGit実体

| レーン | SHA | parent | subject | path | blob |
|---|---|---|---|---|---|
| HQ | `b74e237cd8d78f17474b4d833c7a7fc94c4c54e7` | `08334e45b7237cb954691abdf23563739d1b6d42` | `Record HQ patrol 503 verification` | `codex/returns/hq.md` | `7f35eb928ff00ccea58b79ec107c66635832ba7a` |
| 事業1–15 | `af453b7d764627746422afe656c9ffc31a4f7f6e` | `9600d7f2e1b44ed9bfd0ae569da10513df5cf311` | `Record patrol 513 P466 discrepancy follow-up` | `codex/returns/businesses-1-15.md` | `3ec18739aee994865d4fd0471b471dc782802691` |
| 事業16–50 | `1b1599d10e64dca71a91d5fe27315a83365e046b` | `5b33160aaead1672740894418fb221a21d9e8552` | `Record patrol 514 verification` | `codex/returns/businesses-16-50.md` | `dcd55fa53ad5d7b5ee8bc55bda3b88bdb684caad` |
| 事業51–100（代替） | `417aff2b60e3a0fe2908de68fe472695970352ee` | `18fabdab330283959472994658622f92a7ec5108` | `Record businesses 51–100 patrol 559 verification` | `codex/returns/businesses-51-100.md` | `58e90d5839484c1dfb6c1e610af5ecb9aa44dd70` |
| 商業 | `95aead2acf4e10be5e5d0b6fa05ca843073393bf` | `13804c058f6e474ac965eb80e8d27c2084dd6630` | `Record patrol 504 reconciliation` | `codex/returns/commercial.md` | `480436dd94f71078a5cb0f96a0221a7591d86aab` |
| CORE | `5d212ffe2c3c322414ee92ff926326dd5a9151e1` | `7a8c00f05cd7ee4417664947ba838d95ef414729` | `Record patrol 526 evidence reconciliation` | `codex/returns/core.md` | `610cdadde56a8896dac4a188cfd560819978b145` |

6 commitすべてのauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。各commitは対応レーンの返却markdownのみを変更していた。

## 本文照合と前回後着分

- HQ P503：P502本文とBuild P495実体・記録を照合した記録。P210/Clarify #4、P466/HQ記載差等は訂正原典・独立証拠なしで未解決。
- 事業1–15 P513：P466/HQ記載差を追跡。HQ本文に自部門P466 SHAがないことを記録し、HQ直接確認は未確認のまま。別レーンの記載をHQ確認済みに読み替えていない。
- 事業16–50 P514：Build P495等の収載を照合し、HQ P427/P454/P466の独立検証は未了としている。
- 事業51–100 P559：前回巡回496で後着・未検証と分離された `417aff2b60e3a0fe2908de68fe472695970352ee` の本文を今回読了。P558本文・parent・path/blobを確認し、代替laneの記録として照合した。通常B51 laneの証拠ではない。着信画面との独立突合は未確認。
- 商業P504：前回後着ref `95aead2acf4e10be5e5d0b6fa05ca843073393bf` の本文を読了し、親・path/blobを確認。P386、正規tracker、custodian/ACL、公式照合日は未検証。
- CORE P526：前回後着ref `5d212ffe2c3c322414ee92ff926326dd5a9151e1` の本文を読了し、親・path/blobを確認。Windows原票群1–11はすべて `Not retrieved`、CMD1020は `BLOCKED`。取得5群／未取得6群の記載差も未解決。
- HQ P503は巡回496で後着として分離したHQ refの本文照合を完了。P466/HQの独立根拠は未取得。

## 読了後に進んだref

本文照合後の再 `git ls-remote` では、B51代替が `1d8fc4234769cd03b740f8255fe48e09cc85cc41` に進んでいた。これはSHAのみの観測であり、本文未読・未検証。今回の集約根拠に含めない。他5レーンは締切SHAから前進なし。

## 維持事項・やりのこし

STOP・HOLD50維持。対外送信なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典なしで未解決。未取得情報を推測で補っていない。

やりのこしたこと：P210とClarify項目4の訂正原典、P466/HQ等の独立根拠・業務原票、通常B51 lane、商業P386/tracker証跡、Windows原票群1–11とCMD1020証跡の取得・独立照合。後着B51代替 `1d8fc4234769cd03b740f8255fe48e09cc85cc41` の本文照合。

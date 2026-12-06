# 巡回522 — 巡回521分離refの本文照合と6レーン集約

## 前回本文と開始時先端

巡回521完了本文の報告SHA `fa27140f2c71ae51f8fd7bad59025064cd15a553` を実読してGit実体と照合した。Build commitは `fa27140f2c71ae51f8fd7bad59025064cd15a553`、parent `98d8ec8d77f84d22aabec26776320e1b38a0b24e`、subject `Aggregate patrol 521 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-521.md` のtree blob `2815e2e47bcb044c50ca4b859b30f6cc2b93d8ce` は `git hash-object` 再計算値と一致した。

開始時 `git ls-remote` のBuild先端 `fa27140f2c71ae51f8fd7bad59025064cd15a553` は巡回521の報告SHAと一致した。作業開始時にgit identityを指定値へ設定し、実測後にfetchした。6 laneの先端は依頼の各SHAと一致した。

## 6レーン本文・parent・path/blob

各commit本文、parent、subject、author/committer、変更pathを照合して返却本文を実読した。各commit treeのblob IDと、commit時点のpath内容を `git hash-object --stdin` で再計算した値は6件すべて一致した。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `fe3d87b0999af4dbb6da9f12ba3a8b71929761bf` | `e6d742f36d9de558729c4338a34acf5608c5eab2` | `Record HQ patrol 528 verification` | `codex/returns/hq.md` / `b8b477cabb17d28fd88abcbeb9fe485cefe233d3` |
| 事業1–15 | `1c9c47c9bed5195fcbe166a0169809cb32c39e6d` | `c21f563807745f5ce9bfceb6cd14e3d12cb42054` | `Record patrol 538 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `17713b448646dc5bbba907014c82239caf62a25d` |
| 事業16–50 | `37511efca32f38cb7b75df1eaecab567defc52d5` | `97d9fad20f57fb9a4936fb2a9360e9997fb0f342` | `Record patrol 539 reconciliation` | `codex/returns/businesses-16-50.md` / `f63480b959a7e7ad3dcc0b48a80ccdc3e6938850` |
| 事業51–100（代替） | `c7ab34ae100e3d9a16fc66e0b2616930babffcaf` | `2c28fb6c39dc1f3b2a511875875301974f25ea2d` | `Record businesses 51–100 patrol 584 verification` | `codex/returns/businesses-51-100.md` / `05c1b78863505e584c9b2d5e44f45914d1646c08` |
| 商業 | `3442a9f76a251ef17ad00fbf4544a461278bf4f0` | `8fcdd73dbed67cf1b84b185c4f67ecca229b1b53` | `Record patrol 529 reconciliation` | `codex/returns/commercial.md` / `3a9105d7089a58cc0d414c4bc088795966c61cd2` |
| CORE | `846a347ab926632e8838c44116c93caba87392b8` | `a8bbe7ead72568b18c9fb88fd4e9dda6f93fec32` | `Record patrol 551 evidence reconciliation` | `codex/returns/core.md` / `ceb3abc7ef5174c696b06ca7de075fea88745f14` |

全6件のauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。

## 巡回521で分離された後着6 ref

巡回521でSHA-only・本文未読・未検証として分離されたHQ `fe3d87b0999af4dbb6da9f12ba3a8b71929761bf`、事業1–15 `1c9c47c9bed5195fcbe166a0169809cb32c39e6d`、事業16–50 `37511efca32f38cb7b75df1eaecab567defc52d5`、B51代替 `c7ab34ae100e3d9a16fc66e0b2616930babffcaf`、商業 `3442a9f76a251ef17ad00fbf4544a461278bf4f0`、CORE `846a347ab926632e8838c44116c93caba87392b8` の6 refは、今回本文まで照合済みに更新した。

## 本文に記載された留保

- HQ P528はP466/HQの直接・独立証拠や権威ある収載根拠を確認できておらず、P518・P519とのref記載差も未解決としている。
- 事業1–15 P538のP466追跡は別laneの記録で、HQ側の直接確認に読み替えない。HQ本文中のP466完全SHA出現なしを理由に未確認を維持。
- 事業16–50 P539はP427/P454/P466、P514/P513 cutoff差、P210・Clarify項目4等を未解決としている。
- B51 P584は代替laneの記録。通常lane、原票、QAの確認とは扱わない。
- Commercial P529はP386未検証、正規tracker/custodian・公式照合日未取得のまま。
- CORE P551はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` と記録。「取得5群」との差を説明する一次原票・receiptは未取得。

今回の確認範囲は返却本文、commit metadata、parent/path/blob整合性および本文に書かれた留保。独立業務原票、receipt/QA、正規trackerは別途認証していない。未取得情報は推測で補っていない。

## 読了後のref進行

6本文の読了直後の `git ls-remote` ではBuildおよび6 laneとも開始時SHAからの前進は観測されなかった。コミット準備時の再測定では、HQ `c1d3e2d2cc7fd551305c59335b65119448d4c5d1`、事業1–15 `6865a247161450c779058a55c16eb79cc69355ac`、事業16–50 `1587a57d4a5d562f6e502e8c086e6b12dd776097`、B51代替 `880657b695230cd12a8ebd12772f8e7112d1c2fc`、商業 `c0cd3a0b83a27f2637d4d62fb7d63e9293397a1e`、CORE `bae0636f9c3295e32f1deb3a6106eaa3970fb149` が後着として前進。Buildは `fa27140f2c71ae51f8fd7bad59025064cd15a553` のまま。後着6 refはSHAのみを記録し、本文未読・未検証として分離する。今回の照合根拠に算入しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。

**やりのこしたことは？（巡回522）** P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差とP466/HQ収載差を説明する権威記録、HQ独立原票・owner/claim・receipt/QA、B51通常lane、Commercial P386と正規tracker/custodian/公式照合日、Windows原票群1–11とCMD1020一次根拠、「取得5群」の説明原票、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。

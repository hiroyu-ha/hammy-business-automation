# 巡回523 — 巡回522後着6 refの本文照合・集約

## 前回本文と開始時Build先端

巡回522完了本文（報告SHA `d9228ed5bbe283e08b87fd5fc5e7201af6d2a5fb`）を実読した。開始時 `git ls-remote` の `codex/build-out` 先端も `d9228ed5bbe283e08b87fd5fc5e7201af6d2a5fb` で一致した。前回commitはparent `fa27140f2c71ae51f8fd7bad59025064cd15a553`、subject `Aggregate patrol 522 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。前回本文 `codex/returns/build-out/patrol-522.md` のtree blob `51d73a391b44e837384511ab63f5e8c7e5c8f96b` と `git hash-object` 再計算値が一致した。開始時に指定identityを設定し、ls-remote測定後に各refをfetchした。

## 6レーンの本文・Git実体照合

開始時の各レーン先端は依頼SHAと一致。各返却本文を実読し、commit、parent、subject、author/committer、変更pathを確認した。各commit treeのpath blobと、commit時点の内容から再計算したblob IDも一致した。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `c1d3e2d2cc7fd551305c59335b65119448d4c5d1` | `fe3d87b0999af4dbb6da9f12ba3a8b71929761bf` | `Record HQ patrol 529 verification` | `codex/returns/hq.md` / `643615d44c41db03afebec0da7a8a7f3a2e521a9` |
| 事業1–15 | `6865a247161450c779058a55c16eb79cc69355ac` | `1c9c47c9bed5195fcbe166a0169809cb32c39e6d` | `Record patrol 539 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `7af5a64f3540411ab5e03d1fda793f41ed851f48` |
| 事業16–50 | `1587a57d4a5d562f6e502e8c086e6b12dd776097` | `37511efca32f38cb7b75df1eaecab567defc52d5` | `Record patrol 540 reconciliation` | `codex/returns/businesses-16-50.md` / `34314e30da24a6c1acbc09b95851f5441e9d6776` |
| 事業51–100（代替） | `880657b695230cd12a8ebd12772f8e7112d1c2fc` | `c7ab34ae100e3d9a16fc66e0b2616930babffcaf` | `Record businesses 51–100 patrol 585 verification` | `codex/returns/businesses-51-100.md` / `a47199bf4787e8d2e9578542889c3973c463889d` |
| 商業 | `c0cd3a0b83a27f2637d4d62fb7d63e9293397a1e` | `3442a9f76a251ef17ad00fbf4544a461278bf4f0` | `Record patrol 530 reconciliation` | `codex/returns/commercial.md` / `f4a03ca9d32c500dd5605645cc747153aa7aa3e2` |
| CORE | `bae0636f9c3295e32f1deb3a6106eaa3970fb149` | `846a347ab926632e8838c44116c93caba87392b8` | `Record patrol 552 evidence reconciliation` | `codex/returns/core.md` / `3a3d5de8e7b373f1f983e85e504c35f3f57daa89` |

全6件のauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。対象は各refの当該時点の返却本文とGit metadataであり、独立業務原票を認証したものではない。

## 巡回522で未検証とされた6 ref

巡回522で読了後SHA-only・本文未読・未検証として分離された上記6 refについて、今回本文照合を完了した。確認結果と留保は次のとおり。

- HQ P529はP466/HQの直接・独立証拠と権威ある収載根拠を確認できず、P518/P519等のref記載差も未解決。
- 事業1–15 P539のP466追跡は別lane証拠であり、HQ側の直接確認に読み替えない。HQ P528本文にP466完全SHAは見当たらないとの記録。
- 事業16–50 P540はP427/P454/P466の独立根拠、P514/P513開始SHA差、P210・Clarify項目4を未解決として維持。
- B51 P585相当は代替laneのみ。通常lane、業務原票、QAの確認とは扱わない。
- 商業P530はP386未検証。正規tracker/custodian・公式照合日の証跡は未取得。
- CORE P552はWindows原票群1–11が `Not retrieved`、CMD1020が `BLOCKED`。「取得5群」との差を解消する一次原票・receiptも未取得。

## 読了後のref進行

読了後の `git ls-remote` ではBuildは `d9228ed5bbe283e08b87fd5fc5e7201af6d2a5fb` のまま。最初の読了後測定でHQ `73fd0e92b01ccfa171bfe81ed751beabe7f5ce6d`、B51代替 `7a25c11a08ec356d959a80165eb60c5c09e08b1b`、商業 `bf5b5852de491174e94f9d67c4c9adcfa36c55db`、CORE `74148df4bc913db6ae58533740043f09fd367fb6`、コミット前の2回目の再測定で事業1–15 `7a456d6502bc9f5bc31db3332ad367db43ce3053` に加え、事業16–50 `a394b5880b0b7b3c38a3735783bc8a84cf8716ba` も前進した。後着6件（HQ `73fd0e92b01ccfa171bfe81ed751beabe7f5ce6d`／B1 `7a456d6502bc9f5bc31db3332ad367db43ce3053`／B16 `a394b5880b0b7b3c38a3735783bc8a84cf8716ba`／B51代替 `7a25c11a08ec356d959a80165eb60c5c09e08b1b`／商業 `bf5b5852de491174e94f9d67c4c9adcfa36c55db`／CORE `74148df4bc913db6ae58533740043f09fd367fb6`）はSHA-only、本文未読・未検証として分離し、本集約の根拠に算入しない。

## 維持事項・残件

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回523）** 読了後の6 ref（HQ/事業1–15/事業16–50/B51代替/商業/CORE）の本文照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差とP466/HQ収載差を説明する権威記録、HQ独立原票・owner/claim・receipt/QA、B51通常lane、Commercial P386と正規tracker/custodian/公式照合日、Windows原票群1–11・CMD1020一次根拠、「取得5群」の説明原票、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録の確認が残る。

# 巡回524 — 巡回523分離refの本文照合・6レーン集約

## 前回本文と開始時Build先端

巡回523完了本文の報告SHA `252aa57a1a2cff348f8549a5bf4428debeb5aceb` を実読し、本文の対象語確認も再確認した。セレブリックス関連語（SBN・ダスキン・NTT西日本・J-オイルミルズ・MJH・PXT・セレブリックス）は本人の作業として現れず、強化14は非該当のまま。開始時 `git ls-remote` 実測のBuild先端も `252aa57a1a2cff348f8549a5bf4428debeb5aceb` で一致した。前回Build commitのparentは `d9228ed5bbe283e08b87fd5fc5e7201af6d2a5fb`、subject `Aggregate patrol 523 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。前回本文 `codex/returns/build-out/patrol-523.md` はtree blob `1581a8c0bda943c918956acc46c22cbeda7652e9`、`git hash-object`再計算値も同じ。指定identityを設定し、ls-remote後に各refをfetchした。

## 指定6 refの本文・Git実体照合

依頼記載の6 SHAは、開始時のls-remote実測と一致した。返却本文を実読し、commit・parent・subject・author/committer・変更pathを確認。tree blobとcommit時点の本文内容から再計算したblob IDも一致した。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `73fd0e92b01ccfa171bfe81ed751beabe7f5ce6d` | `c1d3e2d2cc7fd551305c59335b65119448d4c5d1` | `Record HQ patrol 530 verification` | `codex/returns/hq.md` / `e9026c556dc123676c74ef754a0e9b6d4bc834ec` |
| 事業1–15 | `7a456d6502bc9f5bc31db3332ad367db43ce3053` | `6865a247161450c779058a55c16eb79cc69355ac` | `Record patrol 540 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `9d62e8f82721651e3f0add7e928ba5f41307ac7b` |
| 事業16–50 | `a394b5880b0b7b3c38a3735783bc8a84cf8716ba` | `1587a57d4a5d562f6e502e8c086e6b12dd776097` | `Record patrol 541 reconciliation` | `codex/returns/businesses-16-50.md` / `d75e03932ef92b39b45011836cbb9e0b1a6ff02e` |
| 事業51–100（代替、P586） | `7a25c11a08ec356d959a80165eb60c5c09e08b1b` | `880657b695230cd12a8ebd12772f8e7112d1c2fc` | `Record businesses 51–100 patrol 586 verification` | `codex/returns/businesses-51-100.md` / `f401b135dff15ff1fff086fc599a84807eb35b07` |
| 商業 | `bf5b5852de491174e94f9d67c4c9adcfa36c55db` | `c0cd3a0b83a27f2637d4d62fb7d63e9293397a1e` | `Record patrol 531 reconciliation` | `codex/returns/commercial.md` / `b972d28f1059591165dc1448f038d744337b65cb` |
| CORE | `74148df4bc913db6ae58533740043f09fd367fb6` | `bae0636f9c3295e32f1deb3a6106eaa3970fb149` | `Record patrol 553 evidence reconciliation` | `codex/returns/core.md` / `32a556c35043384e06e0f32906d48c990942668f` |

6件すべてのauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。この照合はGit上の返却本文と履歴の確認であり、独立業務原票を認証したものではない。

## 開始時に観測したB51代替の実測最新先端

開始時の `git ls-remote` ではB51代替refは指定されたP586 `7a25c11a08ec356d959a80165eb60c5c09e08b1b` より先へ進んだ `53a3e82e2a890fb56841f966b6b67b4446741098` だった。依頼の指定SHA P586を照合したうえで、この開始時実測先端P587相当も本文・Git tupleを追加照合した。commit parent `7a25c11a08ec356d959a80165eb60c5c09e08b1b`、subject `Record businesses 51–100 patrol 587 verification`、変更path `codex/returns/businesses-51-100.md`、tree blobと再hashはいずれも `1a8d4064bd040a1d224f33fab6363af5131adb80`。author/committerも指定identityと一致した。P587本文はP586の親・本文blobを確認した記録、構築P523でのP586本文照合は未確認と記載している。B51は代替laneの記録であり、通常laneや独立業務証跡に読み替えない。

## 巡回523で分離された6 refの照合結果

巡回523で本文未読・未検証として分離された6 refすべてを、今回本文まで確認済みに更新した。HQ P530はHQ P466の直接証拠・権威収載根拠が未取得で、P518/P519等の記載差も未解決。事業1–15 P540のP466追跡は別lane証拠でありHQの直接確認へ読み替えない。事業16–50 P541はP427/P454/P466根拠、P514/P513開始SHA差、P210・Clarify項目4を未解決として維持。B51 P586/P587相当は代替laneのみ。商業P531はP386未検証、正規tracker/custodian・公式照合日も未取得。CORE P553はWindows原票群1–11がNot retrieved、CMD1020はBLOCKEDで、「取得5群」の差を解消する一次原票・receiptも未取得。

## 読了後のref進行

読了後測定ではBuildは `252aa57a1a2cff348f8549a5bf4428debeb5aceb` のまま。HQ `b4492f806c29f905e96b12d331f54c7e58337198`、商業 `c85aea095126ce749cd5286c2efcebf665bd203b`、CORE `595e26581f2c3b37dea68f16f16de992aedb40a6` が前進したSHA-only ref。コミット前の再測定で事業16–50 `8cae46ecc69c89a9e6b25a8e05717676b25358d8`、さらに次の再測定で事業1–15 `c80f8787d7e22f32c9549675363b8358c8176b3f` も前進した。最終確認時点の後着5件（HQ `b4492f806c29f905e96b12d331f54c7e58337198`／B1 `c80f8787d7e22f32c9549675363b8358c8176b3f`／B16 `8cae46ecc69c89a9e6b25a8e05717676b25358d8`／商業 `c85aea095126ce749cd5286c2efcebf665bd203b`／CORE `595e26581f2c3b37dea68f16f16de992aedb40a6`）は本文未読・未検証として今回の照合根拠から分離する。B51代替 `53a3e82e2a890fb56841f966b6b67b4446741098` は変化なし。

## 維持事項・残件

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回524）** 読了後のHQ `b4492f806c29f905e96b12d331f54c7e58337198`、事業1–15 `c80f8787d7e22f32c9549675363b8358c8176b3f`、事業16–50 `8cae46ecc69c89a9e6b25a8e05717676b25358d8`、商業 `c85aea095126ce749cd5286c2efcebf665bd203b`、CORE `595e26581f2c3b37dea68f16f16de992aedb40a6` の本文照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差・P466/HQ収載差を説明する権威記録、HQ独立原票・owner/claim・receipt/QA、B51通常lane、Commercial P386と正規tracker/custodian/公式照合日、Windows原票群1–11・CMD1020一次根拠、「取得5群」の説明原票、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録の確認が残る。

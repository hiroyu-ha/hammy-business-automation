# 巡回525 — 巡回524後着refの本文照合・6レーン集約

## 前回完了本文と開始時Build先端

巡回524完了本文（報告SHA `f259b73efc2259ea2daf32d18f6f8027c3fc4885`）を実読した。今回開始時に `git ls-remote` で実測した `codex/build-out` 先端も `f259b73efc2259ea2daf32d18f6f8027c3fc4885` で一致した。前回のBuild commitは parent `252aa57a1a2cff348f8549a5bf4428debeb5aceb`、subject `Aggregate patrol 524 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。前回本文 `codex/returns/build-out/patrol-524.md` は blob `a3d95b4fc6dd9075b6b3f478b35dc1959f6f0e12` で、本文を含むGit実体と整合した。指定identityを設定し、先端測定後に各laneをfetchした。

今回の開始時ls-remote実測はHQ `b4492f806c29f905e96b12d331f54c7e58337198`、事業1–15 `c80f8787d7e22f32c9549675363b8358c8176b3f`、事業16–50 `8cae46ecc69c89a9e6b25a8e05717676b25358d8`、事業51–100代替 `4be966d0b484aace0370ed46c2e1786d45817590`、商業 `c85aea095126ce749cd5286c2efcebf665bd203b`、CORE `595e26581f2c3b37dea68f16f16de992aedb40a6`。依頼に記載されたB51 SHA `53a3e82e2a890fb56841f966b6b67b4446741098` より開始時実測先端 `4be966…` が進んでいたため、依頼SHAと実測先端の両方を本文照合した。

## 強化14

巡回524完了本文を再確認した。セレブリックス／SBN／ダスキン／NTT西日本／J-オイルミルズ／MJH／PXTは強化14の確認対象として挙げられているだけで、本人の作業・活動主題としては現れていないとの記録であり、非該当を維持する。

## 6レーンの本文・親commit・path/blob照合

指定された6件について返却本文を実読し、commit・parent・subject・author/committer・変更pathを確認した。各pathのcommit tree blobと本文の再hashは一致した。

| レーン | 照合したcommit | parent | subject | path / blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `b4492f806c29f905e96b12d331f54c7e58337198` | `73fd0e92b01ccfa171bfe81ed751beabe7f5ce6d` | `Record HQ patrol 531 verification` | `codex/returns/hq.md` / `22773654ebe41bf1206aac16806b7ec320a6b97a` |
| 事業1–15 | `c80f8787d7e22f32c9549675363b8358c8176b3f` | `7a456d6502bc9f5bc31db3332ad367db43ce3053` | `Record patrol 541 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `ea1c964d2969eea06739f8d215383d60dd834be0` |
| 事業16–50 | `8cae46ecc69c89a9e6b25a8e05717676b25358d8` | `a394b5880b0b7b3c38a3735783bc8a84cf8716ba` | `Record patrol 542 reconciliation` | `codex/returns/businesses-16-50.md` / `d27492d74d72ecef6cf007d084c0abba6d61ae25` |
| 事業51–100（代替、依頼SHA） | `53a3e82e2a890fb56841f966b6b67b4446741098` | `7a25c11a08ec356d959a80165eb60c5c09e08b1b` | `Record businesses 51–100 patrol 587 verification` | `codex/returns/businesses-51-100.md` / `1a8d4064bd040a1d224f33fab6363af5131adb80` |
| 商業 | `c85aea095126ce749cd5286c2efcebf665bd203b` | `bf5b5852de491174e94f9d67c4c9adcfa36c55db` | `Record patrol 532 reconciliation` | `codex/returns/commercial.md` / `6db8587a287a967110ff0e283cca2e52cbf39e30` |
| CORE | `595e26581f2c3b37dea68f16f16de992aedb40a6` | `74148df4bc913db6ae58533740043f09fd367fb6` | `Record patrol 554 evidence reconciliation` | `codex/returns/core.md` / `b735c137a4bf96c7e2935d0ca41f168133959620` |

全ての対象commitでauthor/committerは指定identity `LPアトリエハマ <lpatorieham@gmail.com>`。B51開始時実測先端 `4be966d0b484aace0370ed46c2e1786d45817590`（P588相当）も追加で本文照合した。parentは依頼SHA `53a3e82e2a890fb56841f966b6b67b4446741098`、subject `Record businesses 51–100 patrol 588 verification`、変更path `codex/returns/businesses-51-100.md`、blob/再hash `96f85cb8a50abe92ad81ec298877708d9a09f9ae`、author/committerは同identity。これは代替laneの返却記録であり、通常laneや独立業務原票の証明には読み替えない。

## 巡回524で分離された5 refの照合結果

巡回524が本文未読・未検証として分離したHQ `b4492f…`、事業1–15 `c80f87…`、事業16–50 `8cae46…`、商業 `c85aea…`、CORE `595e26…` を本文・親・変更path/blobまで照合し、今回確認済みに更新した。内容上の未解決事項は維持する。HQではP518/P519等の記載差、P466の直接根拠・権威収載根拠が未取得。事業1–15のP466追跡は別laneの記載で、HQへの直接証拠ではない。事業16–50ではP210 cutoff表不一致とClarify項目4を含む根拠差が未解決。商業P386と正規tracker/custodian・公式照合日は未検証。COREのWindows原票群1–11はNot retrieved、CMD1020はBLOCKEDで、「取得5群」との差を解く原票・receiptは未取得。B51代替は代替laneの記録に留まる。

## 読了後のref進行（SHA-only・本文未読・未検証）

本文照合後の再測定ではBuild先端は `f259b73efc2259ea2daf32d18f6f8027c3fc4885` のまま。部門refはHQ `2119df1ec9fdbfabbd7afbdd05a14e0ea91d7197`、事業1–15 `f41e95226beb4d225c6ff81f01a30a0772b003e8`、事業16–50 `35060144d68b666724b24cc487b976034bf8a274`、事業51–100代替 `4be966d0b484aace0370ed46c2e1786d45817590`、商業 `a6ae2bce8b21ed46bfba10088f076c93216dd4e5`、CORE `7ff1ec7f53383e772a95390436be4e96b22dabe3`。この最終測定で依頼cutoffから前進していたHQ、事業1–15、事業16–50、商業、COREの5件はSHAのみを記録し、本文未読・未検証として本集約の証拠に含めない。B51の `4be966…` は開始時に本文照合済みで、読了後も同じSHA。

## 維持事項・残件

STOP・HOLD50を維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典がないため未解決のまま。未取得情報を推測で補っていない。今回のGit文書集約は独立監査、業務原票、receipt/QA、宛先側照合、7日安定性の新証拠ではないため、安定日数は加算しない。

**やりのこしたことは？（巡回525）** 読了後に前進したHQ `2119df1ec9fdbfabbd7afbdd05a14e0ea91d7197`、事業1–15 `f41e95226beb4d225c6ff81f01a30a0772b003e8`、事業16–50 `35060144d68b666724b24cc487b976034bf8a274`、商業 `a6ae2bce8b21ed46bfba10088f076c93216dd4e5`、CORE `7ff1ec7f53383e772a95390436be4e96b22dabe3` の本文照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・過去SHA出所差・P466/HQ収載差の権威記録、HQ独立原票・owner/claim・receipt/QA、B51通常lane、Commercial P386と正規tracker/custodian/公式照合日、Windows原票群1–11・CMD1020一次根拠、「取得5群」の説明原票、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録の確認。

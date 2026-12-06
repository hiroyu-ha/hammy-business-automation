# 巡回510 — 6レーン最新先端・後着ref照合

## 前回完了本文と開始時測定

巡回509完了commit `dbb631a7ba933c26324e1090f8ef49b0cbf404bb` を実読した。parentは `635828b4020836897f54352cb41a55dab9ffb91f`、subject `Aggregate patrol 509 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。完了本文 `codex/returns/build-out/patrol-509.md` のtree blobは `2d41a421e1514de5cb1d1f04138855c65bad575d` で、本文再hashも一致した。開始時 `git ls-remote` のBuild先端 `dbb631a7ba933c26324e1090f8ef49b0cbf404bb` はこの報告SHAと一致。作業開始時に指定Git identityを設定し、コミット前にgit logのauthor/committerを確認した。開始時実測後に関係refをfetchした。

## 開始時に実測した6レーン先端とGit照合

依頼文記載の先端SHAと開始時実測値が異なる場合は、開始時の実測値を当該時点の最新cutoffとして扱った。各返却本文を実読し、commit・parent・author/committer・subject・変更path・tree blobと文書再hashを照合した。下表のblobはすべてtree値と再hashが一致。

| レーン | 開始時実測commit | parent | subject | path | blob |
|---|---|---|---|---|---|
| 経営HQ | `3a2b68383f8060fe8d73f5a3365294e1b7aa17d0` | `bc2c894e0ea3145e2837c87bd6e784c778dc5a7b` | `Record HQ patrol 517 verification` | `codex/returns/hq.md` | `13e070faf1a5bbfdcc0cf0d428ef61f6014c4615` |
| 事業1–15 | `b6131ba0edc730e8b5f3d70efcf618882ba03301` | `34767ef0c7d2a2467165754c21dc4a4b430e2627` | `Record patrol 526 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `3573d069d4b41c3aa965a5ada8db0c34a6934895` |
| 事業16–50 | `2b8c7c6f02be6268a476a6242a6ca449aa7a8c62` | `fd711893b90f2d31a361cc772ab75b74a1ac59fb` | `Record patrol 527 reconciliation` | `codex/returns/businesses-16-50.md` | `b8fcf0bdb0293a6260639156f1d8d31e95cf1cdb` |
| 事業51–100（代替） | `6c228f10ae86c114afea64d02c1562484d6831b0` | `d3150fe3a8683cb7ea49f9c98306a347651660c4` | `Record businesses 51–100 patrol 573 verification` | `codex/returns/businesses-51-100.md` | `b0c87bcbec76114e135dfe81e9518bf2ec8b4f59` |
| 商業 | `0a6e7014a1c30ccb7e3e18c88713048f97daf16b` | `f0bb0feffbc748be08da2a755e7e144188c03802` | `Record patrol 518 reconciliation` | `codex/returns/commercial.md` | `951dbbb4bd7c81e93ee9f0e31ed438bedb353035` |
| CORE | `a551a29dfc3039c3c9ada8f4d8f2b01e4df83cf2` | `90f1bfdc0b5ed2493b4627deab77502dbf2ae4f4` | `Record patrol 539 evidence reconciliation` | `codex/returns/core.md` | `015a2d36358ce30658756b8fcd135e3cf582ae5f` |

## 依頼文記載SHAと巡回509後着4 ref

依頼文記載のHQ `bc2c894e0ea3145e2837c87bd6e784c778dc5a7b`、B51代替 `d3150fe3a8683cb7ea49f9c98306a347651660c4`、商業 `f0bb0feffbc748be08da2a755e7e144188c03802` は開始時実測先端より前のcommitだった。これらも履歴上のcommitとして本文を確認した。B1 `b6131ba0edc730e8b5f3d70efcf618882ba03301`、B16 `2b8c7c6f02be6268a476a6242a6ca449aa7a8c62`、CORE `a551a29dfc3039c3c9ada8f4d8f2b01e4df83cf2` は依頼文SHAと開始時実測先端が一致。

巡回509でSHAのみ・本文未読・未検証と分離された4 ref（B1 `b6131ba0edc730e8b5f3d70efcf618882ba03301`、B51代替 `d3150fe3a8683cb7ea49f9c98306a347651660c4`、商業 `f0bb0feffbc748be08da2a755e7e144188c03802`、CORE `a551a29dfc3039c3c9ada8f4d8f2b01e4df83cf2`）はいずれも実体のcommit・parent・path/blobと本文を照合した。すべて指定返却pathへの単一ファイル変更で、tree blobと本文再hashが一致。HQの依頼文SHA `bc2c…` は最新実測HQ `3a2b…` のparentであり、双方の本文を照合した。B51代替 `d315…` は最新実測 `6c228…` のparent、商業 `f0bb…` は最新実測 `0a6e…` のparentであり、それぞれ前段・最新段の本文を照合した。

本文で引き継いだ制約：P466/HQ直接確認は未確認。P514/P513およびP522/P523の開始SHA記載差は権威ある同時点ログがなく未解決。B51代替本文は通常B51レーンの証拠ではない。商業P386、正規tracker・custodian・公式照合日と独立業務原票は未取得または未確認。CORE Windows原票群1–11は`Not retrieved`、CMD1020は`BLOCKED`、「取得5群／未取得6群」の根拠も未取得。これらは未解決のまま保持し、別lane記載を独立証拠に読み替えていない。

## 読了後の先端再測定

読了後の`git ls-remote`ではBuild `dbb631a7ba933c26324e1090f8ef49b0cbf404bb`、HQ `3a2b68383f8060fe8d73f5a3365294e1b7aa17d0`、B51代替 `6c228f10ae86c114afea64d02c1562484d6831b0`、商業 `0a6e7014a1c30ccb7e3e18c88713048f97daf16b` は開始時のまま。事業1–15 `bc511a70a490f8daded58d0f7a5731c77c69df3a`、事業16–50 `0f1a675c309733b9a40d33694e72a34ce64557b3`、CORE `818411d4b5ade306efce72bd587c0f055fb01a5b` は読了後に進んでいたためSHAのみ記録し、本文未読・未検証として今回の照合から分離する。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回510）** P210 cutoff表不一致・Clarify項目4の訂正原典、P391/P390等の番号差・SHA出所差・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・tracker正本・custodian・公式照合日、Windows原票群1–11・CMD1020と「取得5群／未取得6群」の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録、読了後に進んだB1/B16/COREの3 ref本文照合。

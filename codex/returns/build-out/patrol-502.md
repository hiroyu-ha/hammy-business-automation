# 巡回502 — 6レーン返却のGit実体照合

## 前回本文・開始時先端

作業開始時の `git ls-remote` 実測 `codex/build-out` は `850e0c3e8185cd7010a966cb949f90ba38000852`。巡回501報告SHA `b89ab314ccd1a44b80e6e9b9041216a3e4e3ea2c` は、その時点のBuild先端と一致した。巡回501 commitはparent `850e0c3e8185cd7010a966cb949f90ba38000852`、path `codex/returns/build-out/patrol-501.md`、blob `59d61e7fc4c897efe176113604852a81c8f0f767`。本文を実読し、6部門の前回後着refなし、読了後前進なしとの記録を確認した。

作業開始時に実測した6レーンrefは、依頼記載の締切SHAと全件一致した。各SHAをfetchし、commit・parent・author/committer・subject・変更path、tree blobと本文の再hashを照合した。全6件は指定identity `LPアトリエハマ <lpatorieham@gmail.com>` によるcommitで、対応する返却文書1件のみを変更していた。tree blobと本文再hashは一致した。

## 締切6件の照合結果

| lane | commit | parent | subject | return path | blob（tree=再hash） |
|---|---|---|---|---|---|
| HQ | `c0062fb87395cb5122ce9b59cd0d5c48952f8e38` | `4ab99e8b8ae1b76d544ba7e795fffcd25659a850` | `Record HQ patrol 508 verification` | `codex/returns/hq.md` | `5eaf2c532c7773bdc2ccdd5533829b49b6f2a472` |
| 事業1–15 | `f83aeff4c343ff39e0e3375078dedb0943a701d1` | `2b9dfe94eb89a9179d5d0069839faa84f832d591` | `Record patrol 518 P466 follow-up` | `codex/returns/businesses-1-15.md` | `9783f2cf9f3bc78066f069a93ea7135817257385` |
| 事業16–50 | `35b0cd33d34394a8f2fc6779eba7fd6889aec160` | `c0c4fcfe499342b75da2b76512c9e3240b007e4d` | `Record patrol 519 self-review` | `codex/returns/businesses-16-50.md` | `2e883c73988e6102e3f6d4807b6361d52195b381` |
| 事業51–100（代替） | `034b77f10a7138cd2cb03e813c464f0ddf3a1b30` | `b34b632ab134824eb11544ab9f5835588caa4959` | `Record businesses 51–100 patrol 564 verification` | `codex/returns/businesses-51-100.md` | `500d1546e10631959a304c5e1a59c8988f9edcfc` |
| 商業 | `7e55bb4691dd48fe2c951bfcc23667873b138e57` | `25625f8fd1df34d9fdc555da79b0161dedd2082c` | `Record patrol 509 reconciliation` | `codex/returns/commercial.md` | `fbc6aeb35950967b2e8d2d10b7c1c47a5f637c9c` |
| CORE | `9798b375225f7ed8b73d0dea4e6b4cd480110fa1` | `a872e6a7358c13ed44362426d362e9dc9fd92214` | `Record patrol 531 evidence reconciliation` | `codex/returns/core.md` | `87a430fdcf65f80efe7dff86a825215d799657e9` |

## 本文内容と留保

- HQ P508はP507本文とBuild P500集約のGit実体照合を記録。P508自身も独立業務原票・owner/claim・receipt/QAの真正性・十分性を確認したものではないと区別している。
- 事業1–15 P518はP466/HQ記載差の追跡。HQ P506本文ではP466完全SHAを確認できず、HQ側の直接確認は未解決。別laneのBuild/B16記載をHQ確認に読み替えていない。
- 事業16–50 P519相当はP518自己点検。HQ P427/P454/P466の独立根拠・訂正原典は未確認として維持。
- 事業51–100代替P564はP563の自己点検。代替laneは通常B51 laneの証拠ではなく、通常lane・本部受信記録・独立資料は未確認。
- 商業P509はP508返却のGit実体を照合。商業P386未検証、正規tracker/custodian/公式照合日と業務原票は未取得。
- CORE P531はP530自己点検。Windows原票群1–11はすべて `Not retrieved`、CMD1020は `BLOCKED`。「取得5群／未取得6群」の差を説明する原票・receiptは未取得のまま。

## 後着ref・強化14

巡回501本文には後着refの分離記録はなかった。読了後に再測定した `git ls-remote` では、Buildは `b89ab314ccd1a44b80e6e9b9041216a3e4e3ea2c` のまま。事業1–15は `f83aeff4c343ff39e0e3375078dedb0943a701d1`、事業16–50は `35b0cd33d34394a8f2fc6779eba7fd6889aec160` で不変。HQ `2ab335eef48d6dd443f4cdd6e2482e37b61795ec`、事業51–100代替 `ff4a63fdd16743e110d27c2818ca196ec94484f2`、商業 `8b47e28bdd3e25aa35388f81effc40dcdd4f1fe7`、CORE `81fd6bed902c894918a5e1dc7a56b4439ffe2eb4` は締切照合後の前進refとしてSHAのみ記録し、本文未読・未検証と分離する。

強化14対象語の独立した本文判定は今回依頼されていないため、新たな該当／非該当判定は付していない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典なしで未解決。未取得は推測で補っていない。

**やりのこしたことは？（巡回502）** P210とClarify項目4の訂正原典、P391/P390・SHA出所差・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386と正規tracker/custodian/照合日、Windows原票群1–11とCMD1020、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。読了後ref4件の本文照合も次回に残る。

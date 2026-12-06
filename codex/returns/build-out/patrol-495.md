# 巡回495 — 巡回494後の6レーン照合とP500/P510追跡

## 前回完了本文と開始時先端

巡回494完了commit `2af5664a6d9e313964566d35f52da2d8acb557e2` をGit実体から確認した。parentは `4cd41181c09bdf22b9cb3c2707a15e38092c558d`、subjectは `Aggregate patrol 494 lane returns`。同commitの `codex/returns/build-out/patrol-494.md` tree blobとcommit内容の再hashは `23132484ef5e0a33da71a4b3ba5045888a078d6b` で一致した。開始時の `git ls-remote` 実測Build先端 `2af5664a6d9e313964566d35f52da2d8acb557e2` は巡回494報告SHAと一致した。開始時先端は実測値のみを使い、その後fetchした。git identityは `LPアトリエハマ <lpatorieham@gmail.com>` に設定した。

## 6レーン本文・parent・path/blob

指定6件のcommit、parent、subject、変更path、tree上の本文blob、commit時点の本文再hashを照合した。blob値はすべて一致し、author/committerはいずれも指定identityだった。追記型の各返却について、今回の追加本文を実読した。

| lane | commit / parent | subject | path / blob（tree = 再hash） | 確認内容 |
|---|---|---|---|---|
| HQ | `dd337db6a43844edf72a7df42482cbaccbceb5c6` / `6660e75e41cd3c3c4507094052397bdd84552710` | `Record HQ patrol 501 verification` | `codex/returns/hq.md` / `5f5660922892b66a87ede3a1774c5b70d149c281` | 巡回501。P500とBuild P493のGit照合を記録。P210・Clarify #4等は未解決。 |
| 事業1–15 | `97a92c5b47cc2adc5b214d9457d0347cafa8dd86` / `56c728cb9638bcf25555f27a130472cdf94e87aa` | `Record patrol 511 P466 discrepancy follow-up` | `codex/returns/businesses-1-15.md` / `75997e1f295611de28a6aadc13ca9606e8b95c26` | 巡回511。P510後続本文でP466/HQ記載差を追跡。 |
| 事業16–50 | `4ee4ccac6227892c012bd350bb8752b8962a0cff` / `8a5c55f29d3f658105d25b6129a0e6238baddac1` | `Record patrol 512 verification` | `codex/returns/businesses-16-50.md` / `1be8ddd4f58f8159944f018064df605816688b13` | 巡回512相当。P509後続tupleの参照を確認。P427/P454/P466の独立証跡等は未確認。 |
| 事業51–100代替 | `0889b1fe06fe5daa193412f0de011dc1629ecb39` / `e9330b1dc44e3decf34d79bf64c6f944ff9c8441` | `Record businesses 51–100 patrol 557 verification` | `codex/returns/businesses-51-100.md` / `678d0720eb39257083075d9ee9bc6765beeb5e55` | 巡回557相当。代替laneであり通常B51の証拠ではない。 |
| 商業 | `6989b7419592b3a8040b4cadb54b3a5469b7d947` / `f3ed24fb26a8fc815ea825e4e965e041ef68e3ea` | `Record patrol 502 reconciliation` | `codex/returns/commercial.md` / `29f00918d38e175f8442ad034f67f7f4eefb5a7d` | 巡回502。P386・tracker正本・custodian・公式照合日・業務一次原票は未検証。 |
| CORE | `4ef06ec2c9a4760372de2910fbe807a6aed22110` / `10114d36435304e4335bb1ad18bf9b083354a8c5` | `Record patrol 524 evidence reconciliation` | `codex/returns/core.md` / `5bf0b96cb48f087a148e410ffa5cc5489a6f4bb2` | 巡回524。Windows原票群1–11はNot retrieved、CMD1020はBLOCKED。「取得5群／未取得6群」差は未解決。 |

開始時のls-remote実測値はBuild `2af5664a6d9e313964566d35f52da2d8acb557e2`、HQ `dd337db6a43844edf72a7df42482cbaccbceb5c6`、事業1–15 `97a92c5b47cc2adc5b214d9457d0347cafa8dd86`、事業16–50 `4ee4ccac6227892c012bd350bb8752b8962a0cff`、事業51–100代替 `0889b1fe06fe5daa193412f0de011dc1629ecb39`、商業 `6989b7419592b3a8040b4cadb54b3a5469b7d947`、CORE `4ef06ec2c9a4760372de2910fbe807a6aed22110`。

## HQ P500と事業1–15 P510の記載差追跡

- **HQ P500**：P500 commit `6660e75e41cd3c3c4507094052397bdd84552710` はHQ P501 `dd337db6a43844edf72a7df42482cbaccbceb5c6` の直接parent。P500のparentは `1aff0abee4e3940390acefbbb2a7e808a4cefad2`、path `codex/returns/hq.md`、P500時点blob `23f1b516286564ef82582c53116c8da51b59ef57` で、本文再hashも一致する。P500本文の中にはP500自身の完全SHA文字列はないが、P501本文がP500のSHA・parent・path/blobを明記しておりGitの親子関係も一致する。したがってGit objectとしてのP500識別は確認できた。これはHQ本文が自己SHAを記載したことや、P466/HQ独立証拠・業務原票が得られたことを意味しない。
- **事業1–15 P510**：P510 commit `56c728cb9638bcf25555f27a130472cdf94e87aa` はB1 P511 `97a92c5b47cc2adc5b214d9457d0347cafa8dd86` の直接parent。P510 parentは `8ba1002196324aad37e4f9d24e7b3cce9e9f8b36`、path `codex/returns/businesses-1-15.md`、P510時点blob `5ee112a979dd9f5512bf4caf094ad7d4120387e0` で再hash一致。P510本文自身にはP510自身のSHA文字列がないが、P511本文がP510の完全SHA・parent・subject・path/blobを明記し、Git関係も一致する。従ってP510のGit tupleは後続本文とGit objectから確認済み。P466/HQ直接確認と独立業務証拠は未解決のまま。

P466のHQ側独立確認について、HQ P501本文はP500とBuild P493のGit照合を記録するが、P466/HQの記載差を裏付ける訂正原典・独立業務原票・owner/claim・receipt/QAを新たに提示していない。Build/B1等の文書参照をHQ独立確認へ読み替えない。

## 読了後のref再測定

読了後の `git ls-remote` 再測定ではBuild、事業1–15、事業16–50、事業51–100代替、商業の先端は開始時から不変。HQは `08334e45b7237cb954691abdf23563739d1b6d42`、COREは `7a8c00f05cd7ee4417664947ba838d95ef414729` に前進していた。両refはSHAのみ記録し、本文未読・未検証としてcutoffから分離する。

## 維持条件・未解決事項

STOP・HOLD50維持。対外送信なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典なしで未解決のまま。P391/P390・P466/HQ記載差、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・tracker証跡、Windows原票群1–11・CMD1020、「取得5群／未取得6群」の根拠、既存jobの履歴・監査・独立照合・7日安定記録は未取得または未確認。未取得を推測で補っていない。

**やりのこしたことは？** 今回依頼された6レーン照合とP500/P510のGit tuple追跡は完了。読了後に進んだHQ・COREの本文照合、および上記の未取得・未解決証拠の確認が残る。

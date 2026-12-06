# 巡回516 — 515後着refの照合と6レーン集約

## 前回完了本文・開始時先端

巡回515完了本文（2026-12-06 17:18:44、Worked 4m29s）の新SHA `b701012bfb2e86b051387281e7a6db8722e34c38` をGit実体から実読・照合した。Build commit `b701012bfb2e86b051387281e7a6db8722e34c38`、parent `e86b90bd6d792cd1c259e4009536195ce94947c3`、subject `Aggregate patrol 515 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。前回本文path `codex/returns/build-out/patrol-515.md` のtree blob `9f781b5e9614cb1dfe2392cde7b7ad66be8a5db9` は `git hash-object` 再計算値と一致した。

開始時 `git ls-remote` の `codex/build-out` 先端 `b701012bfb2e86b051387281e7a6db8722e34c38` は巡回515報告SHAと一致した。作業開始時にgit identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、その後Buildと6部門refをfetchした。最初のコミット前にgit logでauthor/committer identityを確認した。

## 6レーンcutoffの本文・commit・path/blob照合

各cutoffの返却本文を実読し、commit・parent・subject・author/committer・変更path・tree blobを照合した。各本文のバイト列に対する `git hash-object` 再hashはtree blobと一致した。全commitのauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。

| レーン | cutoff commit | parent | subject | 変更path | tree blob = 再hash |
|---|---|---|---|---|---|
| 経営HQ | `7f67abc1a2bfd0e2353358da6362e8751c9fc919` | `2aa8efdfdfe59a6a2706866a29345c48c982e7d9` | `Record HQ patrol 522 verification` | `codex/returns/hq.md` | `dcce17b3edc76a1da4de66e2e4bc2baf1cce51a3` |
| 事業1–15 | `f78511b86223fc8abdb4e4d3673955da00c96207` | `a4974e5e96cad19cbd2337474a3ffa29e63886ef` | `Record patrol 532 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `bdaf1e8164638f5cbcf150303e5d417307e7926c` |
| 事業16–50 | `4895ded5f97a4d917ff3602617d671a6205ad512` | `a2521cfaf2084616bb43d9e94e16ff645f7d627d` | `Record patrol 533 reconciliation` | `codex/returns/businesses-16-50.md` | `86acbb2c540d2813464f85d82d32df68fc288fca` |
| 事業51–100（代替） | `80358ef0f182e42d18286ca5d290a40c12eaff9a` | `2b7ecb013cba4b882fcd67e88e6c0d1c19a6e28d` | `Record businesses 51–100 patrol 578 verification` | `codex/returns/businesses-51-100.md` | `7a7f04fbe0e256f9c432b2b5112df05f2a5b6c6b` |
| 商業 | `4c6d50131606c351a96eb6d03f4078788cac67d5` | `e4e6517c6e7fe81bb72c058565b11eb43dc16cb6` | `Record patrol 523 reconciliation` | `codex/returns/commercial.md` | `7176ade6e004aab8c7119c4c44130f6f7ecfc69e` |
| CORE | `f9a74d4f4788a0ad94b78eaf0cf4a724fce29702` | `d1490dee6b763c2ef61035a4808469c08e733c1e` | `Record patrol 545 evidence reconciliation` | `codex/returns/core.md` | `be078b99c179202e80603a9337f36b786455868e` |

## 巡回515で分離された6 ref

515の読了後観測として分離されていたHQ `7f67abc1a2bfd0e2353358da6362e8751c9fc919`、事業1–15 `f78511b86223fc8abdb4e4d3673955da00c96207`、事業16–50 `4895ded5f97a4d917ff3602617d671a6205ad512`、代替 `80358ef0f182e42d18286ca5d290a40c12eaff9a`、商業 `4c6d50131606c351a96eb6d03f4078788cac67d5`、CORE `f9a74d4f4788a0ad94b78eaf0cf4a724fce29702` は今回の開始時cutoffと一致した。上表の6本文・parent・path/blob・再hashの照合により、515で分離した本文未検証を解消した。

### 内容面の確認と未解決事項

- HQ P522はP466/HQの独立原典が未取得であること、HQ P518と別の指示文における後着ref集合・SHAの食い違いに権威ある説明がないことを維持。差は未解決。
- 事業1–15 P532のP466追跡は同レーン記録であり、HQの独立確認を示すものではない。P466/HQ原典やowner/claim等は未取得。
- 事業16–50 P533はHQ P427/P454/P466や過去SHAの根拠を未確認のまま保持。別レーン記載を独立証跡に読み替えていない。
- B51代替P578は代替レーンの報告。B51通常レーンの証跡や個別事業の原票・QAは未確認。
- 商業P523は商業P386未検証、正規tracker・custodian・公式照合日等の未取得を継続記載。
- CORE P545はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` とし、群数差の原票・receiptを未取得としている。

## 読了後の先端（SHAのみ・本文未読・未検証）

読了後の初回 `git ls-remote` でBuild `b701012bfb2e86b051387281e7a6db8722e34c38` は開始時から不変、B51代替は `f51f3aed737b4103e19fffe55ae0c83fee32d0d7` へ進行していた。コミット前の再測定ではHQ `2c13c65c87c690f50ec2d751a2f3665891aca460`、商業 `ac94e41411617dd1bb532ea696c38d75ea02f6cd`、CORE `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd`、事業1–15 `1b82a65e132e2ea1308eb8b342afa0e83246bb59` も進行を確認した。5 refはSHAのみ記録し、本文・parent・path/blob未読・未検証としてcutoffと分離する。追加fetch・本文照合はしていない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決のまま。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回516）** HQ `2c13c65c87c690f50ec2d751a2f3665891aca460`、事業1–15 `1b82a65e132e2ea1308eb8b342afa0e83246bb59`、B51代替 `f51f3aed737b4103e19fffe55ae0c83fee32d0d7`、商業 `ac94e41411617dd1bb532ea696c38d75ea02f6cd`、CORE `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd` の本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P514/P513開始SHA記載差と追加測定時刻の独立ログ、P391/P390・過去SHA出所差・P466/HQ収載差の根拠、HQ P427/P454/P466の独立原票・owner/claim・receipt/QA、B51通常レーンと個別原票、商業P386・tracker正本/custodian/公式照合日、Windows原票群1–11・CMD1020と群数差の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。

# 巡回517 — P516後着ref照合と6レーン集約

## 前回本文・開始時先端

巡回516完了本文の報告SHA `316867bc513a20a13a465dd39372596cf51492c1` をGit実体から実読した。Build commitは `316867bc513a20a13a465dd39372596cf51492c1`、parent `b701012bfb2e86b051387281e7a6db8722e34c38`、subject `Aggregate patrol 516 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文path `codex/returns/build-out/patrol-516.md` のtree blob `d6b73a8fbf9e3d249402de70826e16915331732e` は、commit時の内容を `git hash-object` で再計算した値と一致した。

開始時 `git ls-remote` のBuild先端は `316867bc513a20a13a465dd39372596cf51492c1` で、巡回516報告と一致。指定identityを設定してからfetchした。開始時の部門ref実測はHQ `145abca9c490ecabd4e940c5398979079cd05410`、事業1–15 `fa1be5f9040505670cbd4dbff9f433fd1c280974`、事業16–50 `eb92ca750424b8ec41c5b70f5749ae3e24ae1101`、事業51–100代替 `c189b5704025c438bafec11d72dfa79cafa5626d`、商業 `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0`、CORE `9d6da0ec8c883225cced530a5c25120b6c2c9aa8`。ユーザー指定cutoffのうち事業16–50だけ開始時ref先端と一致した。残る5指定SHAは全てGit上で存在し、対応レーンの開始時先端の祖先であることを確認した。依頼SHAの差を黙って置換せず、依頼SHAと開始時最新refを双方照合した。

## 6レーンの指定SHA・開始時最新ref照合

各指定SHAと、開始時 `ls-remote` で観測した当該レーン先端のcommit・parent・subject・author/committer・変更path/blobを確認した。表のblob IDはtree値とcommit時path内容の `git hash-object --stdin` 再計算値が一致する。

| レーン | 指定SHA（依頼cutoff） | 開始時実測・照合した最新SHA | parent（最新SHA） | subject（最新SHA） | path / blob（tree = 再hash） |
|---|---|---|---|---|---|
| 経営HQ | `2c13c65c87c690f50ec2d751a2f3665891aca460` | `145abca9c490ecabd4e940c5398979079cd05410` | `2c13c65c87c690f50ec2d751a2f3665891aca460` | `Record HQ patrol 524 verification` | `codex/returns/hq.md` / `830fe6c3ece54e5d887b66aa3565babbc1f84167` |
| 事業1–15 | `1b82a65e132e2ea1308eb8b342afa0e83246bb59` | `fa1be5f9040505670cbd4dbff9f433fd1c280974` | `1b82a65e132e2ea1308eb8b342afa0e83246bb59` | `Record patrol 534 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `462e33e33218b9794f1c6a0641eb46a1cd16575d` |
| 事業16–50 | `eb92ca750424b8ec41c5b70f5749ae3e24ae1101` | `eb92ca750424b8ec41c5b70f5749ae3e24ae1101` | `4895ded5f97a4d917ff3602617d671a6205ad512` | `Record patrol 534 reconciliation` | `codex/returns/businesses-16-50.md` / `a2ecc0f1d964dbcebddf3f5631202493eb7cdd5f` |
| 事業51–100（代替） | `f51f3aed737b4103e19fffe55ae0c83fee32d0d7` | `c189b5704025c438bafec11d72dfa79cafa5626d` | `f51f3aed737b4103e19fffe55ae0c83fee32d0d7` | `Record businesses 51–100 patrol 580 verification` | `codex/returns/businesses-51-100.md` / `6e0c171e21c06bb8b5dbceaec7c6c4391596ebfe` |
| 商業 | `ac94e41411617dd1bb532ea696c38d75ea02f6cd` | `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0` | `ac94e41411617dd1bb532ea696c38d75ea02f6cd` | `Record patrol 525 reconciliation` | `codex/returns/commercial.md` / `6a54b5448a98c8e834c5ea0c5776e8c8198581ee` |
| CORE | `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd` | `9d6da0ec8c883225cced530a5c25120b6c2c9aa8` | `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd` | `Record patrol 547 evidence reconciliation` | `codex/returns/core.md` / `68e1f2edab40e01a3b1a6867e7e2fd8354bc7ced` |

6件全てauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。5 laneの依頼SHAは開始時最新refの直親であり、依頼SHAもcutoff本文として確認した。最新refはこの測定時点で既に存在していたため、6レーンの最新本文として合わせて読んだ。指定SHAと最新refの双方を残し、5件のref差を新たな読了後進行とは扱わない。

指定SHA側の照合値：HQ `2c13c65c87c690f50ec2d751a2f3665891aca460` parent `7f67abc1a2bfd0e2353358da6362e8751c9fc919`、blob `7363ef1f9a40e0338073add88fadbdc95b6a1d9c`。事業1–15 `1b82a65e132e2ea1308eb8b342afa0e83246bb59` parent `f78511b86223fc8abdb4e4d3673955da00c96207`、blob `00a8a14b58e2f44974b49004559ec4c7b702c6e5`。事業16–50は上表の最新SHAと同じ。代替 `f51f3aed737b4103e19fffe55ae0c83fee32d0d7` parent `80358ef0f182e42d18286ca5d290a40c12eaff9a`、blob `1836c5061b2415f883b844f47a810ef4797d0754`。商業 `ac94e41411617dd1bb532ea696c38d75ea02f6cd` parent `4c6d50131606c351a96eb6d03f4078788cac67d5`、blob `916ec23abf8f4781665eff1fb6cef29d0b7daa34`。CORE `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd` parent `f9a74d4f4788a0ad94b78eaf0cf4a724fce29702`、blob `172a260387f3309f7383e8de29bc662b12a3a170`。上記各SHAのsubject・author/committer・変更pathを実体から確認し、tree blobと再hashも一致した。

## 巡回516で未検証とされたref

- 事業1–15 `1b82a65e132e2ea1308eb8b342afa0e83246bb59` は今回本文照合済み。これは開始時の旧SHA指定と一致し、最新ref `fa1be5f9040505670cbd4dbff9f433fd1c280974` はその直接の子。両本文を確認した。
- 事業16–50の巡回516分離SHA `4895ded5f97a4d917ff3602617d671a6205ad512` は本文未検証だったため、今回commit本文・parent `a2521cfaf2084616bb43d9e94e16ff645f7d627d`・path `codex/returns/businesses-16-50.md`・blob `86acbb2c540d2813464f85d82d32df68fc288fca` を確認し、本文を実読した。現在の指定cutoff `eb92ca750424b8ec41c5b70f5749ae3e24ae1101` はこのSHAの直接の子で、別途最新本文・parent・blobも確認済み。旧refと現行refは区別して記録した。

## 本文から確認した状態と限界

- HQ P523/P524はP466/HQの独立原典・収載差を説明する権威根拠が未取得であると記載。別レーンの記述をHQの独立確認へ読み替えない。
- 事業1–15 P533/P534はP466を別レーンで追跡しているが、HQ側の直接確認にはならない。完全SHAがHQ本文にない点を未確認のまま維持する。
- 事業16–50 P533（分離ref）とP534（最新ref）は、P427/P454/P466等の根拠が未確認であること、P514/P513のcutoff差が未解決であることを維持。別レーン記録を独立証拠としない。
- 事業51–100代替P579/P580は代替レーンの記録。B51通常レーンと個別事業の原票・QAは未確認。
- 商業P524/P525はP386未検証、正規tracker/custodian・公式照合日等未取得を維持。
- CORE P546/P547はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` とし、取得群数との食い違いも原票未取得で未解決としている。

今回確認したのはGit上の返却文書・commit metadata・blob整合性と、それらに書かれた留保である。業務一次原票、receipt/QA、tracker正本などを独立に検証したものではない。未取得事項を推測で埋めていない。強化14の再判定は本巡回指示に含まれないため、追加判定していない。

## 読了後のls-remote・維持事項

本文照合後およびコミット前の `git ls-remote` 再測定では、Build `316867bc513a20a13a465dd39372596cf51492c1`、HQ `145abca9c490ecabd4e940c5398979079cd05410`、事業1–15 `fa1be5f9040505670cbd4dbff9f433fd1c280974`、B51代替 `c189b5704025c438bafec11d72dfa79cafa5626d`、商業 `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0`、CORE `9d6da0ec8c883225cced530a5c25120b6c2c9aa8` は開始時から不変。事業16–50は `5baea841b3a2d3033a693682e090f0581faec21c` へ進行していた。これは読了後refとしてSHAのみ記録し、本文・parent・path/blob未読・未検証に分離する。今回の検証根拠には算入しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回517）** P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・P514/P513等の番号/開始SHA差とP466/HQ収載差を説明する権威記録、HQ P427/P454/P466の独立原票・owner/claim・receipt/QA、B51通常レーンと個別原票、商業P386・正規tracker/custodian/公式照合日、Windows原票群1–11・CMD1020と群数差の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。

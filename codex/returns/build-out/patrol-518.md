# 巡回518 — P517後着ref照合と6レーン集約

## 前回完了本文・開始時先端

巡回517完了本文（2026-12-06 17:43:07、Worked 6m8s）の報告SHA `edf51229881c2c3424d4bcc71639861f556acca3` をGit実体から実読した。Build commitは `edf51229881c2c3424d4bcc71639861f556acca3`、parentは `316867bc513a20a13a465dd39372596cf51492c1`、subject `Aggregate patrol 517 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文 `codex/returns/build-out/patrol-517.md` のtree blob `d63363a5ad83b2c2286a56b9f8a2b3fde3554b85` は、commit時の内容を `git hash-object` で再計算した値と一致した。巡回517本文は、読了後に事業16–50 `5baea841b3a2d3033a693682e090f0581faec21c` が進んだrefとしてSHAのみ・本文未読・未検証と分離していた。

開始時 `git ls-remote` のBuild先端 `edf51229881c2c3424d4bcc71639861f556acca3` は巡回517報告SHAと一致。作業開始時にgit identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定してfetchした。開始時の部門6先端は、HQ `145abca9c490ecabd4e940c5398979079cd05410`、事業1–15 `fa1be5f9040505670cbd4dbff9f433fd1c280974`、事業16–50 `5baea841b3a2d3033a693682e090f0581faec21c`、事業51–100代替 `c189b5704025c438bafec11d72dfa79cafa5626d`、商業 `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0`、CORE `9d6da0ec8c883225cced530a5c25120b6c2c9aa8`。6値すべて今回依頼のSHAと一致した。

## 6レーンの本文・parent・path/blob照合

6件のcommit本文、parent、subject、author/committer、変更pathを確認して返却本文を実読した。各tree blob IDとcommit時点path内容への `git hash-object --stdin` 再計算は一致。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `145abca9c490ecabd4e940c5398979079cd05410` | `2c13c65c87c690f50ec2d751a2f3665891aca460` | `Record HQ patrol 524 verification` | `codex/returns/hq.md` / `830fe6c3ece54e5d887b66aa3565babbc1f84167` |
| 事業1–15 | `fa1be5f9040505670cbd4dbff9f433fd1c280974` | `1b82a65e132e2ea1308eb8b342afa0e83246bb59` | `Record patrol 534 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `462e33e33218b9794f1c6a0641eb46a1cd16575d` |
| 事業16–50 | `5baea841b3a2d3033a693682e090f0581faec21c` | `eb92ca750424b8ec41c5b70f5749ae3e24ae1101` | `Record patrol 535 reconciliation` | `codex/returns/businesses-16-50.md` / `805f1b96967f3df0fddba0c8924826b62be7979d` |
| 事業51–100（代替） | `c189b5704025c438bafec11d72dfa79cafa5626d` | `f51f3aed737b4103e19fffe55ae0c83fee32d0d7` | `Record businesses 51–100 patrol 580 verification` | `codex/returns/businesses-51-100.md` / `6e0c171e21c06bb8b5dbceaec7c6c4391596ebfe` |
| 商業 | `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0` | `ac94e41411617dd1bb532ea696c38d75ea02f6cd` | `Record patrol 525 reconciliation` | `codex/returns/commercial.md` / `6a54b5448a98c8e834c5ea0c5776e8c8198581ee` |
| CORE | `9d6da0ec8c883225cced530a5c25120b6c2c9aa8` | `f3b8bdfe0febeb04e7b86f1d00b1c8437b6a96dd` | `Record patrol 547 evidence reconciliation` | `codex/returns/core.md` / `68e1f2edab40e01a3b1a6867e7e2fd8354bc7ced` |

全6件のauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。

## 巡回517からの未検証ref照合

巡回517で未検証と分離された事業16–50 `5baea841b3a2d3033a693682e090f0581faec21c` は、今回本文・parent `eb92ca750424b8ec41c5b70f5749ae3e24ae1101`・path・blobを照合し、本文を実読した。P535本文でもP210 cutoff表不一致、Clarify項目4、P466/HQの独立証跡等を未解決・未取得として維持している。今回の開始時実測値と一致しており、このrefの未検証状態は解消した。

## 返却本文に記載された留保

- HQ P524はP466/HQの独立原典と収載差の権威ある説明を未取得としている。
- 事業1–15 P534のP466追跡は別レーンの記録であり、HQ側の独立確認を示さない。
- 事業16–50 P535もP427/P454/P466の独立根拠、P514/P513 cutoff差の原典が未確認であることを維持。
- B51代替P580は代替レーンの返却で、B51通常レーンと個別事業の原票・QAは未確認。
- 商業P525はP386未検証、正規tracker・custodian・公式照合日等未取得のまま。
- CORE P547はWindows原票11群を `Not retrieved`、CMD1020を `BLOCKED` とし、群数差の一次原票も未取得としている。

今回の確認範囲はGit上の返却本文とcommit/path/blobの整合性および返却本文内の留保であり、業務一次原票・receipt/QA・tracker正本を独立確認したものではない。未取得を推測で補っていない。強化14の再判定は本巡回指示に含まれていないため行っていない。

## 読了後のref進行

本文照合後の再測定では、事業51–100代替が `cb5df7119874cedeeabe66067351f0c29aa65980` へ進んでいた。さらにコミット前の測定でHQ `096cf564024836ee581f5dad1ac6f20833b515a7`、事業16–50 `a9b8f06c966814764ebf302d82232d1349a72959`、商業 `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7`、CORE `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36` への進行を観測し、最終コミット前の再測定で事業1–15も `b59362e132fdb03b23cf0358d444b249d24da654` へ進んでいた。Build `edf51229881c2c3424d4bcc71639861f556acca3` は不変。以上6件の進行先はSHAのみ・本文未読・未検証として分離し、本巡回の検証根拠に算入しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回518）** 読了後refとして分離したHQ `096cf564024836ee581f5dad1ac6f20833b515a7`、事業1–15 `b59362e132fdb03b23cf0358d444b249d24da654`、事業16–50 `a9b8f06c966814764ebf302d82232d1349a72959`、B51代替 `cb5df7119874cedeeabe66067351f0c29aa65980`、商業 `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7`、CORE `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36` の本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390・P514/P513等の番号/開始SHA差とP466/HQ収載差を説明する権威記録、HQ P427/P454/P466の独立原票・owner/claim・receipt/QA、B51通常レーンと個別原票、商業P386・正規tracker/custodian/公式照合日、Windows原票群1–11・CMD1020の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。

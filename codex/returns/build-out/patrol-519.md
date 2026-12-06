# 巡回519 — P518分離refの本文照合と6レーン集約

## 前回完了本文・開始時先端

巡回518完了本文（2026-12-06 17:56:00、Worked 4m49s）の報告SHA `aa43679308582ed552747b52b9b6cd6c2e829cb6` をGit実体から実読した。Build commitは `aa43679308582ed552747b52b9b6cd6c2e829cb6`、parent `edf51229881c2c3424d4bcc71639861f556acca3`、subject `Aggregate patrol 518 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文 `codex/returns/build-out/patrol-518.md` のtree blob `5fef8241e353fd3f70dbd431b3fcbe0304ad744c` は `git hash-object` 再計算値と一致した。P518本文は読了後refとして6 SHAを本文未読・未検証で分離していた。

開始時 `git ls-remote` のBuild先端は `aa43679308582ed552747b52b9b6cd6c2e829cb6` で巡回518報告と一致。作業開始時にgit identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、その後fetchした。6部門の開始時先端はHQ `096cf564024836ee581f5dad1ac6f20833b515a7`、事業1–15 `b59362e132fdb03b23cf0358d444b249d24da654`、事業16–50 `a9b8f06c966814764ebf302d82232d1349a72959`、事業51–100代替 `cb5df7119874cedeeabe66067351f0c29aa65980`、商業 `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7`、CORE `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36`。全て依頼SHAと一致した。

## 6レーン本文・parent・path/blob

6件のcommit本文、parent、subject、author/committer、変更pathを照合し、最新返却本文を実読した。tree blob IDとcommit時点path内容に対する `git hash-object --stdin` 再計算値は6件すべて一致した。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | `096cf564024836ee581f5dad1ac6f20833b515a7` | `145abca9c490ecabd4e940c5398979079cd05410` | `Record HQ patrol 525 verification` | `codex/returns/hq.md` / `a9ef72917013d889e66a189ed8a1aa91679fee80` |
| 事業1–15 | `b59362e132fdb03b23cf0358d444b249d24da654` | `fa1be5f9040505670cbd4dbff9f433fd1c280974` | `Record patrol 535 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `2de9f3c24d9545b20f8939b0024f0f2dae8ebead` |
| 事業16–50 | `a9b8f06c966814764ebf302d82232d1349a72959` | `5baea841b3a2d3033a693682e090f0581faec21c` | `Record patrol 536 reconciliation` | `codex/returns/businesses-16-50.md` / `23789efb3fde0e32081e341a8530b1e837d1d669` |
| 事業51–100（代替） | `cb5df7119874cedeeabe66067351f0c29aa65980` | `c189b5704025c438bafec11d72dfa79cafa5626d` | `Record businesses 51–100 patrol 581 verification` | `codex/returns/businesses-51-100.md` / `f9bc9d45715fb1f30ebbc8db2e65cb2d1bf0b645` |
| 商業 | `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7` | `1ff64c8ad0ef5623e524f25d57e7e28bf47114a0` | `Record patrol 526 reconciliation` | `codex/returns/commercial.md` / `6fe392313f8ad25340138bd1dfa5bef9997fed78` |
| CORE | `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36` | `9d6da0ec8c883225cced530a5c25120b6c2c9aa8` | `Record patrol 548 evidence reconciliation` | `codex/returns/core.md` / `e9f4d8b6f3d09f1223d2aac99fac51804ad04b0f` |

全6件のauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。

## P518で分離された6 ref

P518で分離されたHQ `096cf564024836ee581f5dad1ac6f20833b515a7`、事業1–15 `b59362e132fdb03b23cf0358d444b249d24da654`、事業16–50 `a9b8f06c966814764ebf302d82232d1349a72959`、代替 `cb5df7119874cedeeabe66067351f0c29aa65980`、商業 `abb8ff6a540d96f2182b9cf56cda4597d46fa5a7`、CORE `7eeea25d4eeb8adf7da9c7b2d6c81457cd836a36` の6本文を今回照合し、未検証状態を解消した。

## 返却本文の留保と検証範囲

- HQ P525はP466/HQの独立原典・収載差の権威ある説明を確認できないまま維持し、P518と巡回519間の分離ref差も未解決としている。
- 事業1–15 P535のP466追跡は別レーン文書で、HQ側の直接・独立確認にはならない。
- 事業16–50 P536はP427/P454/P466の根拠、P514/P513 cutoff差、P210・Clarify項目4等を未解決のまま維持。
- 事業51–100代替P581は代替レーンの記録。B51通常レーン、個別原票・QAは未確認。
- 商業P526はP386未検証、正規tracker/custodian/照合日等未取得のまま。
- CORE P548はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` とし、取得群数差を説明する一次原票も未取得としている。

確認したのはGit返却本文・commit metadata・blob整合性および本文に書かれた留保であり、独立業務原票、receipt/QA、正規trackerを検証したものではない。未取得情報は推測で補っていない。強化14の再判定は今回指示にないため実施していない。

## 読了後のref進行

6本文の読了後の `git ls-remote` でB51代替 `88a8e4b0b7f37098db27e5305526ac288fb2857a` と商業 `3a7fbd866b13b33d170ef8d169ef10645c92216a` への進行を確認した。コミット前の再測定ではさらにHQ `a225787a945f2113c2ad422efa0a7a3c273f3f57`、事業1–15 `fd5b3a5e2ee9cd6daa63b0c9e8ba569fc7989383`、CORE `6e13d7be2b4bb918025aefa4ffeecf34c79fc4c5` への進行を確認。さらに最終測定では事業16–50も `2ba1df71df0c2312281f511afa06821883cc7df2` へ進行した。Build `aa43679308582ed552747b52b9b6cd6c2e829cb6` は不変。以上6つの進行先はSHAのみ記録し、本文未読・未検証として分離する。本巡回の検証根拠に算入しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決。未取得は推測で補っていない。

**やりのこしたことは？（巡回519）** 読了後refとして分離したHQ `a225787a945f2113c2ad422efa0a7a3c273f3f57`、事業1–15 `fd5b3a5e2ee9cd6daa63b0c9e8ba569fc7989383`、事業16–50 `2ba1df71df0c2312281f511afa06821883cc7df2`、B51代替 `88a8e4b0b7f37098db27e5305526ac288fb2857a`、商業 `3a7fbd866b13b33d170ef8d169ef10645c92216a`、CORE `6e13d7be2b4bb918025aefa4ffeecf34c79fc4c5` の本文・parent・path/blob照合。P210 cutoff表不一致・Clarify項目4の訂正原典、P391/P390・P514/P513等の番号/開始SHA差とP466/HQ収載差を説明する権威記録、HQ P427/P454/P466独立原票・owner/claim・receipt/QA、B51通常レーン、商業P386/正規tracker、Windows原票群1–11・CMD1020の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録が未取得または未確認。

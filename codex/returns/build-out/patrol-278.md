# 巡回278 — 最新cutoff実読と未解消事項の追跡（2026-12-04 JST）

## 巡回277完了の照合

前回Build P277の完了本文 `codex/returns/build-out/patrol-277.md`（blob `c92a9f4ed832cb5f7236384f206b2827e6a2a9a0`）を実読した。Build先端 `9f4301dfa974d77f93d2b0e12f9f1c845c5bfa03` は、開始時の `git ls-remote` と一致し、親はP276 `cf80276c07f0ab0475ad023fa345697dc668a05b`。完了本文に記録されたP274のP295時刻整合異常、Build P275対B16 P296のP295番号/SHA差、P210 cutoffはいずれも訂正原典なし・未解消だった。この状態を維持し、誤りの出所は確定扱いにしない。

## 開始cutoff

開始時にリモート全対象refを `git ls-remote` で実測し、到着していたtipを個別fetchした。以下の「実読」は公開Git上の返却本文・Git参照の確認であり、業務原票・画面の完了状態・独立受入の確認を意味しない。

| lane | commit / parent | 実読path — blob | 主な確認と留保 |
|---|---|---|---|
| HQ P284 | `92b3a597229a674ae0cd57ac966edea0b3c03bda` / P283 `0c2cc93cc74dd3d88e4356e58a16b0b481efde2e` | `codex/returns/hq.md` — `8300704ec091e52a64ae8de1360ae808046cfbf2` | P276等の文書cutoffの照合。業務原票・owner/claim・receipt/QAの追加なし。 |
| 事業1–15 P298 | `826d4fec13ce1c22dddf236f3bf96c3c9a2d854e` / P297 `4f772477ffcbb01f3fd683de8bed671a246d2892` | `codex/returns/businesses-1-15.md` — `45775d82c25368f2d8fd3c7d7dcaa649098a57d1` | P296を含む下流cutoffの表を再確認。P297のcutoff行はBuild P276の後着P296とBuild P277のP297等を別に扱い、P296の時点分類に未解消の不一致が残る。業務原票・現owner/claimなし。 |
| 事業16–50 P298 | `6204e6759086a4587bc131113d920f16e9538e8d` / P297 `d7535ea61bc7ad95272ece829fe8a5bba0e72335` | `codex/returns/businesses-16-50.md` — `ab36aab92539c3ac5bb8c451d0292a207ed83b08` | P297後続表のBuild/HQ欄に巡回番号・commit・parent・path/blobが混在。Build行はP276表記とP277 commit、P275 parent、P276文書のpath/blobを併記。HQ行もP283表記とP284 commit、P282 parent、P283文書blobを併記。ひとつのcutoff参照として整合しない。作成元訂正なし、未解消。 |
| 事業51–100代替 P327相当 | `98019246488e567173dbfd8b976afe7c7bbe3bfd` / P326 `32db1efc8f9b7ff79cd1dc9c393d9462a4fcca77` | `codex/returns/businesses-51-100-patrol327.md` — `a03b92d06a05041906e5836221dc192d92f9a85e` | 短い代替lane返却を実読。P324/P325等の既存文書cutoffは記録するが、P297/P298一式の完全なcommit/path/blob照合や業務原票は示さない。通常名B51 laneは未取得。 |
| 商業P300 | `3788ab5dc46240df37b508e2dbc5c9fe25a8bec4` / P299 `63e35d8866b2a8f5d062e9c7c5d46767331b3bef` | `codex/returns/commercial-execution.md` — `359ee2600009429c5a75c52eeffedea4e7f663bf`; `codex/returns/commercial-owner-handoff.md` — `9b3d0f564fd892cc881e97906a8ecb48accb25bb`; `divisions/commercial-execution.md` — `dd76253e4d8337a7a788b8468cab9a7be1158a20` | P297/P298の文書収載範囲を限定して記録。Build P277・HQ P284はP298のparentに触れるのみで、P297/P298の3文書blob一式を新規収載していない。正規tracker/custodian・公式照合日を示す原票なし。 |
| CORE P302 | `8b8e52d999fab15f3ec2e8cb6619fb6df4c4980d` / P301 `95e83580cde420ff5c84a63f6f0154b11d45da89` | `codex/returns/core.md` — `b355a06d675da4e89a01c8e3bdc84f3a67582cc7` | P301/P300等の文書参照を点検。Windows原票11群、CMD1020 ACK/実行/受領、業務receiptの新規証跡なし。 |

## 作業中の後着cutoff — HQ P285

再度 `git ls-remote` し、HQがP284からP285へ進んだことを確認した。他の5部門refとBuild、Clarifyは再測定時点で前進なし。HQ P285 `183127c04466a804979765128957462422facc1a` はP284 `92b3a597229a674ae0cd57ac966edea0b3c03bda` の子、`codex/returns/hq.md` blob `3f277b0563a6c1cdc062b6ca4afabeda23f2e116`。差分47行を実読した。HQ P285はBuild P277・HQ P284等のGit文書cutoffを照合し、B16 P298におけるBuild/HQ番号・SHA・parent・path/blobの混在を不一致として残す。訂正commitや作成元原典は示されていないため未解消。これはHQによる文書参照の検証であり、業務原票の検証ではない。

この追加測定の後、今回の作業中にさらに前進したrefは確認できなかった。したがって本記録のcutoffは開始時6件と後着HQ P285の計7件。SHAのみの未読後着を収載していない。

## 作業中の追加後着cutoff — B1 P299・B51代替P328・CORE P303

次の再`ls-remote`で3refの前進を確認し、fetchして追記差分/本文を実読した。他refは直前測定から不変。

| lane / cutoff | commit / parent | 実読path — blob | 確認結果 |
|---|---|---|---|
| 事業1–15 P299 | `d417cdd74a7d9cfb560a34ca0269e31ea779e47d` / P298 `826d4fec13ce1c22dddf236f3bf96c3c9a2d854e` | `codex/returns/businesses-1-15.md` — `35350f63a9e239f83d2c679943929ca0df7f17a5` | P297の参照cutoff表を再掲し、HQ P285・B16 P298では完全な文書参照を記載、CORE P302ではP297識別子はあるものの見出し/説明欄が不整合、Commercial P299/P300では3文書中2文書の部分参照、B51代替P327では完全参照なしと整理。Build P276後着表にはB1 P296が記録される一方、P277本文では別のcutoff表現がある差を未解消として残す。新しい業務原票なし。 |
| 事業51–100代替P328相当 | `de5a17e9e3c600462443d71dffca0f7e0707d4a0` / P327 `98019246488e567173dbfd8b976afe7c7bbe3bfd` | `codex/returns/businesses-51-100-patrol328.md` — `ccaf3e8d1981f34c8d689382b259ba609376b820` | 短い返却を実読。HQ P285でP325収載、HQ P285/B1 P299/Commercial P300にP327参照ありとの記載。これは代替文書の交差参照で、通常B51 lane・業務原票ではない。Commercial P300本文側にP324完全参照がないとの指摘も記録。 |
| CORE P303 | `3fbeebcedb5514de1897c2e1becdf720e0506929` / P302 `8b8e52d999fab15f3ec2e8cb6619fb6df4c4980d` | `codex/returns/core.md` — `c2c7b1739190fc947df8bf31a5a3d2edf3c6f01c` | P302完了本文・先端との一致を記録。P300完全参照はHQ P285、Build P277、Commercial P299で確認とする一方、B1/B16のCORE P300識別行はP295説明と不整合、B51代替P327は完全参照なし。Windows原票は返却記録上0/11、CMD1020 BLOCKED。新しい原票・private manifest/receipt・issuer/receiver証跡なし。P210、P214注記、P283 parent等の原典は未取得。 |

B1 P299とCORE P303は公開Git本文上の参照監査であり、業務原票やprivate保存先を独立に検証したものではない。P297/P300の不整合を「修正済み」とはせず、旧cutoffの本文に後着の訂正を遡及適用しない。

## 継続事項・判定・境界

- P210 cutoff、P274記載のP295時刻整合異常、Build P275とB16 P296等に現れるP295番号/SHA差、Build P276とP277で異なるB1 P296収載記載、B16 P298のBuild/HQ参照混在、B1/B16 P298のCORE P300識別行とP295説明の不整合、B1 P283 parent、B16 P276/Build P262 blob、B51 P304/P303 blob、Build P273 CORE parent等の参照差は、訂正原典がなく未解消。P295時刻異常の発生源・原因も特定していない。
- Clarify項目4の訂正commitとprivate全ref inventory、各部門の現owner/claim・業務原票、B51通常名lane、Windows原票11群とCMD1020のissuer ACK・実行・受領証跡、既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合、商業tracker正規所在/custodian/公式照合日、7日連続安定記録は未取得または未成立。CMD1020はBLOCKEDのまま。
- feat本体 `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` の20項目を実測参照。proposalの判定は本体どおり据置き：PASS 01/02/03/19、Difference found 05、In progress 04/09/10/11/12/16/17/18/20、Not retrieved 06/07/08/13/14/15。判定変更0、PASS格上げ0。本体checklistは編集しない。
- 今回のGit文書cutoffはjob run・配信・宛先eventの新規実測ではないため、job台帳の実行状態・重複判定と安定日数を増やさない。7日安定は未認定。
- STOP・HOLD50維持。対外送信・応募・投稿・納品なし。jobの変更・新規作成・再有効化なし。未取得事項を推測で補っていない。

**やりのこしたことは？** P210・P295時刻/番号/SHAおよび各parent/blob差の訂正原典、Clarify項目4の訂正commitとprivate ref inventory、owner/claim・業務原票、B51通常lane、Windows原票11群/CMD1020証跡、7 jobの全履歴/receipt/監査/宛先独立重複照合、商業tracker正本・custodian・公式照合日、7日連続安定記録が残る。未解消差の出所確定も残る。

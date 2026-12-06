# 巡回505 — 6レーン返却照合

## 前回完了本文・開始時先端

開始時の `git ls-remote origin refs/heads/codex/build-out` は `6d2aadad4cc1635ea22b64b213aecdc36e42b749`。巡回504完了報告の新SHA `6d2aadad4cc1635ea22b64b213aecdc36e42b749` と完全一致した。巡回504本文 `codex/returns/build-out/patrol-504.md` を実読し、そのGit blob `403301bb8167731a73a68cfda30693223f3a35a4` も確認した。巡回504のBuild commitは `6d2aadad4cc1635ea22b64b213aecdc36e42b749`、parent `638a185db6f4f36b4e158ff36f734d8acce5bc04`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。作業前のworktreeはcleanで、現在のbranchは `codex/build-out`。fetch後も作業対象のBuild先端は変わらなかった。

## 締切6レーンのGit実体

各SHAは開始時ls-remote実測と指示の締切SHAに一致。commit本文、parent、author/committer、subject、変更pathを照合した。各commitの変更は対応する返却文書1件であり、tree上のblob SHAと文書内容の `git hash-object` 再計算値も一致。

| レーン | commit | parent | subject | path | blob（tree・再hash一致） |
|---|---|---|---|---|---|
| 経営HQ | `84c2ac59751f9bba3f0bccac27a0ae982f92ec79` | `fb204961f89e51c028b6d120c48a8f964d687a15` | `Record HQ patrol 511 verification` | `codex/returns/hq.md` | `8b2a0be6b0e5dbd7ffa1a761b357aa047ffbd981` |
| 事業1–15 | `76503c8a4cbe2f3da9fcf0b0de8e3508922c79f1` | `1262aee66b0424b4803d335fa570667c534d1333` | `Record patrol 521 P466 follow-up` | `codex/returns/businesses-1-15.md` | `ff4af822f7211b4150485f6ecd6e6213abe4ea03` |
| 事業16–50 | `f7de74ea5e949c79d13550382f9bd76dca8a56b8` | `70f604b759db40ec50c9b821bf6423c412bf0f1a` | `Record patrol 522 self-review` | `codex/returns/businesses-16-50.md` | `2e2dee288bbd3355972aac2377bd775bf683ae23` |
| 事業51–100（代替） | `a39fb3ef868e5a808a13f11d4f021b82ae680647` | `b43a019630c49c265e8ac023957f3b82305e5cc0` | `Record businesses 51–100 patrol 567 verification` | `codex/returns/businesses-51-100.md` | `23032bca8663c4be7c3040df00270831987a3366` |
| 商業 | `1c42466a659158483489bc28da196b2a3613127c` | `bc1fd05c4b199fcb924b2402c1db2312a7d6e320` | `Record patrol 512 reconciliation` | `codex/returns/commercial.md` | `5048b22138d6db6a4b492c3aabd34dfbe827b2f5` |
| CORE | `752dbb129e86629472c2be284a4296a5c3406852` | `b08387a634dc71ae730b8c62d7eff3ad8ea1eac0` | `Record patrol 534 evidence reconciliation` | `codex/returns/core.md` | `23ca2a82914e760d2fcf3549fffad61cbef8c0ed` |

6件のauthor/committerはいずれも `LPアトリエハマ <lpatorieham@gmail.com>`。指定された代替567相当 `a39fb3ef868e5a808a13f11d4f021b82ae680647` はcommit本文・P567の返却本文・親・path/blobまで今回実読・照合した。

## 本文の確認事項

- HQ P511はP510とP509の参照を記録。P466/HQ差の直接根拠や独立業務原票・owner/claim・receipt/QAは確認できず、未解決。
- 事業1–15 P521はP466/HQ差の追跡を継続。別レーンの記録をHQ独立確認へ読み替えていない。
- 事業16–50 P522はP521の自己点検。HQ P427/P454/P466の独立証跡は未確認。
- 事業51–100代替P567はP566の記載、Build P502/P503およびP501/P562/P563の関連記録を確認。P501の表は遡及変更されていない。P563の正しいtree blobは `2f2c796e0d61181059aff41dbe65eedeb8a8c8ca`、`5cc03f93323d4c1623028dd5592abf3119979add` は親P562のblobである旨がBuild P503に記録されている。
- 商業P512はP386の未検証状態とtracker等の不足を維持。
- CORE P534はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` と記載。「取得5群／未取得6群」の差を説明する原票・receiptは未確認。

## P566とBuild P503訂正記録の時系列

代替P566 commit `b43a019630c49c265e8ac023957f3b82305e5cc0` のcommitter時刻は `2026-12-06T14:17:19+09:00`、Build P503 commit `638a185db6f4f36b4e158ff36f734d8acce5bc04` は `2026-12-06T14:19:36+09:00`。P566は先に作成され、Build P503での訂正追記が後である。後続の代替P567 commit `a39fb3ef868e5a808a13f11d4f021b82ae680647`（14:29:16 JST）も今回照合した。したがって「Build P502本文には訂正記録なし」と「Build P503で訂正記録を追加」は異なるcutoff時点を述べており、矛盾ではない。P502時点の不記載とP503での追記を分けて記録し、P501歴史表は遡及編集していない。

## 巡回504で分離されたrefと読了後の前進

巡回504でSHAのみ・本文未検証として分離された代替567相当 `a39fb3ef868e5a808a13f11d4f021b82ae680647` は今回本文照合を完了した。

読了後の `git ls-remote` 再測定では、HQは締切SHAのまま。以下の5レーンは先端SHAのみ記録し、今回本文を読んでいないため未読・未検証として分離する。これらは今回の締切照合や判断根拠に含めない。

| レーン | 読了後に観測した先端SHA | 状態 |
|---|---|---|
| 事業1–15 | `464efa81317944b038717d2461202c877fe3e227` | SHAのみ・本文未読・未検証 |
| 事業16–50 | `129846a6474427a695b954e3ef70e7bc2a1dde7c` | SHAのみ・本文未読・未検証 |
| 事業51–100（代替） | `7b6aecc53428b2d397ab19f3056c85d2330fb385` | SHAのみ・本文未読・未検証 |
| 商業 | `c1eafd95b537210fdcdf461546c4cee7922a7206` | SHAのみ・本文未読・未検証 |
| CORE | `86158ae087bd078ebf184be6968b76fa6fb073f0` | SHAのみ・本文未読・未検証 |

再測定時HQ `84c2ac59751f9bba3f0bccac27a0ae982f92ec79` は締切から前進していなかった。Build先端も作業開始から `6d2aadad4cc1635ea22b64b213aecdc36e42b749` のまま。

## 制約と残件

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま保持し、訂正原典なしに修正していない。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回505）** P210 cutoff表不一致とClarify項目4の訂正原典、P391/P390と過去SHA出所差およびP466/HQ差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386とtracker証跡、Windows原票群1–11とCMD1020の根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。読了後に進んだ5レーンrefは次回本文確認が残る。

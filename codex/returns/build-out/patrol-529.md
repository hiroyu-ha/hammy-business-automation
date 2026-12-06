# 巡回529 — 巡回528後着6 refの本文・Git実体照合

## 前回完了本文と開始時Build先端

巡回528完了本文 `codex/returns/build-out/patrol-528.md` を実読した。報告SHA `bea166e7dcaab4be596e9bf61857af74dccb0fb0` は、作業開始時の `git ls-remote origin refs/heads/codex/build-out` 実測値 `bea166e7dcaab4be596e9bf61857af74dccb0fb0` と一致した。fetch後のBuild先端も同一。前回commitのparentは `35532e4e7ea36b17857feab148c3679cb5e8e45a`、subjectは `Aggregate patrol 528 lane returns`、author/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。巡回528本文path `codex/returns/build-out/patrol-528.md` のblob IDと内容再hashは `3a892a40837b029b4540c36a13139a6cbfc6f72f` で一致した。

開始時に `git ls-remote` で測定した6部門先端は、HQ `72abf7abb4d1ec6e091d3a078d8c387dad53025c`、事業1–15 `85d713a37ba02a0571e1c8d57bcf3f0df2fd50cd`、事業16–50 `25fdd9eb75224c0c1351903fcb15aecb283f9746`、事業51–100代替 `da7dcdae6115e517fa192b965ae8949d0c8a4fce`、商業 `6d4822a6502e054931305953417ba6b5b849c180`、CORE `536cb7143b4167d62fd7d948536fb4fc47d0df04`。いずれも巡回528でSHA-only・本文未読・未検証として分離されたrefと一致した。6件をfetchし、返却本文、commit parent、変更path/blobを確認した。

## 6部門返却の照合

| 部門・返却 | commit — parent | path / tree blob = 再hash | 本文で確認した内容 |
|---|---|---|---|
| HQ巡回535 | `72abf7abb4d1ec6e091d3a078d8c387dad53025c` — `dec86c6db810fde632cf7ab5c1e1af5eab7fe8a1` | `codex/returns/hq.md` / `e20e9e63861fd1dde28eaa861d5a4b9a557e695b` = 同値 | P534確認とBuild P527独立Git照合を記録。HQ518/519とBuild cutoff ref差、P466/HQ収載差の権威根拠は未取得・未解決。 |
| 事業1–15巡回545 | `85d713a37ba02a0571e1c8d57bcf3f0df2fd50cd` — `d01d41b7a1ed3fde6a7d7d0070df3988c74e1e9e` | `codex/returns/businesses-1-15.md` / `ab4ae3ca178acdaca013be0a1557c94c6425897c` = 同値 | P466のHQ側直接確認は本文で確立していない。他レーンの言及をHQ直接証拠に読み替えず、説明原典・独立業務証跡は未取得。 |
| 事業16–50巡回546 | `25fdd9eb75224c0c1351903fcb15aecb283f9746` — `d146650e68bc7e7dadc8c11f7c70e5ad7eaa9ef0` | `codex/returns/businesses-16-50.md` / `064546c2995538e49c4c282b1752973ff5ce0b91` = 同値 | P545本文の再照合と未確認事項を継続。P210 cutoff表不一致、Clarify項目4、P514/P513開始SHA差、P466/HQ収載根拠は未解決。 |
| 事業51–100代替巡回591相当 | `da7dcdae6115e517fa192b965ae8949d0c8a4fce` — `960654ee1952386cb9549983964503ce7c62e729` | `codex/returns/businesses-51-100.md` / `32c8f7922851f7e471ec698d3d3e61e8ae68804f` = 同値 | 巡回590本文の照合。これは代替laneの返却であり、B51通常laneや業務原票・QAの証明にはならない。 |
| 商業巡回536 | `6d4822a6502e054931305953417ba6b5b849c180` — `5fd287962db11c64b19fb91661638f5d77d837bb` | `codex/returns/commercial.md` / `960ad831b413443af15e73e6d9fb1c259ef70e33` = 同値 | 巡回535のGit tupleを照合。公式最新照合日、正規tracker、custodian/ACL、P386の独立検証は未取得・未確認のまま。 |
| CORE巡回558 | `536cb7143b4167d62fd7d948536fb4fc47d0df04` — `fae18b5e95ec55cbb81e4f9488e7b4bba1a03b75` | `codex/returns/core.md` / `ef28ea89c97f4fd0ccda9ff4c6d15baa8b77b83b` = 同値 | Windows原票群1–11はNot retrieved、CMD1020はBLOCKED。「取得5群」の一次根拠も未確認。 |

6件すべてでcommitの変更pathは表の返却本文1件であり、pathのGit tree blob IDと `git hash-object` による内容再hashが一致した。author/committerは各commitで `LPアトリエハマ <lpatorieham@gmail.com>`。これにより巡回528で分離された6 refの返却本文照合を完了した。これはGit上の返却記録とblobの整合確認であり、独立した業務原票・owner/claim・receipt/QA・監査の認証ではない。

## 実読後に進んだref

返却本文の実読後に再測定したところ、HQ `dc25fa0b61fd83a1f931e81e9c4da0fece84138c`、事業1–15 `8dbb7a887d94158039517c9ff537d12cbaa7164a`、事業51–100代替 `10c2f8e54899318091f0c9eaee301eab0f9d7d20` にrefが進んでいた。ここではSHAのみを記録し、本文未読・未検証として分離する。これらの本文内容や照合結果は推定していない。事業16–50、商業、COREは開始時cutoffから進行を確認しなかった。Build先端はこの時点で `bea166e7dcaab4be596e9bf61857af74dccb0fb0`。

## 維持事項・残件

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得情報は推測で補っていない。今回のGit文書照合はjobの実行・receipt・監査・宛先側照合・7日安定性の証拠に算入しない。

**やりのこしたことは？（巡回529）** P210 cutoff表不一致とClarify項目4の訂正原典、P466/HQ・HQ518/519とBuild cutoffの記載差の権威根拠、P514/P513開始SHA差の独立測定記録、部門owner/claim・独立業務原票・receipt/QA、B51通常lane、商業P386と正規tracker/custodian/公式照合日の証跡、Windows原票群1–11・CMD1020と「取得5群」記載の一次根拠、既存7 jobの履歴・receipt・監査・宛先側照合・7日安定記録が残る。読了後に進んだHQ/B1/B51代替の3 refは本文未読・未検証。

# 巡回528 — 巡回527分離refの本文照合と6レーン集約

## 前回完了本文と開始時先端

巡回527完了本文 codex/returns/build-out/patrol-527.md を実読した。報告SHA 35532e4e7ea36b17857feab148c3679cb5e8e45a は、開始時 git ls-remote origin refs/heads/codex/build-out の実測値 35532e4e7ea36b17857feab148c3679cb5e8e45a と一致した。前回Build commitのparentは e9f58f89395b1820e5accc8714b9adb281290047、subjectは Aggregate patrol 527 lane returns、author/committerは LPアトリエハマ <lpatorieham@gmail.com>。前回本文のtree blob IDと再hashは 48e802c7ccf47424b9ca3a20903718ac8414f414 で一致した。

作業開始時にGit identityを LPアトリエハマ <lpatorieham@gmail.com> に設定し、今回の最初のコミット前に git log で既存HEADのauthor/committerを確認した。開始時のls-remote部門先端はHQ dec86c6db810fde632cf7ab5c1e1af5eab7fe8a1、事業1–15 d01d41b7a1ed3fde6a7d7d0070df3988c74e1e9e、事業16–50 d146650e68bc7e7dadc8c11f7c70e5ad7eaa9ef0、事業51–100代替 960654ee1952386cb9549983964503ce7c62e729、商業 5fd287962db11c64b19fb91661638f5d77d837bb、CORE fae18b5e95ec55cbb81e4f9488e7b4bba1a03b75。すべて指定cutoffと一致した。

## 6レーンの本文・parent・path/blob照合

6件のcommit本文、親、author/committer、変更path、返却本文を実読した。tree blob IDと同commit時点のpath本文から計算したhash-object値は各件一致した。

| レーン | commit | parent | subject | path / tree blob = 再hash |
|---|---|---|---|---|
| 経営HQ | dec86c6db810fde632cf7ab5c1e1af5eab7fe8a1 | 7a2844f841b357d919cb980c968f23b4646ad560 | Record HQ patrol 534 verification | codex/returns/hq.md / f9d62481d47a50ba77f855bc8222cbc641bdec66 |
| 事業1–15 | d01d41b7a1ed3fde6a7d7d0070df3988c74e1e9e | 251ceae031d4dc1da970d8fc1e7832e2f0e99195 | Record patrol 544 P466 HQ follow-up | codex/returns/businesses-1-15.md / 09abf31a1a8ce00eaf9b01467f46d5947c5326d2 |
| 事業16–50 | d146650e68bc7e7dadc8c11f7c70e5ad7eaa9ef0 | 67841cedf5604b72ad0c969f8c50ff54b234ac64 | Record patrol 545 reconciliation | codex/returns/businesses-16-50.md / a1f957f69ec094b07ab803d64eefc31c2c55c713 |
| 事業51–100（代替） | 960654ee1952386cb9549983964503ce7c62e729 | 68dcd8b130c1b0304a78055275f972b560279aaa | Record businesses 51–100 patrol 590 verification | codex/returns/businesses-51-100.md / 98cc9a92eb017e0d0bc4aa0f6addab643c1271ae |
| 商業 | 5fd287962db11c64b19fb91661638f5d77d837bb | 671a8d341b236da35260f3a7bed8e46e5de7acd3 | Record patrol 535 reconciliation | codex/returns/commercial.md / 393ae4a4338c47ca2841f2f2c0afe9baa580a902 |
| CORE | fae18b5e95ec55cbb81e4f9488e7b4bba1a03b75 | 5e9d2296879e4c64bd367cf0884c57b218600e2e | Record patrol 557 evidence reconciliation | codex/returns/core.md / ffdb4f1b2b361d0bb7e3a0ddbc701d24ec44db46 |

全6件のauthor/committerは LPアトリエハマ <lpatorieham@gmail.com>。巡回527でSHA-only・本文未読・未検証として分離されていた6 refを今回本文照合し、確認済みに更新した。

本文上の留保：HQ P534はP466/HQ収載差とHQ518/519・Build cutoff ref差の権威根拠が未取得と記載。事業1–15 P544ではP466のHQ直接収載は確認できず、他laneの検索結果をHQ独立証拠に読み替えていない。事業16–50 P545はP210 cutoff表不一致、Clarify項目4、P514/P513開始SHA差等を未解決として列記。B51 P590相当は代替レーンの照合で、通常laneの代替ではない。商業P535はP386未検証、tracker/custodian/公式照合日・業務原票は未取得または未確認。CORE P557ではWindows原票群1–11がNot retrieved、CMD1020がBLOCKEDで、「取得5群」の根拠receipt等も未取得としている。これは各返却文書とGit構造の照合であり、独立業務原票・receipt/QAの認証ではない。

## 読了後に進んだref

本文照合後の最初の再測定ではB51代替 da7dcdae6115e517fa192b965ae8949d0c8a4fce、商業 6d4822a6502e054931305953417ba6b5b849c180、CORE 536cb7143b4167d62fd7d948536fb4fc47d0df04 へ進行していた。最終コミット前の再測定ではHQ 72abf7abb4d1ec6e091d3a078d8c387dad53025c、事業1–15 85d713a37ba02a0571e1c8d57bcf3f0df2fd50cd、事業16–50 25fdd9eb75224c0c1351903fcb15aecb283f9746 にも進行。最終測定時のBuild先端は 35532e4e7ea36b17857feab148c3679cb5e8e45a、B51代替・商業・COREはそれぞれ上記最初の再測定値のまま。最終ref6件をSHAのみ記録し、本文未読・未検証として分離した。これら後着refを今回の検証cutoffや根拠には算入しない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側の定期jobの作成・変更・再有効化なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決のまま。未取得情報は推測で補っていない。独立監査・receipt/QA・宛先側照合・7日安定性の追加証拠ではないため安定日数は加算しない。

**やりのこしたことは？（巡回528）** 最終測定で進んだHQ 72abf7abb4d1ec6e091d3a078d8c387dad53025c、事業1–15 85d713a37ba02a0571e1c8d57bcf3f0df2fd50cd、事業16–50 25fdd9eb75224c0c1351903fcb15aecb283f9746、事業51–100代替 da7dcdae6115e517fa192b965ae8949d0c8a4fce、商業 6d4822a6502e054931305953417ba6b5b849c180、CORE 536cb7143b4167d62fd7d948536fb4fc47d0df04 の本文照合。P210 cutoff表不一致・Clarify項目4の訂正原典、HQ518/519・P466/HQの権威根拠、P391/P390とP514/P513開始SHA差の独立測定記録、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386のtracker/custodian/公式照合日、Windows原票11群・CMD1020・「取得5群」差の一次記録、既存7 jobの履歴・receipt・監査・宛先側照合・7日安定記録が残る。

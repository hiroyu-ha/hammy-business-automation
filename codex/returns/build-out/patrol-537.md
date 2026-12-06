# 巡回537 — 6レーン返却の照合とB51 SHA表記差

## 前回完了本文・開始時Build先端

巡回536完了SHA `3615c9e8c27a0395f24da41897733cb220153b7a` は、開始時 `git ls-remote origin refs/heads/codex/build-out` 実測値 `3615c9e8c27a0395f24da41897733cb220153b7a` と一致した。開始時Build commitのparentは `04faa5d4538941be33d4849ef22e15df6fc290f1`、subject `Aggregate patrol 536 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。巡回536完了本文 `codex/returns/build-out/patrol-536.md` を実読し、前回報告とGit実体を照合した。identityを指定値に設定し、作業前の `git log` でauthor/committerを確認した。

開始時 `ls-remote` の6 lane先端は依頼記載と一致した：HQ `7a94fb8c5283aaa6e0758fb8693c868002f6c7a8`、事業1–15 `487d6bae32e589f13bb2db09d837522d52f081d9`、事業16–50 `a0a31f7d490dbae00016fcc6118a3a610bc97a24`、B51代替 `4fc460d5404fc6c231f1d9d239aa8208bf443633`、商業 `159818348115ce09096a03135aef4c7ca5f14f7e`、CORE `359881b0986d9ae32724cf3ab679333b30032a83`。測定後にfetchして本文・親・変更pathを照合した。

## 締切6件のGit実体

| lane / cutoff | commit — parent | 変更path | tree blob = `git hash-object` 再計算 |
|---|---|---|---|
| HQ P543 | `7a94fb8c5283aaa6e0758fb8693c868002f6c7a8` — `201522cd4b0afa44a0d2f1bcbcd8038f7fed3d6f` | `codex/returns/hq.md` | `c9f8cc73d98830f2baeaad3054e7fded86859d41` = 一致 |
| 事業1–15 P553 | `487d6bae32e589f13bb2db09d837522d52f081d9` — `e6be584092d71cdc7ec4aee25a32beb64f6e356c` | `codex/returns/businesses-1-15.md` | `7a6776e4ee1f01156cd48c2c1f10c2715f778509` = 一致 |
| 事業16–50 P554相当 | `a0a31f7d490dbae00016fcc6118a3a610bc97a24` — `06cc134ee8bb84e63e0b9211aa5d9549fc93e25f` | `codex/returns/businesses-16-50.md` | `7155d454965c842c989d3884d99f64af616a8b81` = 一致 |
| 事業51–100代替 P599相当 | `4fc460d5404fc6c231f1d9d239aa8208bf443633` — `81af63b8e9c04bf91f54c318967bea243eb9680d` | `codex/returns/businesses-51-100.md` | `a19ee63181717e6be73dfd73b12ae48e734093bb` = 一致 |
| 商業 P544 | `159818348115ce09096a03135aef4c7ca5f14f7e` — `0b97947526b78a019efebbaea94bf169f5986bcf` | `codex/returns/commercial.md` | `0159275825d7347a4f8af9d849712680a574aa9e` = 一致 |
| CORE P566 | `359881b0986d9ae32724cf3ab679333b30032a83` — `dcb37013d6c85cc97ee53680d72dfb31a4b1915e` | `codex/returns/core.md` | `b116eafd364efbfdbbf1e2d22f3707dae451856e` = 一致 |

全6件でcommit本文、parent、変更path、tree blobを確認した。各path内容への `git hash-object` 再計算値はtree blobと一致。返却内容の留保は原文どおり維持し、これらのGit文書照合を独立業務原票や外部証跡とは扱わない。

## B51代替 39桁表示と40桁SHAの扱い

開始cutoff `4fc460d5404fc6c231f1d9d239aa8208bf443633` は40桁の完全SHAで、開始時のB51代替 `ls-remote` と一致し、当該commit本文・parent・path/blob・再hashを確認した。P599相当本文も、同じ完全SHAが開始時先端であると記載している。

ユーザー申告の前回実画面における39桁表示と、今回の40桁完全表示との差を確認した。Git上の巡回536本文には `4fc460d5404fc6c231f1d9d239aa8208bf443633` が40桁で記録され、P599相当本文にも同じ40桁があり、commit親子関係も一致する。したがって40桁値を正準値として扱う。39桁表示は不完全な表示として区別し、欠けた文字列や別refを推測・生成しない。確認可能な履歴に別commitを示す証拠はない。

追加fetch後に得たB51代替P600相当 `323e64fb3fa64050e10847069ad04c6e218da9fc` はP599 `4fc460d5404fc6c231f1d9d239aa8208bf443633` の子であり、本文・parent・path/blob (`codex/returns/businesses-51-100.md`, `939b234483d9e52b65b413d677520178119cd1be`)・再hashを照合した。P600本文にも39桁表示と40桁正準値の差は解消済みとある。これは開始cutoff後の後着本文確認として記録する。

## 作業中・読了後のref進行

全codex refsを再測定したところ、Buildは `3615c9e8c27a0395f24da41897733cb220153b7a` のまま。B51代替は開始cutoff `4fc460d5404fc6c231f1d9d239aa8208bf443633` から `323e64fb3fa64050e10847069ad04c6e218da9fc` へ進行し、上記のとおり本文確認済み。その他5 laneの後着先端は次のSHAのみを記録し、本文未読・未検証として分離する：HQ `89f2bdcffebf33981794e2234717d4e69ddd8444`、事業1–15 `364136952fdd091c3dcd21d32040f4725c5a186b`、事業16–50 `f3e18e38c8ac2126a2940d155056967ae763811a`、商業 `89fb5b30ab66568333067f94e786c634d64a2561`、CORE `83e9b934fe251e59d022249cd325cc581a672d75`。これらは巡回537の締切本文照合に混ぜず、独立証拠・安定性根拠に算入しない。

## 維持事項・やりのこし

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま維持。未取得事項を推測で補っていない。Git返却文書照合は独立業務原票、receipt/QA、独立監査、宛先側照合、job実行や7日安定性の証拠ではない。

**やりのこしたことは？（巡回537）** P210 cutoff表不一致・Clarify項目4の訂正原典、P466/HQ記載差の権威根拠、各laneのowner/claim・独立業務原票・receipt/QA、B51通常lane、商業P386とtracker/custodian/公式照合日の証跡、Windows原票群1–11・CMD1020と「取得5群」記載の一次根拠、既存7 jobの履歴・receipt・監査・宛先側独立照合・7日安定記録、ならびに後着HQ/B1/B16/商業/CORE各refの本文照合が残る。

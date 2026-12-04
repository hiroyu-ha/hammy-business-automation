# 巡回327集約

実施日: 2026-12-04（JST）

## 前回完了・開始時Build先端

巡回326完了本文 `codex/returns/build-out/patrol-326.md` を実読した。報告SHA `b452404a5af2c96d4eeb2245f7ff49563fa56d18` は開始時 `git ls-remote` の `codex/build-out` 先端と一致した。P326 commitは親P325 `2a34889f996e425ed0bc83e7020a15e36b51f3b4`、報告path `codex/returns/build-out/patrol-326.md` のblobは `cedfd7072f7bc840dc31c814722b06d74c47555b`。開始前の `git log` でidentity `LPアトリエハマ <lpatorieham@gmail.com>` を確認した。

## 開始時に実測したrefと本文照合

開始時にGitHub URLの対象headsを `git ls-remote` で再測定してからfetchした。下表の各commit、parent、本文path/blobをGit objectで照合し、追加差分本文を実読した。

| レーン / cutoff | commit / parent | 実読path — blob | 確認 |
|---|---|---|---|
| Build P326 | `b452404a5af2c96d4eeb2245f7ff49563fa56d18` / P325 `2a34889f996e425ed0bc83e7020a15e36b51f3b4` | `codex/returns/build-out/patrol-326.md` — `cedfd7072f7bc840dc31c814722b06d74c47555b` | 前回完了本文・SHA・開始先端を照合。P391のcommit/parent/path/blob tupleは実体と一致。 |
| HQ P334 | `f4b07bf23419e9083fda8f012648f030b95fb2b3` / P333 `f871fa4dd9e51f9564f6dcf394ad05fd932c3e43` | `codex/returns/hq.md` — `27639e35766774789b816a862fdc0aac21e0da96` | P334本文を実読。P391代替参照は正確なtupleで記録。 |
| 事業1–15 P349 | `7de0fcaa9c02e847fd48e254411edadc4619a630` / P348 `6f3a15658e4a0aa9b5a2c5bfb006802c3548b852` | `codex/returns/businesses-1-15.md` — `415b513d4b08cf6054f712a35cb70669a3c67530` | P349本文を実読。P348完了SHAと開始時refを照合した記録。新しい業務原票・QAは確認できない。 |
| 事業16–50 P345 | `a8bdbbed900c4df91d3551ef4dc7fb6075005b0e` / P344 `d941b2db91cb1de4279217a8b14e74feb04eea7f` | `codex/returns/businesses-16-50.md` — `af1f93a093f7e98ebda3a12b3a07de1a5425ed61` | P345本文を実読。P391参照のblob SHAに末尾 `c` が欠ける差を確認（下記）。 |
| 事業51–100代替P392相当 | `9650edd8409777b12603afff1c64ee9dc05b8572` / P391 `0abcc43229a6d46148e3dc7d649b3e4f8c206290` | `codex/returns/businesses-51-100-alt.md` — `600aa0b47cf8b2a2f198a9e0ec8622575494e941`。通常path `codex/returns/businesses-51-100.md` — `88e54edfef2845a68937cdfed037e07e70a2d5c9` | P392最小要旨を実読。通常laneは未確認。 |
| 商業P341 | `225ea1e16b219e11b29e18ab0d50dd73a45559d7` / P340 `9f6673fb60ec647ea5b68f8edd8ce152aa1f6b82` | execution `codex/returns/commercial-execution.md` — `ac1f99ca005ef7b2df8fbcd644e7c402c74454b7`; handoff `codex/returns/commercial-owner-handoff.md` — `42a7b02bee11a94c82e21587b07683a67ad85255`; division `divisions/commercial-execution.md` — `169647ec7ae1842fa10a390aedc8dc3b49f7899e` | P341本文と変更3 pathを実読。tracker正本の独立原票は未取得。 |
| CORE P360 | `fdd7fcc73aec28ead288093c774b7d233c1d27f8` / P359 `acb43efa4c9a4ef12b3aaad6c48252db03476187` | `codex/returns/core.md` — `5aa5d8c0873d6916eb5300c47238db01e8fcb4a6` | P360本文を実読。P391代替参照は正確なtupleで記録。Windows/CMD1020の一次証跡は新規確認できない。 |

`codex/businesses-51-100-alt-return` は開始時 `ls-remote` で見つからず、実測された `codex/businesses-51-100-return` のP392 commitは代替pathを更新していた。通常文書pathのblobは上記のまま。代替文書を通常laneの返却・業務証跡とは扱わない。

## P391参照差の照合

P391実commit `0abcc43229a6d46148e3dc7d649b3e4f8c206290` のparentはP390 `cdf65d5f94bfcc051581e2801b13752a9a688d6d`、代替path `codex/returns/businesses-51-100-alt.md` のblobは `1aaab9a3eeb94c9a5dbd67a6265c6388b8b41a7c`。B16 P345本文のP391行はblobを `1aaab9a3eeb94c9a5dbd67a6265c6388b8b41a7` と記し、末尾の `c` が欠落している。B51代替P392の指摘を実読し、B16 P345の該当行とGit objectを照合した結果も不一致である。HQ P334、CORE P360およびBuild P326の参照は完全SHA・parent/path/blobが実体と一致する。B51代替P392はBuild P326のP391参照が実体と一致した旨も記録しており、Build P326の本文と照合できる。

訂正commit、訂正原典、誤記の発生元は確認できていない。したがってB16 P345のP391 blob参照差は未解消として維持し、推測で修正しない。

## 継続事項・制約

P210 cutoff表不一致とClarify項目4は未解決。P391/B16 P345を含む参照差の訂正原典、Clarify項目4の訂正commit/private全ref inventory、各部門の現owner/claim・業務原票・receipt/QA、事業51–100通常laneの正規ref・本文、Windows原票11群とCMD1020のissuer/実行/受領証跡、既存7 jobの履歴・receipt・設定監査・宛先側独立重複照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日は未取得または未確認。CMD1020は `BLOCKED` 維持。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。job・queue・runner・モデル・設定は変更していない。未取得事項は推測で補っていない。

**やりのこしたことは？（巡回327）** P391/B16 P345のblob参照訂正commit・原典、P210 cutoff訂正原典、Clarify項目4/private ref一覧、業務原票・owner/claim・receipt/QA、事業51–100通常lane、Windows原票11群/CMD1020証跡、既存7 jobの監査・独立照合・7日安定記録、商業tracker正規情報を取得して照合する。

## 追加再測定で確認した後着cutoff

追加の `git ls-remote` では、事業16–50が開始cutoff P345からP346へ進んでいた。他laneはこの再測定で変化していない。P346 commit `1e30937d9f07ec942eb3f2a7a37a6822f26754b8` のparentはP345 `a8bdbbed900c4df91d3551ef4dc7fb6075005b0e`、Git時刻は2026-12-04 21:21:06 JST、`codex/returns/businesses-16-50.md` のblobは `a7dc39ee39cf14c6f773103e1cbec77eb41b1d9b`。本文を実読し、P345の先端照合記録およびP391 blob参照差の指摘を確認した。これはP345の後着確認cutoffとして扱い、独立した業務原票・owner/claim・receipt/QAや訂正原典を示すものではない。

本巡回で観測した最新headsは、Build `b452404a5af2c96d4eeb2245f7ff49563fa56d18`、HQ `3555e72c79e2c124f7b5a68eab2898b6d50c0923`、事業1–15 `7de0fcaa9c02e847fd48e254411edadc4619a630`、事業16–50 `1e30937d9f07ec942eb3f2a7a37a6822f26754b8`、事業51–100代替 `9650edd8409777b12603afff1c64ee9dc05b8572`、商業 `9d1fdbd0ceaba87fd6785bb4a84255519bd4984c`、CORE `9ee1194ff7e87565ab90a1d5e640aaff557fd258`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`。通常名のB51返却は独立に確認できていない。

### さらに再測定で後着したCORE P361

追加の `git ls-remote` でCOREがP360からP361へ進んだことを確認し、fetchして本文を実読した。P361 `9ee1194ff7e87565ab90a1d5e640aaff557fd258` / parent P360 `fdd7fcc73aec28ead288093c774b7d233c1d27f8` / Git時刻 `2026-12-04T21:22:39+09:00` / `codex/returns/core.md` blob `245ec13300227e77cf65df4812aece67ddbe529a`。P361はP360の報告SHA・開始ref照合と既知cutoffを記録している。記載を実読したが、新たなWindows原票11群、CMD1020 issuer ACK・実行・受領証跡、7 jobの独立receipt/audit等は確認できない。これらの未取得状態を引き継ぐ。

P210 cutoff不一致、Clarify項目4、P391 blob参照差は未解決のまま。STOP・HOLD50維持、判定変更・PASS格上げなし、対外送信なし。未取得事項を推測で補っていない。

**やりのこしたことは？（巡回327・追加cutoff）** P210 cutoff訂正原典、Clarify項目4訂正commit/private全ref inventory、P391/B16 P345 blob参照差の訂正原典、各部門の現owner/claim・業務原票・receipt/QA、B51通常lane、Windows原票11群とCMD1020証跡（BLOCKED維持）、既存7 jobの履歴・receipt・監査・宛先側独立照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日の取得と照合。

# 巡回329集約

実施日: 2026-12-04（JST）

## 前回完了本文と開始時先端の照合

巡回328完了本文 `codex/returns/build-out/patrol-328.md` を実読した。報告SHA `6c66939da6db7dfcbabe48b084f10a35d59a64f5` は、開始時の `git ls-remote` で実測した `codex/build-out` 先端と一致した。P328 commitのparentはP327 `a551d50bebba390c1f0998015c058fe844585eed`、本文blobは `33842dab759099ba5871814c593403a166c6f2cb`。指定Git identity `LPアトリエハマ <lpatorieham@gmail.com>` を設定し、最初のコミット前に `git log` で署名を確認した。

## 開始時cutoff — ref、parent、本文blob

開始時に各refを `git ls-remote` で再測定してfetchし、本文・commit parent・path/blobを照合した。

| レーン / 開始cutoff | commit / parent | 実読path — blob | 確認範囲 |
|---|---|---|---|
| Build P328 | `6c66939da6db7dfcbabe48b084f10a35d59a64f5` / P327 `a551d50bebba390c1f0998015c058fe844585eed` | `codex/returns/build-out/patrol-328.md` — `33842dab759099ba5871814c593403a166c6f2cb`。関連する6文書もP328 reportでblob照合済み。 | 前回完了SHAと開始先端の一致を確認し、cutoff/後着記録・未解決事項を実読。 |
| HQ P336 | `16016fdf8fb28be608c3fd0615d3b3dd3fe54e4f` / P335 `3555e72c79e2c124f7b5a68eab2898b6d50c0923` | `codex/returns/hq.md` — `595f5bb6fe317db22e4d7756503719b9679dc7b3` | P336 verification本文・cutoff表を実読。公開参照であり業務原票の独立証明とは区別。 |
| 事業1–15 P350 | `ccda8a454e137b7510f7280e706a838834820acb` / P349 `7de0fcaa9c02e847fd48e254411edadc4619a630` | `codex/returns/businesses-1-15.md` — `16cbedf1afc6e933f52b8df1e7b62eefe43366f9` | P350本文・cutoff表を実読。新しい業務原票・QAの独立提示はない。 |
| 事業16–50 P347 | `ff42e6544a345b02f889c8cc0b252f32d2fc9250` / P346 `1e30937d9f07ec942eb3f2a7a37a6822f26754b8` | `codex/returns/businesses-16-50.md` — `3d243f1e88087b297197ae89a71acd694f085d06` | P347 cutoff照合本文を実読。P391のblob参照差は未解消と記載。 |
| 事業51–100代替 P394相当 | `d7a2e2d2123b7849cda3a2d7cc67280ae0d203a4` / P393 `f2795a3de210c94fca95dad0bf7a15190b46c83c` | 代替 `codex/returns/businesses-51-100-alt.md` — `d7d4d342c193e394316e7ebde8d3ab451ba9aea6`; 通常path `codex/returns/businesses-51-100.md` — `88e54edfef2845a68937cdfed037e07e70a2d5c9` | P394最小要旨を実読。代替文書のみ更新。通常レーンは未確認。 |
| 商業P343 | `e767489a6310a50a5a36d785b09825a003a1326d` / P342 `9d1fdbd0ceaba87fd6785bb4a84255519bd4984c` | execution `codex/returns/commercial-execution.md` — `da6c7037c92994f9f70933ea3634a1cede2230d6`; owner-handoff — `713a119f3467f0de4520c239ce6c32382cceed5b`; division — `609f3dcc814be1bfcd14c5e3b2c4c1a3d54d986c` | 3文書とP343本文を実読。tracker正本・custodian・公式照合日の独立証明ではない。 |
| CORE P361 | `9ee1194ff7e87565ab90a1d5e640aaff557fd258` / P360 `fdd7fcc73aec28ead288093c774b7d233c1d27f8` | `codex/returns/core.md` — `245ec13300227e77cf65df4812aece67ddbe529a` | P361本文を実読。Windows/CMD1020等の新しい一次証跡は確認できず。 |

開始時の `codex/businesses-51-100-return` は代替文書P394を指し、通常pathのblobは `88e54edfef2845a68937cdfed037e07e70a2d5c9` のまま。別名 `codex/businesses-51-100-alt-return` は `ls-remote` で確認できなかった。B51通常レーンの本文・業務証跡は未確認として区別する。

## P394が記録した参照差

P394は、Build P328・HQ P336・B16 P347・Commercial P343の公開文書がP393 tupleを記載していると報告する一方、Build P328本文でcutoff表のP393参照と説明本文がP392を対象としている番号差を指摘している。P394の変更はB51代替pathだけであり、Build側の訂正commitや番号差の作成元・権威原典ではない。P393/P392の説明差は未解消として記録し、推測で訂正していない。

また既知のB16 P345内P391 blob記載は、実tree blob `1aaab9a3eeb94c9a5dbd67a6265c6388b8b41a7c` に対して末尾 `c` が欠落している。P346、P347、P393、P394の各文書が差または正しい値を記録するが、元の訂正原典・訂正commitは未取得のまま。

## 作業中の後着と最終再測定

初回の再測定では追加前進なしだったが、後続の `git ls-remote` でHQ、B16、商業の先端前進を確認した。以下に別cutoffとして追記し、開始cutoffには遡及して混ぜない。

## 未解決事項・制約

P210 cutoff表不一致とClarify項目4は未解決。P393/P392説明差、P391/B16 P345 blob差、その他既知参照差の訂正原典と権威時点記録、Clarify項目4の訂正commit/private ref全件一覧、各部門の現owner/claim・業務原票・receipt/QA、B51通常レーン、Windows原票11群・CMD1020のissuer ACK/実行/受領証跡、既存7 jobの全履歴・receipt・設定監査・宛先側独立重複照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日は未取得または未確認。CMD1020は `BLOCKED` 維持。未取得情報を推測で補っていない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。job・queue・runner・モデル・設定は変更していない。

**やりのこしたことは？（巡回329）** P210 cutoff訂正原典、Clarify項目4の訂正commit/private全ref inventory、P393/P392番号差とP391/B16 P345 blob差の訂正原典、各部門のowner/claim・業務原票・receipt/QA、B51通常レーン、Windows原票11群・CMD1020証跡、既存7 jobの履歴・receipt・監査・宛先独立照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日の取得・照合が残る。

## 追加後着cutoff（最終再測定で確認）

後続の `git ls-remote` でHQ、B16、商業の先端が開始時から前進していた。各refをfetchし、commit・parent・path/blob・本文を照合した。公開Git文書上のcutoff記録であり、独立した業務原票・現owner/claim・receipt/QAの取得とは区別する。

| レーン / 後着cutoff | commit / parent / Git時刻 | 実読path — blob | 照合内容 |
|---|---|---|---|
| HQ P337 | `5998e4efd37c3eaa6a4dae46bdeaa3662cba963d` / P336 `16016fdf8fb28be608c3fd0615d3b3dd3fe54e4f` / 21:38:29 JST | `codex/returns/hq.md` — `fe5525b6b0b7f5b3947179d1659367bdf6303826` | P337検証本文を実読。P336 cutoffと既存参照記録の検証更新。新しい業務原票・訂正原典・独立owner/claim・receipt/QAは確認できず。 |
| 事業16–50 P348 | `8bcee5e919f67b236b53c611ed174b8a36041d74` / P347 `ff42e6544a345b02f889c8cc0b252f32d2fc9250` / 21:37:45 JST | `codex/returns/businesses-16-50.md` — `7cc68ac7cc5451d5584e9b312b606c46f9c0deef` | P347 tupleと後続参照cutoffを実読。公開参照の再照合で、新しい業務原票・現owner/claim・receipt/QAの独立証跡は確認できず。 |
| 商業P344 | `04c453f0a7b690179d611cbb2ebe9bf21113eab3` / P343 `e767489a6310a50a5a36d785b09825a003a1326d` / 21:39:06 JST | `codex/returns/commercial-execution.md` — `7fbd7b4730b7724fdb36d5229884b13f9a5d1793`; `codex/returns/commercial-owner-handoff.md` — `e7b9c511261c79cea627cb3f8e16eaeb3246911d`; `divisions/commercial-execution.md` — `5e72bb53616aad2c2f2808585ef9691280f88dd6` | P343 cutoffを引き継ぐP344本文と3 pathを実読。tracker正本・custodian・公式最新照合日の一次原票は未取得で未解決。 |
| CORE P362 | `f7ea870beef9a730577afa734e3485be39e5b243` / P361 `9ee1194ff7e87565ab90a1d5e640aaff557fd258` / 21:41:04 JST | `codex/returns/core.md` — `acb0847583cbf9ddffdeeb7a68599f17da30b48d` | P361 Windows原票一覧を照合した追記。新規原票bytes、private manifest/receipt、独立受領記録なし。Windows群別内訳未確認、CMD1020 `BLOCKED` を維持。 |

最終再測定時のheads：Build `6c66939da6db7dfcbabe48b084f10a35d59a64f5`、HQ `5998e4efd37c3eaa6a4dae46bdeaa3662cba963d`、B1 `ccda8a454e137b7510f7280e706a838834820acb`、B16 `8bcee5e919f67b236b53c611ed174b8a36041d74`、B51代替 `d7a2e2d2123b7849cda3a2d7cc67280ae0d203a4`、商業 `04c453f0a7b690179d611cbb2ebe9bf21113eab3`、CORE `f7ea870beef9a730577afa734e3485be39e5b243`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`。追加後着は開始cutoffと混同していない。B51通常laneは今回も未確認。

P328のP393/P392説明番号差、P391 blob SHA記載差、P210 cutoff不一致、Clarify項目4はいずれも訂正原典未取得で未解決のまま。後着cutoffからこれらを解消する原典は確認できなかった。

STOP・HOLD50維持。対外送信なし。判定変更・PASS格上げなし。未取得・未着を推測で補っていない。

**やりのこしたことは？（巡回329）** P210 cutoff訂正原典、Clarify項目4の訂正commitとprivate全ref inventory、P393/P392番号差とP391 blob差の権威原典、部門別の現owner/claim・業務原票・receipt/QA、B51通常laneの現行ref・本文・証跡、Windows原票11群とCMD1020のissuer/実行/受領証跡（CMD1020はBLOCKED維持）、既存7 jobの履歴・receipt・設定監査・宛先側独立重複照合・7日連続安定記録、商業trackerの正規所在・custodian・公式照合日の取得・照合が残る。

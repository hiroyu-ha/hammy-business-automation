# 巡回322集約

実施日: 2026-12-04（JST）
対象: `codex/build-out`

## 前回完了・開始先端の照合

巡回321完了本文 `codex/returns/build-out/patrol-321.md` を実読した。報告SHA `46e7e49685eb3d7fc5a6b3cdbd3845bd4a1e1ade` は開始時の `git ls-remote` による `codex/build-out` 先端と一致した。巡回321のparentはP320 `7d143d3180ce45094050a651c30b24703f7c13ec`。今回指示文にある「開始時先端」7d143d…はP320のSHAであり、巡回321完了後の実先端ではなかった。開始時の実測値46e7…を正として採用した。

## 開始時cutoff — 実測先端

開始時に対象refを `git ls-remote` で再実測してからfetchした。ユーザー指定の巡回番号と、実測ref先端の番号・履歴に差がある場合は、実測値を優先し、前段cutoffも別に照合した。

| lane / 開始時実測cutoff | commit / parent | 実読path — blob | 照合結果 |
|---|---|---|---|
| Build P321 | `46e7e49685eb3d7fc5a6b3cdbd3845bd4a1e1ade` / P320 `7d143d3180ce45094050a651c30b24703f7c13ec` | `codex/returns/build-out/patrol-321.md` — `9c6660c3513065b075ffb44a70bed7e6910aa1a8`、FINAL-v2 — `8961fa505f01fac8e23de668f96145cb1b6c519a` | 巡回321本文・報告SHA・parentを照合。7ファイル更新を確認。 |
| HQ P328 | `b9017f05c979b40455a755b627ae9b39e46fee1d` / P327 `c4131c336f7477092679ed9a2b1c52907737b173` | `codex/returns/hq.md` — `9c0a51ee8a8e620d6d588f12f71710b1b3604191` | P328本文を実読。P327からの後続記録であることをparentで確認。 |
| 事業1–15 P342 | `afe0f924c91f546a5f16d5a4636c48c3cf0df439` / P341 `0167dfa6becbaa5fb3b08b3311fbc5597d4a9fa1` | `codex/returns/businesses-1-15.md` — `5c8f1d57629a3dc1e9f7cfc16f593f278934a029` | P342本文・差分を実読。指示にあるP341はparentとして別に照合。 |
| 事業16–50 P339 | `41a73832f57b3f98aa70ab57055325b0f471d501` / P338 `cbe6da8e88382edf3059c8a152012f82b0b5a062` | `codex/returns/businesses-16-50.md` — `1304b4270062d2624d1a1f481ef746d6a9d704b8` | P339本文・差分を実読。指示に記載されたP339のSHA cbe6…は実際にはparentのP338で、実測P339は41a…と区別。 |
| 事業51–100代替 P384相当 | `46c8a06d691e244e91e82b4236ecc1b2a6872931` / P383 `31a8b7648df34a1554a57351163d338b6e58e193` | `codex/returns/businesses-51-100-alt.md` — `21b50b089b544511c48e20b7a54d0436edd74522` | P384最小要旨を実読。指示にあるP383はparentとして照合。通常レーンの返却とは扱わない。 |
| 商業P335 | `386a01fb0dbef2ea8c2353aad3c58bdda8be1704` / P334 `65362d4b71615d4dc8e3c667be4254ff0f5d6c07` | execution `codex/returns/commercial-execution.md` — `c7c96e5527662ea706caf85d3e83758da7b1e827`; owner-handoff — `2e645162315dc972774db5e55e56152f587a5708`; division — `41f9a0bd2c8decc1aa2e28990d2bbd2585979f73` | 3文書を実読。parentと各blobを確認。 |
| CORE P355 | `92ca4da8f1c28ebb0cd0a4c19fbb261b2528b779` / P354 `ea26931fe39506a4ade9a69869496c585f7bf002` | `codex/returns/core.md` — `de294caca5366f55498706475a099e2a4c21c259` | P355本文を実読。指示にあるP354はparentとして照合。 |
| Clarify固定ref | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 先端・path/blob確認。項目4の訂正commitとprivate全ref一覧は未取得。 |
| feat固定ref | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | 指示対象ref先端 | 参照先端として記録。業務証跡とは扱わない。 |

指定cutoffの差：HQ P328は実測先端と一致。B1 P341 `0167dfa6becbaa5fb3b08b3311fbc5597d4a9fa1`、B51代替P383 `31a8b7648df34a1554a57351163d338b6e58e193`、CORE P354 `ea26931fe39506a4ade9a69869496c585f7bf002` はそれぞれ実測先端の前段commit。B16に指示上P339として添えられたcbe6…はP338で、実測P339は41a…である。これら前段本文も履歴上取得し照合した。

## 返却本文の相互参照・状態

- HQ P328はP327に続くcutoff記録。P341やP383の後続参照を、P328自身の作成時点の検証と混同しない。
- B1 P341本文（`0167dfa6becbaa5fb3b08b3311fbc5597d4a9fa1` / parent P340 `45781b340496600328a5ad51c99c7e6e95bc1833` / blob `cd3cb655e8154058749b6ccec0b10dbee80e5328`）は、HQ P327でのP340完全tuple収載とBuild P320でのP340非収載を区別する。後続B1 P342はHQ P328およびBuild P321でP341完全tupleが記録されたと照合。これは公開文書上の参照であり、業務原票・owner/claim・受領・QAを証明しない。
- B16 P339はP338のcutoff参照をHQ P327/Build P320本文と照合し、P210・Clarify項目4等が未解決であることを継続記録。Build P321の収載・業務受領を確認したとは扱わない。
- B51代替P383本文（`31a8b7648df34a1554a57351163d338b6e58e193` / parent P382 `6078b106a81140d026ab7bd878d16de1d0a64a60` / blob `e1f90bf0a7f455bf178d7ade5dbaf8353a938e78`）とP384最小要旨を実読。P384はP383とHQ P328、Build P321の参照確認を記録する。一方、P381が報告したP380 SHA `30e1d2c7ddb9911e8e81b40b5d129b1ceb9fa9a` とP380実parent `1cb5dae5f430ab460d3bd1f97aa6e328cb31b22d` の不一致は訂正原典がなく未解消。B51通常レーンの独立ref・本文・業務証跡は未確認。
- 商業P335は、HQ P327とBuild P320に商業P333 `b905754f371ac96c66156c2c24b505e4941215a5` / parent P332 `1c4bbafe71ec472cd627e89bee505f4c165f6a59` と関連3文書のtupleがあると記録。tracker正規所在・custodian・公式照合日の一次原票は未取得。
- CORE P354本文（`ea26931fe39506a4ade9a69869496c585f7bf002` / parent P353 `b93022336c2c5a1aae7ff35491ac9adebf74b4bb` / blob `b666fd620f01a2708947e878182b989fe94355ca`）およびP355本文は、Windows原票11群とprivate manifest/receiptの実受領内訳が未確認、CMD1020証跡未取得・`BLOCKED`を記録。P355で新たな原票受領証跡は確認できない。
- 巡回321のBuild文書は今回の開始cutoffですでに先端。P321本文にB51代替P383・CORE P354・B1 P341・B16 P339・商業P335の後着cutoffが記録されていることを実読した。今回の開始時点でBuild P321は未着ではない。

このcutoffではP210表の不一致、Clarify項目4、P381/P380 SHA差の訂正原典を確認できなかった。いずれも未解決。owner/claim・業務原票・receipt/QA、Windows原票11群の受領manifest、CMD1020 issuer ACK/実行/receiver証跡、7 jobの履歴・receipt・設定監査・宛先側独立重複照合・7日安定記録、商業tracker正規情報は未取得または未確認。推測で補完しない。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。CMD1020 `BLOCKED` 維持。job、queue、runner、モデル、設定の変更なし。

**やりのこしたことは？（巡回322）** P210 cutoffと参照差（P381/P380等）の訂正原典・権威時点記録、Clarify項目4の訂正commit/private ref inventory、部門の現owner/claim・業務原票・receipt/QA、B51通常レーン、Windows原票11群とCMD1020の発行元/実行/受領証跡、7 jobの履歴・receipt・監査・独立重複照合・7日安定記録、商業trackerの正規所在・custodian・公式照合日が残る。

## 作業中の後着cutoff — HQ P329・B16 P340・商業P336

開始時のref実測後に再測定すると、HQ・事業16–50・商業がそれぞれ前進していた。3 refを新SHAからfetchし、commit、parent、更新path/blobと本文を別cutoffとして確認した。

| lane / 後着cutoff | commit / parent | 実読path — blob | 本文の確認 |
|---|---|---|---|
| HQ P329 | `8de838193e23e676d42808814d1986b2c67dd064` / P328 `b9017f05c979b40455a755b627ae9b39e46fee1d` | `codex/returns/hq.md` — `1171209a3be8016b55505f791aa96806e75ae101` | P329のcutoff表と本文を実読。HQ P328/Build P321と、各レーン本文に記された前後cutoffを混同しない。 |
| 事業16–50 P340 | `9735acbe0f753d08ae65cdad59ce3535e93b4d8d` / P339 `41a73832f57b3f98aa70ab57055325b0f471d501` | `codex/returns/businesses-16-50.md` — `8f71458a1cd1c6a826b6e1ed30e9dfe684d84645` | P340の本文・差分を実読。P339とHQ P329/Build P321のcutoff関係を後着文書として記録している。P339/P340の文書参照は業務原票・owner/claim・receipt/QAの独立証拠ではない。 |
| 商業P336 | `c5462215d6593f07394a8c024a1d79c025141bb1` / P335 `386a01fb0dbef2ea8c2353aad3c58bdda8be1704` | `codex/returns/commercial-execution.md` — `209a3303e3530b177990ba2b28999ea9f2649308`; `codex/returns/commercial-owner-handoff.md` — `22cf53b5eaf41293e3b69401aebfdee83d99463d`; `divisions/commercial-execution.md` — `ba062f649403535fee90f36a79fa5ba517fe000d` | 3文書のP336更新を実読。P335開始cutoffとHQ P329後着を別記し、tracker公式最新照合日の一次原票は未取得のまま。 |

この追測でB16 P340・商業P336・HQ P329以外は、再測定値で追加前進を確認していない。従って開始cutoffはそのまま維持し、後着3件だけを分離記録した。Build P321は開始時から既着であり、後着扱いではない。

## さらに作業中に到着したcutoff — B51代替P385・B1 P343・B16 P341・CORE P356

後続の `git ls-remote` で追加前進したrefをそれぞれfetchし、本文・parent・path/blobを確認した。いずれも開始cutoffおよび先行する作業中後着とは別に記録する。

| lane / 後着cutoff | commit / parent | 実読path — blob | 照合結果 |
|---|---|---|---|
| 事業51–100代替P385相当（通常ref上の代替文書更新） | `74732020925e11c70c1d2a3c2ca0e69f9834ea37` / P384 `46c8a06d691e244e91e82b4236ecc1b2a6872931` | 代替path `codex/returns/businesses-51-100-alt.md` — `1e66407bee80a9c1be41ce3a82be1a0485c49557`; 通常path `codex/returns/businesses-51-100.md` — `88e54edfef2845a68937cdfed037e07e70a2d5c9` | P385最小要旨を実読。P384親/blobとHQ P329・Build P321の参照確認を記録。commitはalt pathのみ更新し通常path blobは不変。通常レーンの新本文・証跡ではない。 |
| 事業1–15 P343相当 | `155fb039f25ff5ba6aed2d50d718ad45c8c0b483` / P342 `afe0f924c91f546a5f16d5a4636c48c3cf0df439` | `codex/returns/businesses-1-15.md` — `d20153bf25a30bbf0bdf230bd79116afab08d3bd` | P343本文を実読。HQ P329におけるP342の完全tuple収載とBuild P321でのP342未収載、Build P322未着を区別する記録。 |
| 事業16–50 P341相当 | `c921edccd06b8f693fb023cf0485109a1c7fd854` / P340 `9735acbe0f753d08ae65cdad59ce3535e93b4d8d` | `codex/returns/businesses-16-50.md` — `8249634caa17301db46458a4769e347f3712543f` | P341本文を実読。HQ P329、Build P321とB16 P340のcutoff差を記録し、Build P322未着を区別。 |
| CORE P356 | `5491b25685ad7362f164794a25250bdeb4334aa4` / P355 `92ca4da8f1c28ebb0cd0a4c19fbb261b2528b779` | `codex/returns/core.md` — `c5d886d84130a92c2da4910ecdbfec9f3f0c1329` | P356本文を実読。P210/Clarify #4未解決、Windows原票11群・CMD1020証跡の未取得とBLOCKED状態を継続。 |

P385は `codex/businesses-51-100-return` refの前進だが、commitの変更pathは代替文書のみで通常文書は不変。よって通常レーンの現行返却本文・owner/claim・業務原票の確認を完了したとは扱わない。B1 P343、B16 P341、CORE P356はいずれもBuild P321開始cutoffより後着であり、Build P321への収載を主張しない。Build P322はこれら文書の作成時点で未着との記載で、ここでもBuild P322の到着・完了を確認したとは扱わない。

### 最終ref再測定

commit前の最終 `git ls-remote` では、Build `46e7e49685eb3d7fc5a6b3cdbd3845bd4a1e1ade`、HQ `8de838193e23e676d42808814d1986b2c67dd064`、B1 `155fb039f25ff5ba6aed2d50d718ad45c8c0b483`、B16 `c921edccd06b8f693fb023cf0485109a1c7fd854`、B51代替ref `74732020925e11c70c1d2a3c2ca0e69f9834ea37`、商業 `c5462215d6593f07394a8c024a1d79c025141bb1`、CORE `5491b25685ad7362f164794a25250bdeb4334aa4`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` を確認した。

# 巡回604 — 651分6レーン返却集約

## 前回完了・開始時先端

巡回603の完了本文 `codex/returns/build-out/patrol-603.md` を実読した。報告SHA `c396e8736e3690505e3b95f18986470bee1398df` は開始時 `git ls-remote origin refs/heads/codex/build-out` 実測値と全40桁一致し、fetch後HEADも同じだった。作業identityは `LPアトリエハマ <lpatorieham@gmail.com>` に設定。

指定6レーンの開始時ls-remote SHAは本部実測・依頼値と全件一致した。6件の返却本文、parent、変更path/blobを照合し、commit raw objectと各本文blobを再hashした結果も全件一致。

| lane / 返却 | 開始時SHA | parent SHA | changed path | blob SHA = 内容再hash |
|---|---|---|---|---|
| HQ P610 | `3058388768cd945747eda41fd63fcbc9c5d0c4db` | `d751b3d44ac88089363b6ae2c4898afe7df3814d` | `codex/returns/hq.md` | `2f657544dfcedddff80e4a5e5fd902ad1fb7e1f8` |
| 事業1–15 P620 | `20343be0264f363419a77a9d4fe582741b996c71` | `3424c25c60e48dc0c738b4c97b3ee82eb42e7049` | `codex/returns/businesses-1-15.md` | `966aae916edb5e48b8f16e6a18d55bf7be2832bb` |
| 事業16–50 P621相当 | `b27f4005e09d70e88fd0aa4523618f18fba0045f` | `790ac0a776e5ac0340cfdd13486d2c72e4b7cad0` | `codex/returns/businesses-16-50.md` | `ddfef2b3b7aa32cb98eb6002039b47253111b247` |
| 事業51–100代替 P666相当 | `c4ae3ae4f47b824177a235f449e37c5528eba09b` | `20a7720d8b07206f1c6c8d5f8c0fcb6356da7369` | `codex/returns/businesses-51-100.md` | `90bf46a19be8a475b558c894ebad147cd32a3a1d` |
| 商業 P611 | `6aeb8fe23fdcb63fb035d61a617a78256a854ef5` | `822153e53dc45fd077c0d3f9b97d2742888db42b` | `codex/returns/commercial.md` | `a34159833223e8a42b9dbead4d36b61065acb3a1` |
| CORE P633 | `99bea2c2281bd58e4e22ad5198c06e987fa0a063` | `95181842fabc122415a4bc459d1c4461d0188787` | `codex/returns/core.md` | `96cb7f25aa1b5734762cf3b7b8be24381f3f4a74` |

> Hashes in the table identify the commit-tree blobs and the same bytes rehashed from each commit path. Each raw commit object rehashed to the table's commit SHA.

## 本文要点・未取得境界

- **HQ P610:** Build巡回602の独立commit/parent/body/path/blob確認。Git上の集約整合を記録したもので、業務成果や入金の独立証明ではない。
- **事業1–15 P620:** HQ master/CORE資料およびDrive/Gmailの確認を更新。B04価格決裁票・承認者・現任責任者・記事単位owner/claim・権限receipt・原票locator/取得経路はNot retrieved/UNKNOWN。価格決定・照会送信なし。
- **事業16–50 P621相当:** v42/v101等の非本番QAと実シート状態を区別。345–347行とE15/U15差、2065対1065行の参照範囲差は残り、本番式/値変更なし。owner/claim・配備権限・範囲合意、B20承認key/crosswalk、U1/U2原票/receipt、同一取引ID入金はNot retrieved/UNKNOWN。修正配備不可・未承認。独立P613原文なしで番号差は未解決。
- **事業51–100代替 P666相当:** `goal-reset/42`承認原文、14原票、6対象割当、現任者台帳はNot retrieved。宛先UNKNOWN・確定0/6。代替本文は通常B51の一次証拠ではなく、元タスクread logも未取得。
- **商業 P611:** P386承認済み対象一覧、対象別原票・locator、権限、公式照合event/日付、進行中件数と区分、同一取引IDによる受注から入金までの原票は未取得/UNKNOWN。P386未検証。
- **CORE P633:** goal-reset/34正式原典、custodian/current claim/正規locatorはNot retrieved/UNKNOWN。Windows原票30項目・11群は未取得、receipt 0、「取得済み2」「取得5群」の一次証拠なしで実取得UNKNOWN。CMD1020 BLOCKED。

## 代替SHAの差分検証

開始時 `ls-remote` の `codex/businesses-51-100-return` は完全SHA `c4ae3ae4f47b824177a235f449e37c5528eba09b`。このrefのcommit object raw bytesを `git hash-object -t commit --stdin` で再hashすると同じ完全SHAとなる。refのparentは `20a7720d8b07206f1c6c8d5f8c0fcb6356da7369`、変更pathは `codex/returns/businesses-51-100.md`、本文blob再hashもtree blobと一致した。よって**開始時にGit refが指していた正規commit SHAは `c4ae3ae4f47b824177a235f449e37c5528eba09b`** と確定する。

本指示の差異報告に従えば、画面で報告された値はls-remote/ref実体と一文字異なり、11文字目d/bの差とされている。したがって正しいref SHAはGit側でcommit objectまで再hash一致した `c4ae3ae4f47b824177a235f449e37c5528eba09b` であり、異なる画面報告値の方が転記不一致側と判定する。ただし画面側の完全SHA文字列・captureが作業材料にないため、その文字列を独立再hashしたり、誤記が生じた具体的な画面欄/転記段階まで特定したとは扱わない。

## 読了後の先端・未解決事項

読了後再測定（`git ls-remote`）ではBuild先端は変わらず、以下6レーンが前進した。いずれもSHAのみ・本文未読・未検証として次巡回へ分離する。

| lane | 読了後SHA | 状態 |
|---|---|---|
| HQ | `2e0459f53381e521f678a2f20e2ac42fb1afa57e` | SHAのみ・本文未読・未検証 |
| 事業1–15 | `57823a621fafb5f6faa8435fdecd3b50d72473c1` | SHAのみ・本文未読・未検証 |
| 事業16–50 | `ee8ad831c2fbf3a56cf22048de1f7df58d920d6f` | SHAのみ・本文未読・未検証 |
| 事業51–100代替 | `c9cdce04347dfc7fc6bbc1b0e1dcf36873bc80d6` | SHAのみ・本文未読・未検証 |
| 商業 | `e0921257bb6ddf15e7ffa2079b2fc1f03535bca1` | SHAのみ・本文未読・未検証 |
| CORE | `c12afd2e6f1c2c9f331a6cb07ee8b0bfcf662b84` | SHAのみ・本文未読・未検証 |

P210 cutoff表不一致とClarify項目4は未解決のまま維持。商業P386、事業16–50 P613番号差、B51元タスク独立read log、各レーンの業務原票・権限・receipt/QA・同一取引ID入金・本人労力証跡も未解決/Not retrieved。STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。

**やりのこしたことは？（巡回604）** 読了後の6レーン新SHAはいずれも本文未読・未検証。P210とClarify項目4の訂正原典、P386承認一覧・原票・権限・公式event、事業16–50の独立P613原文、B51元タスクread log、各レーンの業務原票・receipt/QA・同一取引ID入金・本人労力証跡は未取得。代替画面の完全SHAとcaptureも未取得のため、画面値自体の出所と一文字差の転記箇所は独立に確認できていない。推測で補わない。
P210とClarify項目4の訂正原典、P386承認一覧・原票・権限・公式event、事業16–50の独立P613原文、B51元タスクread log、各レーンの業務原票・receipt/QA・同一取引ID入金・本人労力証跡は未取得。代替画面の完全SHAとcaptureも未取得のため、画面値自体の出所と一文字差の転記箇所は独立に確認できていない。推測で補わない。

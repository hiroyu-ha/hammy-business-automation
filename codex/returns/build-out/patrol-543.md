# 巡回543 — 6レーン返却の照合

## 前回完了本文・開始時Build先端

巡回542完了本文 `codex/returns/build-out/patrol-542.md` を実読した。報告されたpush後SHA `124f76c9fffbb86088badbd0d1b5537f1d36df01` は、作業開始時の `git ls-remote` による `codex/build-out` 先端と一致した。Git実体はcommit `124f76c9fffbb86088badbd0d1b5537f1d36df01`、parent `826667a9e073ce4fc431dc3dae2623f75996c9f4`、subject `Aggregate patrol 542 lane returns`、path `codex/returns/build-out/patrol-542.md`、blob `b2a28d8adb4118677bea2e7ff21f9372e5e490bc`（内容再hash一致）だった。P542本文では前回指定6レーンの本文・parent・path/blob・再hashが一致し、読了後進行なしと報告されている。

開始時 `git ls-remote` の6 lane実測値は依頼文の締切と一致した：HQ `8711806aadf0785980e9bc440a557df5c32c099c`、1–15 `612da5f6a8176d9376616b50ec5660b05e821ff0`、16–50 `8dbd547123c3f22bd5620de987c2af814dc4b64d`、51–100代替 `5d3871a5eec9791fb871653f357be57ea6b6e3bf`、商業 `301ca4cca27b3555eb6335fec6107fd02cb5e119`、CORE `f04c3f201147d5207a523e5a97b9f29d9496b624`。fetch後、それぞれを締切としてcommit本文、parent、author、変更path、同commit時点のtree blobとblob内容の再hashを確認した。今回の6件はいずれも単一の返却ファイルを変更し、blob IDと `git hash-object` 再計算値が一致した。

## 締切6件の照合結果

| レーン・返却 | commit / parent / subject | 変更path / blob（再hash一致） |
|---|---|---|
| 経営HQ P549 | `8711806aadf0785980e9bc440a557df5c32c099c` / `3972d828058eb23fb2c52b33af97d4656dcb9ea9` / `Record HQ patrol 549 verification` | `codex/returns/hq.md` / `2fdbdce9b1fc8030856a2b04584def5654b0b22c` |
| 事業1–15 P559 | `612da5f6a8176d9376616b50ec5660b05e821ff0` / `75d333941d9ebe39404f529dca8a2ccada329593` / `Record patrol 559 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` / `ea9b01d1328eac8bddfeb8eb7d2d9613278f62fc` |
| 事業16–50 P560相当 | `8dbd547123c3f22bd5620de987c2af814dc4b64d` / `4e5968e42eb13f70c94fb0de147eb7a20fda39d4` / `Record patrol 560 reconciliation` | `codex/returns/businesses-16-50.md` / `f8e9329f81b5507bd6def0c08e7483568d84c049` |
| 事業51–100代替 P605相当 | `5d3871a5eec9791fb871653f357be57ea6b6e3bf` / `4ae3383f083b436c24957418dda017445c0c0337` / `Record businesses 51–100 patrol 605 verification` | `codex/returns/businesses-51-100.md` / `fdfc865edad913db85c8a08b2e9875d4d781ae4f` |
| 商業 P550 | `301ca4cca27b3555eb6335fec6107fd02cb5e119` / `d90cc42808e86ec58d8ab993c08ab1b2aa5d70ee` / `Record patrol 550 reconciliation` | `codex/returns/commercial.md` / `c9b04e36e1c11b7002334d2341f2aa6959de9a3f` |
| CORE P572 | `f04c3f201147d5207a523e5a97b9f29d9496b624` / `d17be2293772b3564449c75ed71493216d6f835e` / `Record patrol 572 evidence reconciliation` | `codex/returns/core.md` / `ceaed0ca44b078832a80b592b7ad4e69e7895bd3` |

各返却ファイルの該当完了記録を読み、照合範囲と残件を転記した。HQ P549はHQ/Build cutoff記載差を未解決として維持。事業1–15 P559はP466のHQ直接確認・説明原典・独立業務証跡を未取得として維持。事業16–50 P560はP210・Clarify項目4の訂正原典、独立業務原票等を未確認として維持。B51は代替laneであり、元タスク本文は未取得・未確認、通常laneの根拠とは扱わない。商業P550は公式照合日・tracker等が未取得、P386未検証。CORE P572はWindows原票群1–11すべて `not retrieved`、CMD1020は `BLOCKED`、「取得5群」を裏付ける原票なしとして未解決。

## 読了後のref進行

再測定時には、締切commitの後に進んだ先端を確認した。これらは締切6件と混ぜず、SHAのみ・本文未読・未検証として分離する（この記録では後着本文の検証結果として扱わない）：HQ `d8389b41a6a5137c6675c0f949aee66737c4007b`、事業1–15 `509c26313606878bde9632a9d9fa16c89f87c046`、事業16–50 `f0f8e551c0d8f88fd5d4bbab6bedb0ef1f6b93e8`、代替 `7ff6f5edf9899c4cf44c902d3ca96851ddf50a63`、商業 `e0dbf0aa521f74585404e26984af53afa599c9be`、CORE `11515c7815cb4e1305f459f202e38f6657c14a1d`。先端はそれぞれ上記締切commitをparentとしていた。これは後着refの存在・SHAを記録するもので、各後着本文の内容を認証するものではない。

## 維持事項・未完了

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典なしで未解決。未取得は推測で補っていない。P542で報告された「読了後進行なし」はP542の範囲として保持し、今回再測定で判明した後着refは別途上記のとおり分離した。

**やりのこしたことは？（巡回543）** P210 cutoff表不一致・Clarify項目4の訂正原典、元タスク402本文、P466/HQ独立証跡と記載差の権威根拠、各レーンの独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・正規tracker/custodian・公式照合日の証跡、Windows原票群1–11/CMD1020および「取得5群」の一次根拠、既存7 jobの履歴・receipt・監査・宛先側独立照合・7日安定記録が残る。

# 巡回509 — 6レーン照合と後着refの区分

## 前回完了本文・開始時先端

巡回508完了本文を実読し、Build commit `635828b4020836897f54352cb41a55dab9ffb91f`、parent `8e6c3cac9da17b53de48918f5d0188b5da72bd89`、subject `Aggregate patrol 508 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`、本文path `codex/returns/build-out/patrol-508.md`、本文blob `72ecb7b637b4f5d27545c350679d1b210b04e8c4` をGit実体と照合した。treeのblob値と本文再hashは一致。

開始時 `git ls-remote` で実測したBuild先端 `635828b4020836897f54352cb41a55dab9ffb91f` は巡回508完了SHAと一致した。指定6レーンの開始cutoff SHAも、依頼記載の値と全件一致。実測後にfetchした。作業開始時にGit identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、コミット前に直近git logのauthor/committerを確認した。

## 締切6件 — 本文・parent・path/blob

各返却本文の該当差分を実読し、commit、parent、author/committer、subject、変更path、tree blobと本文再hashを照合した。下記blobはtree値と`git hash-object`の再hashが一致した。

| レーン | commit | parent | subject | path | blob |
|---|---|---|---|---|---|
| HQ | `20b07ee28ded7a73d358da588f9d6d1e24c96e08` | `e0f7d4b6a4b3f93a31e8c0ee168697ed5b80756c` | `Record HQ patrol 515 verification` | `codex/returns/hq.md` | `f0a29ef647b14edf8537a91a430ea2ec2efb0609` |
| 事業1–15 | `34767ef0c7d2a2467165754c21dc4a4b430e2627` | `69ddc7c0fa95fe8c727ff91922f1201fe4533c88` | `Record patrol 525 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `6b9ef3f17272cffd85236da5f34a6ef3b9d2f8f2` |
| 事業16–50 | `fd711893b90f2d31a361cc772ab75b74a1ac59fb` | `ed002d9b52f351450649a29d1abd36d057674b56` | `Record patrol 526 reconciliation` | `codex/returns/businesses-16-50.md` | `9761d2153165cb017e2a67cb1607180a358f36c8` |
| 事業51–100（代替） | `4ed1181b25e53c6fbaed603016ee8a9766c284ff` | `70d98ebbec9444532bc0ff1f99bef3cb6b4738e5` | `Record businesses 51–100 patrol 571 verification` | `codex/returns/businesses-51-100.md` | `95ba00c436e89c3fbf347c6bac29a7d3389668a8` |
| 商業 | `ae1e420b44e4e1bb93976bcaf1f22d4154cb693e` | `3c83630058c9c450273d24cf716d71f12ae426f6` | `Record patrol 516 reconciliation` | `codex/returns/commercial.md` | `1ddb28be6562b9eb515c0513b217b11a1901878d` |
| CORE | `90f1bfdc0b5ed2493b4627deab77502dbf2ae4f4` | `fd793d6462782a6c7344423d1374a2fc3e2bb1b4` | `Record patrol 538 evidence reconciliation` | `codex/returns/core.md` | `4817e3d0937f3c9db48c8a1ab1fce4515dd5efe5` |

各laneの本文は既存の未解決事項を維持していた。HQ P515はP466/HQの直接確認・独立業務証跡を確認できていない。事業1–15 P525もP466のHQ直接確認を未確認とし、別laneの参照をHQ証拠と扱わない。事業16–50 P526はP427/P454/P466関連の独立根拠やSHA記載差を未解決としている。事業51–100 P571は代替laneの記録であり通常B51の証拠ではない。商業P516はP386・正規tracker・custodian・公式照合日・業務原票が未取得または未確認。CORE P538はWindows原票群1–11を`Not retrieved`、CMD1020を`BLOCKED`とし、「取得5群／未取得6群」の根拠も未取得としている。

## 巡回508で分離された後着3 ref

巡回508の読了後観測でSHAのみ・本文未読・未検証と分離されていたHQ `20b07ee28ded7a73d358da588f9d6d1e24c96e08`、B51代替 `4ed1181b25e53c6fbaed603016ee8a9766c284ff`、商業 `ae1e420b44e4e1bb93976bcaf1f22d4154cb693e` は、今回の開始時締切3件と同一。上表の本文・parent・path/blob照合を行い、未検証状態を解消した。

## 読了後の先端再測定

読了後に`git ls-remote`を再実測した。Build `635828b4020836897f54352cb41a55dab9ffb91f`、HQ `20b07ee28ded7a73d358da588f9d6d1e24c96e08`、B16 `fd711893b90f2d31a361cc772ab75b74a1ac59fb`は開始cutoffのまま。事業1–15 `b6131ba0edc730e8b5f3d70efcf618882ba03301`、B51代替 `d3150fe3a8683cb7ea49f9c98306a347651660c4`、商業 `f0bb0feffbc748be08da2a755e7e144188c03802`、CORE `a551a29dfc3039c3c9ada8f4d8f2b01e4df83cf2` は開始cutoff後に進んでいた。これら4件はSHAのみ・本文未読・未検証として分離し、今回の照合結果に含めない。

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま扱う。未取得を推測で補っていない。

**やりのこしたことは？（巡回509）** P210 cutoff表不一致・Clarify項目4の訂正原典、P391/P390等の番号差・過去SHA出所差・P466/HQ記載差の権威根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386とtracker証跡、Windows原票群1–11・CMD1020および「取得5群／未取得6群」の根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録、読了後に進んだ事業1–15・B51代替・商業・CORE 4 refの本文照合。

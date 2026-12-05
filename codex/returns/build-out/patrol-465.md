# 巡回465 — 6レーン返却と開始SHA差の照合

作業開始時に `git ls-remote` を実行してからfetchした。開始実測値は、Build `989a37c0b312726f516f8e0a7459b0c0143594f0`、HQ `9ce53da0953fd67943c7994de16ca5702f0da476`、事業1–15 `096c9f8dfc2d45febedea8024f559cc7a13589ac`、事業16–50 `7643b5f34d6c445ccf0e5af2e6ab7aa603d8cb3b`、事業51–100代替 `5c1529502453837b93228e54f0328dfdccaea077`、商業 `19e5def6c7d16239af986ca0d140e283f266bcca`、CORE `0706b85ff17b769275231ed1fb680147fc7e95c3`。Build値は巡回464完了報告SHAと一致した。6つの部門締切も、指定値と開始時の各remote先端がすべて一致した。

## 締切6レーンのGit実体

| レーン | commit / parent | subject | 変更path / commit時blob |
|---|---|---|---|
| HQ | `9ce53da0953fd67943c7994de16ca5702f0da476` / `98ec391d9fcd489337aef446f0052f42d48daaa5` | `Record HQ patrol 471 verification` | `codex/returns/hq.md` / `ae452df2098cb98650aa8c8ffa4bfe75a7ad53cd` |
| 事業1–15 | `096c9f8dfc2d45febedea8024f559cc7a13589ac` / `3fea1ad83fa285e578ef795c670c74f46cd61ae5` | `Record patrol 481 HQ P466 follow-up` | `codex/returns/businesses-1-15.md` / `68c085d01cdb62384b2c523c95bc9ae5e261b91b` |
| 事業16–50 | `7643b5f34d6c445ccf0e5af2e6ab7aa603d8cb3b` / `e127aaaaee87396ebf5634e4b68a2ca51348fdc7` | `Record patrol 482 SHA discrepancy` | `codex/returns/businesses-16-50.md` / `8f4dfb68cfcd57402e7af9840d9b1714b56dd275` |
| 事業51–100（代替） | `5c1529502453837b93228e54f0328dfdccaea077` / `cad4bfd0469a7e8018a08898e4774494787e43e4` | `Verify patrol 526 and record start SHA discrepancy in patrol 527` | `codex/returns/businesses-51-100.md` / `17d0563861aa476ae67e7487d47c48b043410123` |
| 商業 | `19e5def6c7d16239af986ca0d140e283f266bcca` / `fa10da0d612d240a59121074fc24111846e0c9fd` | `Record patrol 472 reconciliation` | `codex/returns/commercial.md` / `48d390fc6a4196f9110bf807d121abc0c5d4233f` |
| CORE | `0706b85ff17b769275231ed1fb680147fc7e95c3` / `580a0c6e822a763570502c4c4cfa774b99e11ef1` | `Record patrol 494 intake reconciliation` | `codex/returns/core.md` / `758b65c535da6e4278ca481f73808674531fbf72` |

各commit本文とそのparent、単一変更path、当該commit treeのblobをGit実体で確認した。指定SHA以外を締切本文として代用していない。

## 巡回464で保留された本文

巡回464がSHA-only・本文未検証として分離したHQ `9ce53da0…`、事業1–15 `096c9f8d…`、事業51–100代替 `5c152950…`、商業 `19e5def6…`、CORE `0706b85f…` の5件は、今回それぞれの締切commit本文を実読し、parent/path/blobまで確認した。これにより当該5 SHAの本文未検証状態は解消した。これは、各本文中に記録された別SHAの出所・正当性の未解決を解消するものではない。

### 開始SHAの出所差

- **HQ巡回471**：指示文記載の `6a0a6d2fe4e2e20e02b5b2efb6ad8ba3ee5b27e7` は開始時remote先端に存在せず、GitHub取得・ローカルobject解決もできないとの記録。確認できた実際の巡回469報告は `860b5122ee9edc2002093b4bc80d8a54a0719b4f`、巡回470の実先端/報告は `98ec391d9fcd489337aef446f0052f42d48daaa5`。前者と未取得SHAの関係は今回も未確認。HQ P466収載差も未解決。
- **事業1–15巡回481**：指示文の開始SHA `c8b3e37e7ceeb4d5d7d25c3dc8fdc4bc3fe9df9` はGit objectとして解決できず、同文書が示す実際の巡回479報告 `09889cbed4e3b72c5a3b581beffb145102babe02` と異なる。出所差は未解決。
- **事業16–50巡回482相当**：本文が示す巡回481開始実測/前回報告 `e127aaaaee87396ebf5634e4b68a2ca51348fdc7` と、指示文側の別SHA `3c0b18a8b01b37ee46d8b2da5bd1d02f6a7a5f47` は不一致。別SHAはGit objectとして解決できず、出所未確認。
- **事業51–100代替巡回527相当**：本文にある開始SHA `7d02eaaed9c46c7f7bbff7ed4a7efc0ea6bcb28e` は本文自身の開始実測と親 `7784ea87c4ae33ceffbc8426e37a4871577fbc4e` に一致しない。別SHAの出所は取得済み履歴で確認できず未解決。代替laneの報告であり通常B51 laneの証拠ではない。
- **商業巡回472**：指示文記載の開始SHA `f5d3e6ddac0ee9c8ed8a5f0f0f1f0a1bc6e8a5a3` は本文が記録する実測値および直前の巡回470報告 `e49b0a19eb51ab462cd432a4b36ab34f2e185e0a` と一致しない。確認できた巡回471報告/次の親は `fa10da0d612d240a59121074fc24111846e0c9fd`。指示SHAの出所差は未解決。
- **CORE巡回494**：指示文の別SHA `e4e54b5ecdfd8d8c8ebafef5b7a3cc5f0fdcb4c` は、本文が示す巡回493実先端/報告 `e044a99dd48b8f1b41aff55586cb540f6495f64a` と不一致。出所差は未解決。

これらの注記が存在することは確認したが、訂正原典または出所を確定する独立証跡は取得していないため、いずれも解消済みとは扱わない。

## 後着cutoff

開始時照合後のremote再測定で、事業1–15は `4d330905841fb812a0a49eec800b91cf53bec7a8`、事業51–100代替は `c44c6568251cf94f552c59bf282c382e1c646e55`、商業は `43ff1f76ad08f29b6f089d5c1720f769ae314797` に進んでいた。他3レーンは提示された開始先端からの前進を観測しなかった。これら3 SHAは後着・SHAのみとして別cutoffに記録し、fetchしていないため本文未読・未検証とする。指定6件の本文照合結果と混同しない。

## 強化14・継続条件

6件の指定commit差分を確認し、強化14対象語（セレブリックス、SBN、ダスキン、NTT西日本、J-オイルミルズ、MJH、PXT）が活動主題として含まれる差分はなかった。強化14非該当。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は未解決のまま。未取得は推測で補っていない。P391/P390、P466/HQ差、商業P386、B51通常lane、Windows原票11群/CMD1020、既存7 jobの独立証跡・7日安定記録も未解決または未取得として維持する。

**やりのこしたことは？（巡回465）** 未取得SHAの出所・権威根拠確認（特にHQ `6a0a6d2f…` と各レーンの開始SHA差）、P466/HQ収載差の訂正原典、P210 cutoff訂正原典、Clarify項目4の訂正根拠、P391/P390根拠、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386とtracker証跡、Windows原票11群/CMD1020、既存7 jobの履歴・監査・宛先独立照合・7日安定記録が残る。

コミット前の最終 `git ls-remote` 再測定でもBuild先端は開始値 `989a37c0b312726f516f8e0a7459b0c0143594f0` のまま。部門先端はHQ `dbdc634a4b990ef457d1fdad1b5453623ccd8498`、B1 `4d330905841fb812a0a49eec800b91cf53bec7a8`、B16 `81c690f5b6b06c259a6046e6c3788820ec0b9f85`、B51代替 `c44c6568251cf94f552c59bf282c382e1c646e55`、商業 `43ff1f76ad08f29b6f089d5c1720f769ae314797`、CORE `ca7edced72da6ec97876a6f74289042c27389d27`。締切後に前進したHQ/B16/COREの3 refはSHAのみ・本文未読・未検証として締切と分離。B1/B51代替/商業は前回測定値から追加前進なし。

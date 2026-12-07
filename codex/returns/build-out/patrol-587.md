# 巡回587 — 634分の6レーン本文・Git照合

## 前回完了本文と開始時先端

巡回586完了記録 `codex/returns/build-out/patrol-586.md` を実読した。報告SHA `a0d36c1be49e75bd293f60e7406ec23630b42fe8` は開始時 `git ls-remote` の `codex/build-out` 先端と一致した。指定された6返却先端も全て本部提示値と40桁一致し、`main` は `a1644a1d8de6782ea75cea07f8a26602598bc80d`、`feat/initial-handover-index` は `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` だった。各refを測定してからfetchした。作業開始時Git identityは `LPアトリエハマ <lpatorieham@gmail.com>`。直前commitの署名確認は `%G? N`（署名なし）だった。

## 6レーンのcommit・parent・path/blob照合

各commit本文、parent、変更pathを確認し、raw commit objectを `git hash-object -t commit --stdin` で再hashした。記載の返却blobもtree entryとblob内容の再hashを照合した。commit IDとblob IDは全件一致した。

| lane / 本文上の巡回 | commit | parent | 変更path | blob = 内容再hash |
|---|---|---|---|---|
| HQ P593 | `247fbe042dc9d76354644d03816d6b1d8048c2ba` | `e570dd558f14722403a6a651479237d6305c69d7` | `codex/returns/hq.md` | `11a3d0a9d102a5b421b6b96e949cdbaf6bdfe614` |
| 事業1–15 P603 | `7c97ba75abd3dbfedb1ddfa3b261ca1c227e79ed` | `2ebb61cf986e5dbd359cfacbdf183e3116bab1e7` | `codex/returns/businesses-1-15.md` | `fbb9f91b7a29e5760c4049c84e3e1f92683c2513` |
| 事業16–50 P604相当 | `88120b2eccb79ec1a505891805aabda88a0d9e12` | `d1ea27c2b5a3d35b2b60a2a31744d5c8c1ca5e0f` | `codex/returns/businesses-16-50.md` | `5f47939dd7d915201b803b0719c4ece08d938e5e` |
| 事業51–100代替 P649相当 | `d59a618c34f388cd5fb02cc7a3e56cbacb70cff0` | `72000f20ce875cd21d942a33d405783df5f2b918` | `codex/returns/businesses-51-100.md` | `38133a6e36d1b67137e147bb0ac6d82f08f09fd6` |
| 商業 P594 | `92c5129c0f5c09e89d47d8edc472e2d2fa6b7072` | `eda042f3f1c1fb9d594bab0488fd0b7c22daced5` | `codex/returns/commercial.md` | `695d32c1c36aec63a2caba0489f6784b98042d30` |
| CORE P616 | `62dc326761c096822798f6171aa39c4ecab24131` | `3a67fa9746c46364fc360867ca0f310d0a6a5b07` | `codex/returns/core.md` | `fd36950cb4618777b813690cd820dfbd54c2e2c8` |

The commercial P594 commit changes `codex/returns/commercial.md`; `commercial-execution.md` and `commercial-owner-handoff.md` are present in that commit's tree but are unchanged by this commit. This path distinction is recorded explicitly.

## 本文内容と証拠の範囲

- **HQ P593:** Build P585の独立照合を記録。これはGit上の集約記録の照合であり、業務原票・売上の独立確認ではない。
- **事業1–15 P603:** 接続資料上、B04固有の決裁票、価格権限、現任責任者、owner/claim・編集権限receipt、提示担当者を確認できなかったと記録。原票不存在とは断定せず、未取得/UNKNOWNを維持。
- **事業16–50 P604相当:** B20のcustodian、canonical locator/key、U1/U2原典・権限・receiptおよび入金証跡は未取得/UNKNOWN。特定の入力タブ範囲で一致がなかったことを、別台帳にも存在しないという結論へ広げていない。
- **事業51–100代替 P649相当:** `goal-reset/42` 承認済み本文、原票14件・6本への割当、現任者台帳は未取得。実宛先0/6はUNKNOWNとして維持。
- **商業 P594:** P386承認対象一覧、対象別原票・正規locator、権限、公式照合event・最新照合日、取引内訳と同一IDの入金証跡は未取得/UNKNOWN。0件とは判断していない。
- **CORE P616:** P612本文の記録はWindows原票30/30行Not retrieved、群1–11全て未取得、記入済みreceipt 0件。「取得済み2」の主張元・対象群と「取得5群」の一次manifestは特定できず未解決。CMD1020はBLOCKEDのまま。

## 代替SHA表記差

P586で確認した `a8c90cc098df365976241c28393bbce4bda260fb` はP647相当parent、完全SHA `72000f20ce875cd21d942a33d405783df5f2b918` はP648相当commitであり、別々の連続commitとして整合した。今回読んだP649相当の追記はさらに、過去の転記で末尾 `…405783d5f2b918` とされた表記は正しい末尾 `…405783df5f2b918` から `f` が欠けていると記録する。したがって差は、(1) P647 parentとP648 commitの区別、(2) 過去のSHA転記で一文字欠落、の2点。誤記された完全40桁値は本文に提示されていないため復元していない。実測・Git object・本文のP648完全SHAは一致し、実体不一致は確認されなかった。

## 事業16–50 P603相当の完了時刻：独立記録の確認

P604相当本文には、本部提示の画面表示として `2026-12-07 12:00:08 JST`、Worked `5m 12s` とあり、P603本文の `11:40 JST頃`・Worked未計測と食い違うと記載されている。P603 commitのGit committer日時は `11:59:50 JST` だが、commit作成日時は作業完了時刻やWorkedの独立証明ではない。リポジトリ内で該当時刻・SHAを検索した範囲では、P604が伝える画面表示以外の実行ログ/独立完了記録を得ていない。画面表示は本部から提示された報告値としてのみ扱い、独立原記録とはみなさない。よって表記差を記録へ反映できるが、正確な完了時刻・Workedの独立確認は未解決、未取得のまま。

## 本文照合後のref測定

最終 `git ls-remote` では開始時の6 lane tipからHQ、事業1–15、事業16–50、B51代替、商業が前進していた。後続commitはfetch・本文閲覧していないため、SHAのみ・本文未読・未検証として分離する。COREは開始値から不変。`codex/build-out` は前回586の先端を維持し、本commit前に再確認する。

| lane | 照合後の実測SHA | 状態 |
|---|---|---|
| HQ | `0ae039344a0ccc79e6135f19079c2955262424c5` | SHAのみ・本文未読・未検証 |
| 事業1–15 | `3b3a354e76e6f641b78afab66a6f7614be664917` | SHAのみ・本文未読・未検証 |
| 事業16–50 | `94e6874cdfe96a67714f9803b623b3d7319e6a99` | SHAのみ・本文未読・未検証 |
| 事業51–100代替 | `6bd0d49c9a3dd21e814458f73b24dc11163e4220` | SHAのみ・本文未読・未検証 |
| 商業 | `cdf0a294512292a8e5c3734eb32f65f68fa15c0b` | SHAのみ・本文未読・未検証 |
| CORE | `62dc326761c096822798f6171aa39c4ecab24131` | 開始値から不変 |

## 維持事項・未解決

P210 cutoff不一致、Clarify項目4、B51元タスク画面（2026-12-05 23:37/P504までとの申告とDomain forbidden観測）の差は未解決。各部門の原票・権限・receipt/QA、取引入金および本人労力10–15%の証跡は未取得/UNKNOWN。STOP・HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。強化14は非該当（巡回586本文の主題は集約確認と未解決事項で、セレブリックス関連活動を主題としていない）。

**やりのこしたことは？（巡回587）**

- P603相当の完了時刻・Workedを裏づける独立実行記録を取得する。
- P210の訂正原典、Clarify項目4の訂正回答を確認する。
- B51元タスクの再現可能な画面/read logを取得して観測差を解消する。
- B04/B20/B51通常・代替、商業P386、COREの原票・権限・receipt/QA、同一取引IDの入金証跡、本人労力ログを取得する。
- 読了後にrefが進んだ場合は次巡回で本文・parent・path/blobを照合する。

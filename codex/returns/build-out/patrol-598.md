# 巡回598 — 645分の6レーン返却照合

## 前回完了と開始時先端

巡回597本文 `codex/returns/build-out/patrol-597.md` を実読した。巡回597の報告Build SHA `1f629c1eb93b16524108cf97bc9ed2111e89938f` は、開始時の `git ls-remote origin refs/heads/codex/build-out` 実測値と一致し、fetch後のHEADも同一だった。

開始時の6レーン先端（全て40桁）はHQ `1ab1f9acda124995c5a1485f2ba4d594fb8498cc`、事業1–15 `609ff3eaeb39ba6ace72606ec09b3536aff4f5e6`、事業16–50 `2ae34456480ead74ae5f380a80f3f0ec7d2a95dc`、事業51–100代替 `b55144ce9e38f35d3f041764b051f56960c5df49`、商業 `3b95b0ffcdad32f1ffab25105181737215cc4419`、CORE `5b0ea66026ecc5e49c993da4bf48f890fb22ce97`。依頼記載値とすべて一致した。Git identityは `LPアトリエハマ <lpatorieham@gmail.com>`。最初のコミット前に `git log --show-signature` でauthor/committerを確認し、署名表示は `N`（暗号学的署名なし）だった。

## 本文・parent・変更path/blob・再hash

6件の返却本文を実読し、parent、変更path、blobを確認した。commit objectとblobの再hashはいずれも対象SHAと一致した。

| レーン / 返却 | commit SHA | parent SHA | 変更path | blob SHA |
|---|---|---|---|---|
| HQ P604 | `1ab1f9acda124995c5a1485f2ba4d594fb8498cc` | `56c78d3a839c963fd17f6ee059f202752b6fdc12` | `codex/returns/hq.md` | `127827417eae23ef57f1473d78afc42d28079aca` |
| 事業1–15 P614 | `609ff3eaeb39ba6ace72606ec09b3536aff4f5e6` | `0de074f524dc66b1ef3ebb40793696c28ef7d479` | `codex/returns/businesses-1-15.md` | `43ef115b069edf44156535abcbaa7c8b2a3bd8a8` |
| 事業16–50 P615相当 | `2ae34456480ead74ae5f380a80f3f0ec7d2a95dc` | `a522b2d473408600578654c4e722b530af6fe92a` | `codex/returns/businesses-16-50.md` | `02e50082618cf2c27052c403faf2fa84b153e021` |
| 事業51–100代替 P660相当 | `b55144ce9e38f35d3f041764b051f56960c5df49` | `a603076b0f39d1376a4724dceb56a411cff0845e` | `codex/returns/businesses-51-100.md` | `2b0410892c5e854a032e1f2926f18cf4ea8423b8` |
| 商業 P605 | `3b95b0ffcdad32f1ffab25105181737215cc4419` | `459d577aa86425e38f9ee6f891ad465019f6555e` | `codex/returns/commercial.md` | `2987836c45a8f90e8d9cee2485a994cb7f7f866e` |
| CORE P627 | `5b0ea66026ecc5e49c993da4bf48f890fb22ce97` | `7adf4043d869dbfcf62e5f7bd1cd1f5184198653` | `codex/returns/core.md` | `30de7801aa5cd34bab44106d9af53e475032a5d5` |

### 本文で確認した範囲

- **HQ:** P596の4 pathに対する独立検証とhash照合を記録。Git記録の整合性確認であり、事業成果の独立証明ではない。
- **事業1–15:** B04の5原票、記事別receipt、担当者・正規取得経路はNot retrieved/UNKNOWN。対外送信なし。
- **事業16–50:** B20関連の原票、custodian、canonical locator/cutoff、承認key、U1/U2・receipt・入金証跡はNot retrieved/UNKNOWN。巡回番号と本文内番号の差は原典がないため推測で補正しない。
- **事業51–100代替:** 14原票、割当、custodianはNot retrieved/UNKNOWN、記録上0/6 destinations。代替返却を通常B51の一次証拠とは扱わない。
- **商業:** P386承認対象一覧、source mapping、権限、audit event/date、同一取引IDの受注から実入金までの証拠はNot retrieved/UNKNOWN。
- **CORE:** Windows原票30/30と11群はNot retrieved、receipt記入0。記録上の「2 obtained / 5 groups」の出典は未取得、CMD1020はBLOCKED。

これらは返却文書の内容とGit上の由来を確認した結果であり、売上、入金、権限、独立QA、本人労力の証跡を追加するものではない。

## 未解決事項・読了後のref

P210 cutoff表不一致、Clarify項目4、B51元タスク独立read log未取得による観測差は未解決のまま維持する。原票・receipt・権限・同一取引ID入金・本人労力証跡もNot retrieved/UNKNOWN。判定変更・PASS格上げなし。

読了後の `git ls-remote` 再測定で6レーン先端の移動はなく、新しいSHA-only refは確認しなかった。

STOP/HOLD50を維持。対外送信・応募・投稿・納品なし。ChatGPT定期jobの変更・新規作成・再有効化なし。

**やりのこしたことは？（巡回598）** P210 cutoff表不一致とClarify項目4の訂正原典を取得すること。B51元タスクの独立read logを取得して観測差を解消すること。B04/B20/P386/CORE等の一次原票、権限、receipt/QA、同一取引IDの入金証跡、本人労力ログを取得すること。

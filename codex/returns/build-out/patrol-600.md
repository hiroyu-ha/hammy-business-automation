# 巡回600 — 647分レーン返却の集約

## 前回完了と開始時実測

巡回599完了本文 `codex/returns/build-out/patrol-599.md` を実読した。報告Build SHA `53f3a681177935e6d26c4897f90cdd13f0ae7350` は開始時 `git ls-remote origin refs/heads/codex/build-out` 実測値と一致し、fetch後HEADも一致した。Git identityは作業開始時に `LPアトリエハマ <lpatorieham@gmail.com>` に設定した。

6レーンの開始時 `git ls-remote` 値は依頼記載の完全SHAと全件一致した。COREは依頼に「実画面はLoading chat…、本文未確認」と明示されているため、開始時のref名とSHAだけを確認し、CORE refはfetchせず、Git本文/objectも開かなかった。

| lane | 開始時先端SHA | 対応表示 | 照合状態 |
|---|---|---|---|
| HQ | `41337c11e40380887c7eb61d1302f7087d4c1e66` | P606 | 本文/Git照合済み |
| 事業1–15 | `53c9d19e773a13dc151a61701e1739382745fccc` | P616 | 本文/Git照合済み |
| 事業16–50 | `6c677bf08ed5bfaea755fb75d962c077fe4a2938` | P617相当 | 本文/Git照合済み |
| 事業51–100代替 | `19c210948b34135165895f3468007f98e47badf3` | P662相当 | 本文/Git照合済み |
| 商業実行 | `29a97e989fe58e0b9c64099706c8a05092bdef31` | P607 | 本文/Git照合済み |
| CORE | `9bff9a982d47b6bd2d67c1722ec9c67068dddbb9` | P629 | SHAのみ。本文・parent/path/blob未読・未検証 |

## 本文・parent・path/blob・再hash

COREを除く5返却の本文を実読。raw commit parent、変更path、tree blobを照合し、commit objectとblobを再hashした結果はすべて一致した。

| lane / 返却 | commit SHA | parent SHA | path | blob SHA（再hash一致） |
|---|---|---|---|---|
| HQ P606 | `41337c11e40380887c7eb61d1302f7087d4c1e66` | `961d1e12bf8769edfd843a7665783ed4660bfcfe` | `codex/returns/hq.md` | `910d3267d14edd6cd2dc5edb1c769cdbc3896342` |
| 事業1–15 P616 | `53c9d19e773a13dc151a61701e1739382745fccc` | `cc301cf9d31b9621d8a04fd6e2ab6e72f1d15370` | `codex/returns/businesses-1-15.md` | `50b7ddd4b6959ddd326cbccb7d1f19e25f060dfc` |
| 事業16–50 P617相当 | `6c677bf08ed5bfaea755fb75d962c077fe4a2938` | `0fea5569120ba659a904eafdb184426dd75b9bc1` | `codex/returns/businesses-16-50.md` | `a482b2145c8b1ce28b275ef0dabf2a336b76bea0` |
| 事業51–100代替 P662相当 | `19c210948b34135165895f3468007f98e47badf3` | `56a975424ab87e321d39b1ea3013525c6914359e` | `codex/returns/businesses-51-100.md` | `52bc41d864a4f2e6638021bd2e65fece0f2e8a1a` |
| 商業 P607 | `29a97e989fe58e0b9c64099706c8a05092bdef31` | `f160850b5579b4fdbb9e44f97d085ea81c6da14a` | `codex/returns/commercial.md` | `259c9bc8366bb026fad4830f4ac401d92118f373` |
| CORE P629 | `9bff9a982d47b6bd2d67c1722ec9c67068dddbb9` | Not retrieved | Not retrieved | Not retrieved |

CORE欄の未取得は意図的な境界である。依頼記載の画面状態に従い、P629のcommit本文、parent、path/blobおよびhash照合は行っていない。SHAが実在することだけを `ls-remote` で確認した。

## 返却本文の内容と前提の状態

- **HQ P606:** Build P598のcommit、parent、本文、4変更path/blobの独立照合を追記。これはGit記録の照合で、業務成果の独立証明ではない。
- **事業1–15 P616:** B04の個別決裁、承認者、現任責任者、owner/claim receipt、編集権限receipt、保管/提示担当者、正式locator/取得経路は接続済み資料範囲でNot retrieved/UNKNOWN。原票不存在を全保存先について断定しない。照会未送信。
- **事業16–50 P617相当:** B20 custodian、canonical locator/revision/cutoff、承認key/crosswalk、U1/U2原本/receipt、同一ID入金はNot retrieved/UNKNOWN。報告されたP613 SHAの実際のcommit差分は612検索補足で、独立したP613原記録は未取得。番号差は訂正根拠不足のため未解決のまま。
- **事業51–100代替 P662相当:** `goal-reset/42`承認原典、14原票明細、6対象割当、現任者台帳はNot retrieved。実宛先はUNKNOWN、確認記録上0/6。本返却は通常B51の一次証拠に置き換えない。
- **商業 P607:** P386承認対象一覧、対象別原票/locator、担当者・権限、公式scope一致照合event/最新日、進行中取引件数根拠、同一取引IDの受注から実入金までの証跡はNot retrieved/UNKNOWN。
- **CORE P629:** 依頼記載どおり実画面がLoading chat…で本文未確認。SHAのみ・本文未読・未検証のまま。P629の内容やparent/path/blobを推測しない。

## 代替SHA食い違いの状態更新

巡回599本文では代替 `19c210948b34135165895f3468007f98e47badf3` が読了後SHA-onlyとして記録されていた。今回の開始時 `ls-remote` は同じ完全SHAを返し、依頼文の巡回648実画面再確認報告も「画面上の報告SHAとls-remote値は一致」としている。したがって、前回の「SHA表記食い違い」状態は**同一の40桁SHAの一致を確認済み**へ更新する。巡回648の画面報告はこの依頼文からの申告として記録し、今回独立に画面を再取得したとは扱わない。

## 未解決事項・読了後のref

P210 cutoff表不一致、Clarify項目4、商業P386の未検証、事業16–50 P613見出し番号差、B51元タスク独立read log未取得による観測差は未解決。各レーンの一次原票・権限・receipt/QA、同一取引IDの入金、本人労力証跡もNot retrieved/UNKNOWN。判定変更・PASS格上げなし。

本文確認後の再測定ではHQとB51代替が進み、push直前の再測定では事業1–15も追加で進んでいた。次の3 SHAはSHAのみ記録し、本文・parent・path/blob未読・未検証として分離する。事業16–50、商業、COREは開始時から変化なし（CORE本文は別途未取得のまま）。

| lane | 読了後SHA | 状態 |
|---|---|---|
| HQ | `30e1f70920c127cf019d236a0342822afac40466` | SHAのみ・本文未読・未検証 |
| 事業1–15 | `0af8ad669011dd4ddf8af76860b387a3042a1ac8` | SHAのみ・本文未読・未検証 |
| 事業51–100代替 | `f95e7343e4352a4f978b106ece807edbffd58eb4` | SHAのみ・本文未読・未検証 |

STOP/HOLD50維持。対外送信・応募・投稿・納品なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。

**やりのこしたことは？（巡回600）** CORE P629本文と独立の完了記録を取得して照合すること。P210・Clarify項目4の訂正原典、商業P386の承認/原票・権限・公式event、事業16–50 P613の独立原記録、B51元タスクの独立read log、各レーン一次原票・receipt/QA・同一取引ID入金・本人労力証跡を取得すること。読了後のHQ `30e1f70920c127cf019d236a0342822afac40466`、事業1–15 `0af8ad669011dd4ddf8af76860b387a3042a1ac8`、代替 `f95e7343e4352a4f978b106ece807edbffd58eb4` は次巡回で本文未読から照合する。

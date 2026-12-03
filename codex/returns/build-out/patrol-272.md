# 巡回272 集約（2026-12-04 JST）

## 巡回271の先端照合

前回巡回271の完了報告SHA `1932f8a757a094001c1439e38748f7c61530243e`を、開始時の`git ls-remote`による`codex/build-out`先端と照合し一致を確認した。巡回271完了本文も`codex/returns/build-out/FINAL-v2.md`末尾の記録および`patrol-271.md`に照合した。P271の記載では、HQ P277は後着として実読、CORE P296は当時未着でP295を最新とし、B51代替P315とB16 P288は後着cutoffとして実読。各cutoffを分け、チェックリスト判定変更・PASS格上げなし、STOP・HOLD50維持としている。

## cutoffと取得方法

開始時（2026-12-04 08:35 JST頃）の`git ls-remote`でBuild P271と各部門先端を再測定し、対応するrefからfetchした。Build先端は報告SHAと一致。指定されたB16 P290・商業P292までの返却を読了後、08:41 JST頃に再測定すると両refがさらに前進していた。B16 P291と商業P293は後着cutoffとしてfetchして差分・本文を読んだ。これらをP290/P292開始cutoffに遡及していない。受領・応答状態はGitの返却取得とは区別する。

| レーン / cutoff | commit / parent | 読了path — blob SHA | 照合結果と限界 |
|---|---|---|---|
| Build開始 | `1932f8a757a094001c1439e38748f7c61530243e` | `codex/returns/build-out/FINAL-v2.md`（作業前tree） | 前回P271先端と一致。今回の更新の基点。|
| 経営HQ P278 | `ac850fec4de2ce7dec0215c679ac08a44d9a5cd4` / `670076484094d573ec9accfb0a520a81ef99247f` | `codex/returns/hq.md` — `d9f1906e21e2192065b077140d0d8ca7c72505d9` | 巡回278追記64行を含む本文・diffを実読。Build P271、B1 P288、B16 P288、B51代替P315、商業P292等の参照 cutoff と未取得事項を記録。文書/Git参照の照合で、業務原票の独立確認ではない。|
| 事業1–15 P290 | `896a19559fd8d29d50e402170e5ed31141551f32` / `32d39f03cbbdf8c997438a6d805edce9082b9eb9` | `codex/returns/businesses-1-15.md` — `8bdf91bd02513309c450c2e2edf7403862b9fb77` | P290追記を実読。P288→P289のcutoff・parent/blob記録を整理。本文内のHQ/Build cutoff要約には既読原文と合わない箇所が残り、同期時点の訂正原典なし。個別原票・current owner/claim未取得。|
| 事業16–50 P290（開始後に先端として観測） | `b951cd6ed38e72826f3caf4d1f10afeb21d37e65` / `fb926e04405722850b58ef2651efc9b6a14019d9` | `codex/returns/businesses-16-50.md` — `359fa3e56b577d0f95138c105c7d1bd1a302478b` | P289→P290 parent一致。P289収載をBuild P271/HQ P278等で検索し、返却本文記載上の未収載を確認。文書収載確認であり業務原票の確認ではない。|
| 事業51–100代替 P318相当 | `44927a5dee8024474d219a66ee4f9fa4060c1083` / `c03d381ac85559931b448db5b3b0f5f827abcaa5` | `codex/returns/businesses-51-100-patrol318.md` — `de0e6d68f344e7d0b903c862717cc98c4094aa45` | P317を親とするP318要旨を実読。P303–P307既報値の詳細・基準時点は未確認、P308/P309/P311の本文と着信件数確認に留保。5事業・item08全50件の業務原票、owner/claim、QAは未取得。通常名レーンの代替ではない。|
| 商業P292（開始後に先端として観測） | `e1cff5f9fbdf03d837ef310de26b0653983d2fec` / `d8fddad5a00d6551bde842ecf50dfdd0ee3fbede` | `codex/returns/commercial-execution.md` — `aa12d17139a0e505b050cf92a239bfb39f775468`; `codex/returns/commercial-owner-handoff.md` — `c24aaa3b3a74bd299f29d392482dfc19d2f7038c`; `divisions/commercial-execution.md` — `174c4e21fe5cde5ef7a9837df660d60ccca53baf` | 3文書を実読。tracker候補の限定的な参照記録はあるが、正規所在/custodian/ACL・current owner/claim・公式最新照合日は未取得。P270 cutoffの一部記述がP270本文と一致しない点は未解消。|
| CORE P296（P271後着分） | 現先端 `400610cf85428b502942670cb13b4d6f096fb8a1` / parent `1c909f5150c4778a87f86e38c0e58dcceb90cfa2` | `codex/returns/core.md` — `e9bdbf66d0d2587399f61e48baa538099d1d2590` | 最新tipはP296取得記録の修正commit。P296の本文参照、P283 parentをGit履歴と照合。Windows原票/CMD1020 issuer・execution・receiver証跡は未取得、CMD1020 `BLOCKED`。|
| B16 P291（後着cutoff、08:41頃） | `46af3425e55fe36af4deda51e171c5c86686e041` / P290 `b951cd6ed38e72826f3caf4d1f10afeb21d37e65` | `codex/returns/businesses-16-50.md` — `7c5bb29a3b909ba17760a181f1bff0aa7685fc66` | P291追記を実読。内容はP289/P290のparent・blobおよび後続cutoff収載確認の記録で、P290の親がP289であること等を再掲。Build P271/HQ P278にはP290 SHA/blobを確認できずと記録。新しい業務原票なし。|
| 商業P293（後着cutoff、08:41頃） | `debb82e5b0c252f3550fe4e6705540eae7f897db` / P292 `e1cff5f9fbdf03d837ef310de26b0653983d2fec` | execution — `985251ccb651965dca2665555e37d8437a96dacc`; owner handoff — `7f088fc45913ff69046f2855374c6de7f29c0b54`; division — `206368d63c5d8ebd417ccc51642744d612726530` | 3文書の追記・訂正を実読。P270 cutoff表の開始cutoffはB1 P286/B16 P285/B51代替P312、P287等は後着欄というBuild P270実物との不一致を明示。同期scope/timezoneの権威原典は未取得。読み取り範囲と非転記も補足。公式tracker・照合日は未取得。|
| Clarify / feat | Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`; feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | `02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a`; `acceptance/checklist-20.md` — `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e` | 両ref不変。Clarify #4の本文内矛盾とprivate全ref inventoryは未解消。Checklist本体は参照のみ。|

## cutoff差・事実の切り分け

- P290/P291のGit親子関係は、B16返却本文とcommit graphで確認。P289の返却blob `540245cde6093fe3e37464e6eeb3a9d9153cf9e9`を、Build P271/HQ P278等の記載上でP290までの収載根拠とは扱わない。P291記録もP290 SHA/blobが対象cutoff文書にないと述べており、業務内容を検証したものではない。
- B1 P290の本文は、HQ P277/Build P270のcutoff説明を記録しているが、実読したHQ P277/Build P270原文と一部が一致しない。商業P293はBuild P270の開始cutoffと後着欄を分けて説明する。訂正commitまたは同一scope/ref/timezone/UTCの同期原典がなく、差は未解消。後着文書で過去cutoffを遡及修正しない。
- CORE P296から、P283の実parentがP282 `dfe08e585b50ca763dd4d854cf25162fdb9e7761`であることを確認。従来記録のparent値`2a2a2b2ea4612e31e80122a91e7471618af2f042`は1世代古い。Git graphの現在の事実は確定したが、元誤記の訂正commit/発生源は未取得であり、過去の記録を遡及改変しない。
- P210 cutoff差は、権威訂正原典なし・時点差との証明なしで未解消。B16 P276/Build P262 blob差、B51 P304内P303 blob参照差、Clarify #4、private全ref inventoryも未解消。
- HQ P278はその文書が対象とする参照範囲の検証。B1 P290、B16 P290/P291、B51 P318、商業P292/P293を全てHQ独立検証済みとは扱わない。商業の公式tracker・最新照合日は未取得。
- **強化14確認:** 今回読了した返却差分でSBN・ダスキン・NTT西日本・J-オイルミルズ・MJH・PXT等の新規作業は確認しなかった。

## 既存7 jobのread-only観測と安定台帳

2026-12-04 08:38 JST頃、既存IDのみread-onlyで再確認。6件active/enabled、1件disabled/finished。APIが示すlatest run metadataは6件completed（うち1件は今回runのresult IDが旧IDのまま）、終了済み1件も過去completed。7件全てdelivery status unknown。詳細ID/run IDは[`jobs-dossier.md`](jobs-dossier.md)・[`stability-ledger.md`](../../../operations/stability-ledger.md)。run metadataだけでは全履歴、業務成功、配信受領、非重複を証明しない。receipt・settings audit・宛先側event・同一業務/idempotency keyの独立照合は未取得。7日連続安定は未認定で、今回の日を安定日として加算しない。job/queue変更、手動実行、再送なし。

## Checklist・境界

現行本体は`feat/initial-handover-index@7c5bc3676093a65d7c60865734f8ca683a3f5dc5`、blob `dd1b16165bcaf1d9b6c787953464a0cf4548dd1e`。proposalを現行本体に同期し、判定の再評価は行わない。現行statusはPASS `01/02/03/19`、Difference found `05`、In progress `04/09/10/11/12/16/17/18/20`、Not retrieved `06/07/08/13/14/15`。判定変更0、PASS格上げ0。本体checklistは編集していない。

STOP・HOLD50維持。CMD1020 `BLOCKED`維持。顧客・外部への送信、応募、投稿、納品なし。公開repoに顧客非公開情報・個人情報・認証情報を追記していない。モデル・設定・job/queueは変更していない。

## 未取得と閉じるための情報源

| 未取得項目 | 閉じるために必要な情報源 | 担当する役割（実名・現担当は未確認） |
|---|---|---|
| P210 cutoff訂正 | 元記録者の訂正commit、または同一ref・scope・timezone・測定UTCを記録した原表 | P210作成者／build記録管理者 |
| B1 P283 parent | P283作成時の親SHA原票・作成者訂正commit | B1返却の作成者／Git記録管理者 |
| B16 P276/Build P262 blob差 | P276・Build P262の元tree/訂正commitと生成時ref snapshot | B16/Build記録管理者 |
| B51 P304内P303 blob参照 | P303作成元treeを基にした訂正commitまたは同時点hash manifest | B51代替返却の作成者 |
| Clarify #4/private全ref inventory | #4の訂正commitとprivate repo全ref一覧を含む権威GitHub ref inventory | Clarify作成者／private repo管理者 |
| 各部門の現owner/claim・業務原票 | 正規assignment/claim registerと各案件一次記録、受領/QA証跡 | 各部門記録管理者・案件原票保管者 |
| B51通常lane | canonical通常branch/pathの現行履歴と各対象の一次原票 | B51レーン管理者／原票保管者 |
| Windows原票11群・CMD1020 | 群別原本とhash/size/UTC/run-cycle、正式issuer ACK、実行/拒否ログ、receiver側再hash/受領記録 | Windows operator、CMD1020 issuer、receiver custodian |
| 既存7 job | 全run履歴/result、各delivery receipt、settings audit、宛先accepted/rejected/applied event、同一業務key監査 | job管理者、配信custodian、宛先custodian |
| 商業tracker・公式照合日 | 正規tracker登録・全ACL/custodian、公式field定義、最新完了業務audit event | tracker管理者・監査ログ管理者 |
| 7日安定 | 上記全日分の完全なrun/receipt/復旧/重複記録を連続7日、日次実測で取得 | job管理者・配信/宛先custodian |
| CORE P296返却 | すでに`core-return@400610...`で取得・実読。残るのはWindows/CMD1020の原票証跡 | 該当Windows/CMD1020 custodian |

## 08:41 JST頃の再測定で確認した後着cutoff

開始cutoffの返却を読了した後、`git ls-remote`を再実行したところ、HQ・B1・B16・B51代替が前進していた。以下は再測定後の後着としてfetchし、本文と差分を実読した記録である。開始時cutoffに遡及していない。Commercial P293とCORE P296は再測定時点で先端不変。Clarifyとfeatも不変。

| ref / cutoff | commit / parent | 実読path — blob SHA | 本文照合と留保 |
|---|---|---|---|
| HQ P279 | `2fc2db03b3e4599767b0391333cc82181cb9a6bf` / `ac850fec4de2ce7dec0215c679ac08a44d9a5cd4` | `codex/returns/hq.md` — `02403e7f9b1a85212b4dc81b2fb8c6afbde54a92` | P279本文を実読。B16 P291のcommit SHA・parent P290・path/blobをHQの文書照合記録に含む。これは返却Git参照の確認であり業務原票の独立検証ではない。P287のHQ読了記録は累積文書の既存行で、P279で新たに再検証したものとは扱わない。|
| 事業1–15 P291 | `b712b469a0dc37b2c44c40f04318ce9961f87fdf` / P290 `896a19559fd8d29d50e402170e5ed31141551f32` | `codex/returns/businesses-1-15.md` — `4f0a4088f39962c4b38bf11dc85b057593c8e336` | P291追記を実読。B16 P291のSHA・parent・path/blob参照を記録。業務原票、owner/claim、receiptの取得なし。|
| 事業16–50 P292 | `f20236a58b9cf92fb705a5cc7f4e80424416f8f8` / P291 `46af3425e55fe36af4deda51e171c5c86686e041` | `codex/returns/businesses-16-50.md` — `9d627be1068b76ebc18838818b34ae44c97438dd` | P292追記を実読。HQ P279によるP291記録の照合範囲と既往の参照差を記録する。部門文書上の照合であり、一次業務原票取得ではない。|
| 事業51–100代替 P319相当 | `51e4b8b72b526908f8ba6b99f28e83d52643cb6a` / P318 `44927a5dee8024474d219a66ee4f9fa4060c1083` | `codex/returns/businesses-51-100-patrol319.md` — `793ebcd154a09a52c3d313b853d7a0780d23c7c5` | P319本文はHQ P279、B1 P291、B16 P291、Commercial P293がB51 P318を参照したと記載。ただし本文の実検索ではB16 P291の完全SHA/blob参照を確認できず、この交差参照部分は未裏付け。B51通常lane、owner/claim、対象原票は未取得。|

Commercial P293（commit `debb82e5b0c252f3550fe4e6705540eae7f897db`、parent P292 `e1cff5f9fbdf03d837ef310de26b0653983d2fec`）は後着cutoffで実読済み。P293はBuild P270の開始cutoff記載をB1 P286/B16 P285/B51代替P312とするよう3文書を補強し、Build P270本文と整合する。一方、当時のref snapshot・scope・timezoneを示す権威ある同期原典はなく、従前の cutoff 不一致の歴史的根拠までは閉じない。P293の文書blobはexecution `985251ccb651965dca2665555e37d8437a96dacc`、owner handoff `7f088fc45913ff69046f2855374c6de7f29c0b54`、division `206368d63c5d8ebd417ccc51642744d612726530`。公式tracker所在・custodian・最新照合日は未取得。

後着の実読でも新しい一次業務原票、現owner/claim、受領receipt、宛先イベントは得られなかった。したがってチェックリスト状態、STOP/HOLD50、CMD1020 BLOCKEDは据え置き。既存7 jobの観測時刻は08:38頃で、後着cutoff確認時に新しいrun observationをしていないため、安定台帳へ日数を加算しない。

その後08:53 JST頃に既存7 jobだけをread-onlyで再peekした。6件active、1件finished/disabled、各latest run metadataはcompleted・result ID一致、delivery unknown。12/04のlatest metadataで見えるrunは08:00、08:09:49、08:45枠だが、全発火履歴・receipt・宛先eventは未取得。独立重複照合はできておらず、安定日加算なし。ID/runの全時刻は[`jobs-dossier.md`](jobs-dossier.md)および[`stability-ledger.md`](../../../operations/stability-ledger.md)。

## 08:54 JST以降の後着 — 商業P294

最終ref再測定で商業がP293からP294へ進んでいたため、commit `d178bc0fda947d54b631e5034fbf7848ee55cdd4`（parent P293 `debb82e5b0c252f3550fe4e6705540eae7f897db`）をfetchし、3文書の各P294追記を読んだ。実読blobは`codex/returns/commercial-execution.md` `eff14cb904c415e0ae04147f9c5c73f55427dd7e`、`codex/returns/commercial-owner-handoff.md` `2b99263bc322bc8dc56049fcfbefb61840af8e4c`、`divisions/commercial-execution.md` `0339884a65176fd91acb5c723e421b6a3cf85539`。

P294返却本文はP293 cutoffを確認し、P293が記録したBuild P270のcutoff分離・後着記録を今回の読了事項と区別する。追加のDrive read-only照合については、追跡表候補のrevision/更新時刻・見出し/設定範囲を見たと記載するが、それらは公式の照合日やlatest audit eventの定義ではない、とP294自身が留保している。返却本文に記された検索と画面観測を独立再取得したものとは扱わない。正規tracker/custodian/完全ACL、実担当assignment/claim、公式照合日fieldと完了audit原票は未取得。公開rep​​oへ個別案件値・sheet識別子等を転記していない。

P294の記載からも、P210の同一scope/ref/timezoneでの同期原典や訂正commit、B1 P283 parent・B16 P276/Build P262 blob差・B51 P304/P303 blob差の元tree/訂正commitは得られていない。Build P272以降の収載cutoffも未確認。P294はCommercial laneの文書・tracker metadataの記録でありHQ独立検証や業務原票照合として扱わない。P294取得後の他ref先端は新たに測定していないため、以後の前進があれば未読cutoffとして扱う。

## 08:56 JST頃の追加後着 — 事業51–100代替P320

再測定でB51代替がP320 `6a060963377c196540886efa9c91115492a329d9`（parent P319 `51e4b8b72b526908f8ba6b99f28e83d52643cb6a`）へ前進していたためfetchし、10行の新規返却全文を実読。`codex/returns/businesses-51-100-patrol320.md` blobは`3d9025bce3e992eba9b1e4480a047bf5d03f23e6`。P320はB16 P292とCommercial P294の文書内でP319のcommit/parent/path/blobが一致すると記録する。一方、HQ P279・B1 P291・CORE P296の本文、Build P271には収載を確認できず、Build P272本文も未着と記載。これはP320返却が報告する文書参照の照合であり、各ref本文をこのcutoffで独立に再照合したものでも業務原票確認でもない。B51通常lane、5事業の原票/owner/claim/QA、item08全50件は未取得。P210・残存参照差の訂正原典も未取得。

**やりのこしたことは？** 上表の未取得原票・訂正原典と7日実測、B51通常lane、商業tracker公式照合日、Clarify #4/private ref inventoryの取得と照合が残る。CORE P296本文は今回取得・実読済み。

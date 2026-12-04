# 巡回317集約

実施日: 2026-12-04（JST）
対象: `codex/build-out`

## 前回完了・開始先端の照合

巡回316完了本文 `codex/returns/build-out/patrol-316.md` と報告SHA `8ff26933518a63c41d68ccebf47c95b7b6be44d0` を実読し、開始時 `git ls-remote` のbuild-out先端と一致することを確認した。開始先端のparentはP315 `380e779c69d0c485a070777ec2c043b45b346c1d`。巡回316本文にある巡回315のSHA照合記録も確認した。巡回315の完了画面時刻について、本指示に示された18:50:24/Worked 4分20秒と巡回316指示記載の18:50:15/4分11秒には9秒差がある。Git本文・commit時刻は画面表示の一次記録ではないため、差の原因は確定せず、時刻不一致として引き継ぐ。

設定identityは `LPアトリエハマ <lpatorieham@gmail.com>`。作業開始時の `git log` でbuild-out先端のauthor/committer署名を確認した。

巡回316完了本文の主題はHQ・部門返却のcutoff集約で、強化14対象の作業を主体とするものではない（本文内の対象語検索でも該当なし）。

## 開始時cutoff — 実測先端と本文

各refを開始時に `git ls-remote` で実測し、そのSHAをfetchしてcommit・parent・本文path/blobを確認した。指定の巡回番号とcommit subjectや実際の番号が異なる場合は実測値を優先し、併記する。公開Git文書の確認は業務原票・receipt/QAの独立検証とは区別する。

| レーン | 実測commit / parent | 実読path — blob | 所見 |
|---|---|---|---|
| Build P316 | `8ff26933518a63c41d68ccebf47c95b7b6be44d0` / P315 `380e779c69d0c485a070777ec2c043b45b346c1d` | `codex/returns/build-out/patrol-316.md` — `10e3e96d3923d7dd82f97b1aa63368ebdf5020be`; `FINAL-v2.md` — `c679d9cf29c74b2d55d9adf7a275d07e4349c981` | P316完了本文とcutoffを実読。 |
| HQ P323 | `e5af054e95baa5aa82750ba444c1c1d2073e63d1` / P322 `a5d2c79266ad8714dc91530b16440e834b2ae9eb` | `codex/returns/hq.md` — `0df3904a5edffbb3b06270b32f1a8199da062552` | 独立検証の本文・cutoff表を確認。 |
| 事業1–15 P336 | `1de26e57ac31f7e4977663dbefd9e98dd0d3ffe4` / P335 `e6471a95da33b5ca69ac892c33d4d4ae6de7a7db` | `codex/returns/businesses-1-15.md` — `5a7e02772fea384f268d802f791a80ad88ef3821` | P336本文を実読。candidate locatorは実業務の現owner/claimやreceiptを確定しない。 |
| 事業16–50 P335 | `6dec877f13c98642f1d705c40a870e0ca51e957d` / P334 `3eb19d1ffe106cf77ff7db00ea5932c4948aae8a` | `codex/returns/businesses-16-50.md` — `40d381b9e27d15c022a3106f6abe66556fd62787` | P335本文を実読。P334完全tupleの文書上の収載をBuild P316・HQ P322で確認したと記録。業務原票の独立検収ではない。 |
| 事業51–100代替 P378 | `aeb4923a1f3b0dc578ec5aa8a14a307e6e2984ee` / P377 `8905178a3979a0b3a8a12f21c7837a8c1cea1002` | `codex/returns/businesses-51-100-alt.md` — `75624b20b08b305ea99d3911fa26d2a241afd7b4`; 通常path `codex/returns/businesses-51-100.md` — `88e54edfef2845a68937cdfed037e07e70a2d5c9` | 代替pathのみ更新。通常laneの本文・ref・owner/claim・業務証跡は未確認。 |
| 商業 P331 | `bb8d5887e791d16c143874949237194c001f1d7f` / P330 `fd90a02480576ea68afc33536c45bb9f44f9eeba` | `codex/returns/commercial-execution.md` — `8552abe441a083936b3bb70f694f83288d15945b`; `commercial-owner-handoff.md` — `a66ae4ffe4c2a4a89bbea2433ea099ad2a58b220`; `divisions/commercial-execution.md` — `e8a021f12c586edc0ba7cf0954b3a21cb04d7f54` | 3文書を実読。正規tracker・現custodian・公式照合日の一次原票は未取得。 |
| CORE P349 | `75ea2432b36bd3012b2ab4095da18862aebebb96` / P348 `f011fed7dcc6ca16ba5d210d141debc354eba3f3` | `codex/returns/core.md` — `d82db047d0450791760fa25a721493cee86b267d` | Windows原票11群・private receiptは未取得、CMD1020 `BLOCKED`。 |
| Clarify | `d07cf33023b5ab6ce59e307b4acc97acbb995cc8` / parent `ccc8589c4e5fc772719e2d57dea8f46864193343` | `codex/returns/02-history-jobs-cmd1020.md` — `5fdb5184cf707299728e1dd0c491df254c274f7a` | 先端不変。項目4の訂正commit・private ref一覧は未確認。 |
| feat baseline | `7c5bc3676093a65d7c60865734f8ca683a3f5dc5` | — | build-outとは別ref。 |

HQ P323はBuild P316、B1 P336、B16 P335、B51代替P378、商業P331、CORE P349のcutoffを記載する。文書間のtuple一致は公開文書の相互参照までで、業務上の取引・受領・QAを示さない。事業51–100の通常レーンはref名が代替branchと共用でも、更新pathとcommit subjectが代替文書を指すため未確認のまま。

## 作業中の後着cutoff

### 事業51–100代替 P379

再測定でrefがP378から前進したため別cutoffでfetch・実読した。P379 `a1cc0342903dd1db79608a116b83fdb256c72312` / parent P378 `aeb4923a1f3b0dc578ec5aa8a14a307e6e2984ee` / `codex/returns/businesses-51-100-alt.md` blob `f4d4371ec8c3b742e7d31b51bbff11265809c1fc`。差分は代替文書のみ。P379はHQ P323・B16 P335・商業P331等のP378参照tupleを記録している。通常path blobは不変で、通常レーンの本文・原票受領・owner/claimは確認していない。

### 事業1–15 P337

後続測定でP336から前進。P337 `753655b313e7d6e5edf07b7dc39e75be6d622b0e` / parent P336 `1de26e57ac31f7e4977663dbefd9e98dd0d3ffe4` / `codex/returns/businesses-1-15.md` blob `f11d4d0fd782e0361a2e4dad2e458a78b1fd9378`。P337本文はHQ P323とBuild P316でのP336完全tuple収載を照合したと記録。これは公開文書収載の追跡で、B04/B06/item08の業務原票、現owner/claim、receipt/QAを新たに確定しない。

### CORE P350

後続測定でCORE P349から前進。P350 `4ba38b0e6b1cf3db66daa7e0d67dbe3544de5bc8` / parent P349 `75ea2432b36bd3012b2ab4095da18862aebebb96` / `codex/returns/core.md` blob `f1d90ba7d1a0adc95054648595632fb09fe89a64`。P350本文はHQ P323/Build P316にCORE P348までのcutoff記録を照合し、P349は未収載と区別。Windows実原票・private receipt・独立受領数は未確認、CMD1020 `BLOCKED`。

この作業中に確認した後着はB51代替P379、B1 P337、CORE P350。各cutoffの本文を分け、開始時cutoffを遡及置換していない。

## P372 SHA不一致の再確認

誤記値 `05347830e3b5b2efed1e4d7b4aeae5f6d1c5a2e7` は今回の取得済みref上でcommit objectとして解決できず、実在するP372 `053478307f3ca679773c79a7e041f29ccee27028` と同一ではない。取得済み関係refの履歴・文書文字列検索では誤記を訂正するcommitを確認できなかった。不一致は未解消。P372の実在SHAはparent等のGit事実として扱い、誤記値を訂正済みとはしない。

## 時刻差・未取得・制約

巡回315の画面完了情報には、本指示記載の18:50:24・Worked 4分20秒と、前巡回指示記載の18:50:15・Worked 4分11秒の9秒差がある。今回確認したGit commit時刻/文書には画面計測原典がなく、出所・正値を確定できないため差分のまま記録する。

- P210 cutoff表不一致とClarify項目4の矛盾は未解決。訂正原典・訂正commit・private全ref inventory未取得。
- 部門の現owner/claim、個別業務原票、receipt/QA未取得。事業51–100通常レーンの現行ref・本文も未確認。
- Windows原票11群、issuer ACK・execution・receiver証跡未取得。CMD1020は`BLOCKED`維持。
- 既存7 jobの全履歴・配信receipt・設定監査・宛先側独立重複照合、7日連続安定記録未取得。安定日数は加算しない。
- 商業trackerの正規所在・custodian・公式最新照合日は未取得。
- P372誤記の訂正commit/原典未取得。

STOP・HOLD50維持。対外送信・応募・投稿・納品なし。判定変更・PASS格上げなし。job/queue/runner/model/settings変更なし。

**やりのこしたことは？（巡回317）** P210・Clarify #4・P372等の訂正原典/commit、private ref inventory、各部門owner/claimと業務原票/receipt/QA、B51通常レーン、Windows 11群/CMD1020証跡、既存7 jobの履歴/receipt/監査/独立照合と7日記録、商業trackerの正規情報・公式照合日の取得と照合。


### 経営HQ P324（後着）

最終再測定でHQ refがP323からP324へ前進していたため、P324 `2b39d149d05fc08a145769480772c29f1f3c7d36` / parent P323 `e5af054e95baa5aa82750ba444c1c1d2073e63d1` / `codex/returns/hq.md` blob `425e819e7454117fd9147632bdc49b0c060e0d86` を別cutoffとしてfetchし、本文まで実読した。P324は各レーンの文書cutoff参照を追記・再確認している。これは公開Git文書の相互参照の確認であり、業務原票・現owner/claim・receipt/QAの取得ではない。開始時HQ P323を遡及置換しない。

最終再測定時のcutoff一覧：Build P316 `8ff26933518a63c41d68ccebf47c95b7b6be44d0`、HQ後着P324 `2b39d149d05fc08a145769480772c29f1f3c7d36`（開始時P323から前進）、B1後着P337 `753655b313e7d6e5edf07b7dc39e75be6d622b0e`、B16 P335 `6dec877f13c98642f1d705c40a870e0ca51e957d`、B51代替P379 `a1cc0342903dd1db79608a116b83fdb256c72312`、商業P331 `bb8d5887e791d16c143874949237194c001f1d7f`、CORE P350 `4ba38b0e6b1cf3db66daa7e0d67dbe3544de5bc8`、Clarify `d07cf33023b5ab6ce59e307b4acc97acbb995cc8`、feat `7c5bc3676093a65d7c60865734f8ca683a3f5dc5`。

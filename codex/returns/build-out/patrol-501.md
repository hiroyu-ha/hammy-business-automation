# 巡回501 集約

## 前回本文と開始時先端

巡回500完了本文 `850e0c3e8185cd7010a966cb949f90ba38000852`（2026-12-06 13:35:38、Worked 1m45s）を実読した。commit parent `894d06179e06fe242833866642f71e91d00c59ea`、subject `Aggregate patrol 500 lane returns`、path `codex/returns/build-out/patrol-500.md`、blob `edbd2008634b83c53774265af607caa265903b0d` を確認し、本文hash-objectも一致した。開始時 `git ls-remote` のBuild先端 `850e0c3e8185cd7010a966cb949f90ba38000852` は巡回500報告SHAと一致。

開始時実測した6部門の先端は、指定締切SHAとすべて一致した。fetch後にcommit本文・親・subject・author/committer・変更pathを照合。各tree blobとcommit時点の本文hash-object再計算も一致。

## 締切6件のGit実体

| レーン | commit | parent | subject | path | blob |
|---|---|---|---|---|---|
| 経営HQ | `4ab99e8b8ae1b76d544ba7e795fffcd25659a850` | `79eac8cdfdb58e048118dc7ee20e03bed9486a2b` | `Record HQ patrol 507 verification` | `codex/returns/hq.md` | `488d71afe4144d4b7b130ee39db7ed5b73f5dd97` |
| 事業1–15 | `2b9dfe94eb89a9179d5d0069839faa84f832d591` | `0ae05373d6f470159262d53a1b977ea3342ed521` | `Record patrol 517 P466 follow-up` | `codex/returns/businesses-1-15.md` | `3791cb647110b848ba4af968ba9fd8110e7e3801` |
| 事業16–50 | `c0c4fcfe499342b75da2b76512c9e3240b007e4d` | `5c8a1aadbd69deb11a751d2fbc391d5b33a05846` | `Record patrol 518 self-review` | `codex/returns/businesses-16-50.md` | `d0db8c2310e57c49bab148b84f06e6859a4127fc` |
| 事業51–100（代替） | `b34b632ab134824eb11544ab9f5835588caa4959` | `ab4f1eb815c843e28478ce250e5f0fc562795153` | `Record businesses 51–100 patrol 563 verification` | `codex/returns/businesses-51-100.md` | `5cc03f93323d4c1623028dd5592abf3119979add` |
| 商業 | `25625f8fd1df34d9fdc555da79b0161dedd2082c` | `345de8e0857f90121c888ecb68fd753770da30a1` | `Record patrol 508 reconciliation` | `codex/returns/commercial.md` | `1944d4ea62a8a6a82ae265e1cdfc84a5d7b8970c` |
| CORE | `a872e6a7358c13ed44362426d362e9dc9fd92214` | `b33acfad53d87d4dea706cc32e7b9f2ab0352e7c` | `Record patrol 530 evidence reconciliation` | `codex/returns/core.md` | `2e1ba78ddafb4fa85737f9c64aaf9513b8698fc0` |

6件すべてのauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。各commitは対応する返却文書1件を変更。blobのtree値と文書内容の再hashは一致。

## 本文照合と未解決事項

- **HQ P507**：巡回506本文とBuild P499のGit実体・変更8ファイルを照合した記録。独立業務原票・owner/claim・receipt/QAの検証を示すものではない。
- **事業1–15 P517**：P466/HQ差を継続追跡。HQ P506本文でP466完全SHAを確認できず、HQ側独立確認は未確認。Build/B16側の参照をHQ確認済みに読み替えない。
- **事業16–50 P518**：P517等のself-reviewを記録。取得本文で巡回517完全SHAは未記載。P466/HQ差とHQ側P427/P454/P466の独立根拠は未解決。
- **事業51–100代替 P563**：P562およびBuild P498/P499の収載tupleをGit実体と照合し、本文で追跡。代替laneは通常B51 laneの証拠ではなく、着信画面と独立資料の照合は未了。
- **商業P508**：P507本文とGit実体を照合。P386、tracker正本・custodian、公式照合日、業務原票は未検証。
- **CORE P530**：P529本文を照合。Windows原票群1–11は全群 `Not retrieved`、CMD1020は `BLOCKED`。「取得5群／未取得6群」の差は根拠原票・receiptなしで未解決。

P210 cutoff表不一致とClarify項目4は訂正原典なしで未解決。いずれの未取得情報も推測で補っていない。STOP・HOLD50維持、対外送信なし、ChatGPT側定期jobの変更・新規作成・再有効化なし、判定変更・PASS格上げなし。

## 後着ref

巡回500本文に後着refの分離記録はなかった。今回の読了後に `git ls-remote` を再測定したが、Buildおよび6レーンに開始時値からの前進はなく、新たに分離する後着refは観測されなかった。

## やりのこしたこと

P210・Clarify項目4の訂正原典、P466/HQ記載差などの独立根拠・業務原票・receipt/QA、通常B51 lane、商業P386/tracker証跡、Windows原票群1–11とCMD1020の原本・receipt・独立照合。

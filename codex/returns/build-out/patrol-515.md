# 巡回515 — 巡回514後着refの照合と6レーン集約

## 前回本文・開始時先端

巡回514完了本文（2026-12-06 17:03:09、Worked 6m34s）の報告SHA `e86b90bd6d792cd1c259e4009536195ce94947c3` をGit実体から確認した。commit `e86b90bd6d792cd1c259e4009536195ce94947c3`、parent `8881770a7993b8181c30be6556de64f866659c1c`、subject `Aggregate patrol 514 lane returns`、author/committer `LPアトリエハマ <lpatorieham@gmail.com>`。本文 `codex/returns/build-out/patrol-514.md` と親レポートの記録を照合した。

作業開始時の `git ls-remote` で実測したBuild先端は `e86b90bd6d792cd1c259e4009536195ce94947c3` で、巡回514報告SHAと一致した。identityを作業開始時に `LPアトリエハマ <lpatorieham@gmail.com>` に設定し、その後fetchした。

## 開始時cutoffの6レーン

各返却本文を実読し、commit・親・subject・author/committer・変更path・commit時tree blobを確認した。本文バイトに対する `git hash-object` 再計算は全件tree blobと一致した。

| レーン | cutoff commit | parent | subject | path | tree blob = 再hash |
|---|---|---|---|---|---|
| 経営HQ | `2aa8efdfdfe59a6a2706866a29345c48c982e7d9` | `a50a6bba532ab18c6f084ba75f720a03193e1fc7` | `Record HQ patrol 521 verification` | `codex/returns/hq.md` | `e3aa724024df4967efcb73d4ba9e4f32a672de8d` |
| 事業1–15 | `a4974e5e96cad19cbd2337474a3ffa29e63886ef` | `ead92c74f45e104fdaad87cfe860c6e29113fbfd` | `Record patrol 531 P466 HQ follow-up` | `codex/returns/businesses-1-15.md` | `be647dc332939d6936bfa5c1ad58c90914e1e509` |
| 事業16–50 | `a2521cfaf2084616bb43d9e94e16ff645f7d627d` | `d7a5f19cbcfed45b08d86c42331cf95d9ba2f039` | `Record patrol 532 reconciliation` | `codex/returns/businesses-16-50.md` | `3c49b3393815433a5d6714423b0c74bdc113d607` |
| 事業51–100（代替） | `2b7ecb013cba4b882fcd67e88e6c0d1c19a6e28d` | `1bbc878089fe7545d080aff624c1cf6d25ca51c0` | `Record businesses 51–100 patrol 577 verification` | `codex/returns/businesses-51-100.md` | `bb263f2f4a629c06d8c43d4f3a928d9cff24e673` |
| 商業 | `e4e6517c6e7fe81bb72c058565b11eb43dc16cb6` | `2747b9edc9b27485a299f35d115921164e3a433c` | `Record patrol 522 reconciliation` | `codex/returns/commercial.md` | `365520bc3687f32fa12a2198865dd3a21a65a0e3` |
| CORE | `d1490dee6b763c2ef61035a4808469c08e733c1e` | `35ba4feb34f4d4e0f59b3f82f342b177e9183908` | `Record patrol 544 evidence reconciliation` | `codex/returns/core.md` | `71d30417d585c1db398a5a24ddee276a872aebb0` |

各commitのauthor/committerは `LPアトリエハマ <lpatorieham@gmail.com>`。B51代替と商業のcutoff commitは514本文でSHA-onlyとして分離された親SHAを引き継ぐ子commitである。その親本文もGitから読み、path blobと再hashが一致することを確認した：B51 `1bbc878089fe7545d080aff624c1cf6d25ca51c0`、parent `fb82e5399da014f6ff95b7140f126cae4def07ce`、blob `f6979d2a8aee3e344d75b46df6796559cd44ece5`；商業 `2747b9edc9b27485a299f35d115921164e3a433c`、parent `d807ea6185b0324d6062c11565313d3b416fe166`、blob `7befdf4c9bdda7b2422ad76bef72dc43dced0fef`。

## 巡回514で未検証として分離された4 ref

HQ `2aa8efdfdfe59a6a2706866a29345c48c982e7d9`、事業1–15 `a4974e5e96cad19cbd2337474a3ffa29e63886ef`、事業16–50 `a2521cfaf2084616bb43d9e94e16ff645f7d627d`、CORE `d1490dee6b763c2ef61035a4808469c08e733c1e` を今回実読した。これらは開始時cutoffの6レーンに含まれ、上表の本文・parent/path/blob照合で未検証状態を解消した。開始cutoffの6件を超える未検証SHAとして混同していない。

### 本文から確認した現状・未解決事項

- HQ P521はP466/HQの独立原典が未取得であることと、P518本文の後着ref集合と他指示文の集合の不一致を記載。権威ある訂正記録がないため、その差は未解決のまま維持。
- 事業1–15 P531はP466を追跡する同レーン記録で、HQ独立確認の代替ではない。独立業務証跡、owner/claim、receipt/QA等を未取得としている。
- 事業16–50 P532はHQ P427・P454・P466や過去開始SHAの差を未確認・未解決として保持し、別レーンの言及をHQ証拠へ読み替えていない。
- B51 P577は代替レーンの照合であり、B51通常レーンの独立業務証跡は未確認。記録に列挙された個別claim/受入等の原票・QAも未取得。
- 商業P522はP386未検証、正規tracker/custodian/公式照合日が未取得と記載。
- CORE P544はWindows原票群1–11を `Not retrieved`、CMD1020を `BLOCKED` とし、群数差の一次根拠を未取得としている。

## 読了後に進んだref（SHAのみ・本文未読・未検証）

読了後の `git ls-remote` ではBuild `e86b90bd6d792cd1c259e4009536195ce94947c3` は開始時から不変。部門refは次の新SHAへ進んでいたため、SHAのみ記録し本文・parent・path/blobを未検証として分離する。これらは今回のcutoff照合に含めず、追加fetchもしていない。

| レーン | 読了後観測SHA |
|---|---|
| HQ | `7f67abc1a2bfd0e2353358da6362e8751c9fc919` |
| 事業1–15 | `f78511b86223fc8abdb4e4d3673955da00c96207` |
| 事業16–50 | `4895ded5f97a4d917ff3602617d671a6205ad512` |
| 事業51–100代替 | `80358ef0f182e42d18286ca5d290a40c12eaff9a` |
| 商業 | `4c6d50131606c351a96eb6d03f4078788cac67d5` |
| CORE | `f9a74d4f4788a0ad94b78eaf0cf4a724fce29702` |

## 維持事項・残件

STOP・HOLD50維持。対外送信なし。ChatGPT側定期ジョブの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210とClarify項目4は未解決のまま。未取得情報は推測で補っていない。

**やりのこしたことは？（巡回515）** 読了後に前進した6 refの本文・parent・path/blob照合。P210 cutoff表不一致とClarify項目4の訂正原典、P514/P513開始SHA記載差と追加測定時刻の独立ログ、P391/P390・過去SHA出所差・P466/HQ収載差の根拠、HQ P427/P454/P466の独立原票・owner/claim・receipt/QA、B51通常レーンと個別原票、商業P386・tracker正本/custodian/公式照合日、Windows原票群1–11・CMD1020と群数差の一次根拠、既存7 jobの履歴・receipt・監査・独立照合・7日安定記録。

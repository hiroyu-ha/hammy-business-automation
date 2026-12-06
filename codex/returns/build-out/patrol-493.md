# 巡回493 — 巡回492後着3 refを含む6レーン照合

## 前回本文と開始先端

巡回492完了commit `95a7c0c60d6b786335489256d1e88c88b5ee4c25` をGit実体で確認した。parentは `7d7b2fa18ea0541f302706af8c3cbe1489f17d69`、subjectは `Aggregate patrol 492 lane returns`。同commitの `codex/returns/build-out/patrol-492.md` tree blobとcommit内容の再hashはともに `4db06c27ddb1546fc6948a1c7bc89e08c86ea790`。開始時 `git ls-remote` のBuild先端 `95a7c0c60d6b786335489256d1e88c88b5ee4c25` は巡回492の報告SHAと一致した。実測後にfetchし、identityを `LPアトリエハマ <lpatorieham@gmail.com>` に設定した。

## 部門6件の本文・parent・path/blob照合

指定6 refのcommit、parent、subject、変更path、commit tree上の本文blobを確認し、各blobをcommitのpath内容から再hashした。6件すべて一致し、author/committerはいずれも指定identityだった。追記型の返却本文は各commitで追加された差分本文全体を読んだ。

| lane | cutoff commit / parent | subject | path / blob (tree = 再hash) | 本文確認 |
|---|---|---|---|---|
| HQ | `1aff0abee4e3940390acefbbb2a7e808a4cefad2` / `0d1b0c77225febf3331c1b0c76f91d633fc81bd2` | `Record HQ patrol 499 verification` | `codex/returns/hq.md` / `f2151eec2e54d9a88b3318e09df83b169ffa6efa` | 巡回499。Build P491とのGit tuple照合を記録。P210・Clarify #4等の根拠は未取得のまま。 |
| 事業1–15 | `8ba1002196324aad37e4f9d24e7b3cce9e9f8b36` / `21615743790b73a48c57f4ba92f274ad215e2e76` | `Record patrol 509 HQ P466 follow-up` | `codex/returns/businesses-1-15.md` / `e8360121e7019fee42b1a8a562cbed70726e9db4` | 巡回509。HQ P466直接確認・記載差の説明原典は未確認と維持。 |
| 事業16–50 | `6d08ef94970674b13792ae958a192eb595bdb68a` / `9565c382ffbeecd0b029065050166f6ff33657d0` | `Record patrol 510 self-review` | `codex/returns/businesses-16-50.md` / `276cf50b36f6944350618a32a294a40405e59309` | 巡回510相当。P427/P454/P466の独立証跡、P509後続収載等は未確認。 |
| 事業51–100代替 | `80373933ec1d21543c0030053dff5a5bd94d2068` / `df1a4c90a0dc57dbbed14dad3af2fd6451f904a3` | `Record businesses 51–100 patrol 555 verification` | `codex/returns/businesses-51-100.md` / `21e4d709910a5ab7790c8a4d9d04b9be8c09e237` | 巡回555相当。代替laneであり、通常B51の証拠ではない。 |
| 商業 | `2b34698b8e2d62a65e2619deca99cc261ad0f363` / `5fefe595e5e99d9db9875acf559163396d85098a` | `Record patrol 500 reconciliation` | `codex/returns/commercial.md` / `86c85d8dea39724a7dcb4cce5d4a5881868c4f8d` | 巡回500。P386、正規tracker・custodian・公式照合日・業務一次原票は未検証。 |
| CORE | `43f8f36a98ef7f1e0104b13149ecbf17ab882d33` / `8f3486b44a79623fca12fecbc92bc493c301043e` | `Record patrol 522 evidence reconciliation` | `codex/returns/core.md` / `df03d416ee77584c23ec3dc2aef1840b0e67a059` | 巡回522。原票群1–11はNot retrieved、CMD1020はBLOCKED。「取得5群／未取得6群」差は未解決。 |

開始時 `git ls-remote` 実測はBuild `95a7c0c60d6b786335489256d1e88c88b5ee4c25`、HQ `1aff0abee4e3940390acefbbb2a7e808a4cefad2`、B1–15 `8ba1002196324aad37e4f9d24e7b3cce9e9f8b36`、B16–50 `6d08ef94970674b13792ae958a192eb595bdb68a`、B51代替 `80373933ec1d21543c0030053dff5a5bd94d2068`、商業 `2b34698b8e2d62a65e2619deca99cc261ad0f363`、CORE `43f8f36a98ef7f1e0104b13149ecbf17ab882d33`。巡回492で分離されていたHQ・B1–15・COREの3 refを本文まで照合し、この未検証区分を解消した。Git文書照合は独立業務原票・owner/claim・receipt/QAの確認を意味しない。

## 読了後のref再測定

読了後の `git ls-remote` 再測定ではBuildおよび6レーンすべて開始時と同じSHAで、追加前進は観測されなかった。

## 維持条件・未解決事項

STOP・HOLD50維持。対外送信なし。ChatGPT側定期jobの変更・新規作成・再有効化なし。判定変更・PASS格上げなし。P210 cutoff表不一致とClarify項目4は訂正原典がないため未解決のまま維持。P391/P390・P466/HQ記載差、独立業務原票・owner/claim・receipt/QA、B51通常lane、商業P386・tracker証跡、Windows原票群1–11・CMD1020、既存jobの履歴・監査・独立照合・7日安定記録は未取得または未確認。推測で補っていない。

**やりのこしたことは？** 今回指定の6レーン本文・Git tuple照合と巡回492後着3 refの本文照合に残りはない。前記の未取得・未解決事項の証拠確認は継続する。

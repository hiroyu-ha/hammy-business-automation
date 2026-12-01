# Windows原票回収キット
Sources: GitHub operations/windows-operator-pack.md (blob 9123175be6729ba9072c14ee97a1dd14d8a4828c), CORE master collation (Drive CORE_MASTER_INDEX_v34, v237, modified 2026-11-30 13:04 UTC), handover SHA d056517533b0d6d04561c6f731d6b8bea7be0214.
Confirmed: eight read-only collection scripts, a manifest template, and this operator guide cover the requested record groups. Scripts have not been run; no machine evidence is asserted.
Not retrieved: original paths and Windows evidence; owner-side Windows device and issuer sources are required.

## 運用手順
1. 現行owner/claimを正規記録で確認。原票は内部情報を含みうるため、出力先はアクセス制限された私有保存先または承認済み暗号化媒体。原票を公開repoへアップロードしない。
2. 管理者権限を追加せず、認められた権限だけで実行する。対象パス、自然2周期の境界、queue run IDは原票で確認し、推測しない。
3. 01-s01-deployment.ps1でS01配備rootの全ファイルをhashする。出力先はroot外。
4. 02-natural-cycles.ps1へstage0_runs.jsonlと、証跡がある自然2周期の開始・終了時刻を渡す。System/Application eventを読み取る。強制起動・再起動なし。
5. 03-queue-evidence.ps1へ同じrun由来のqueue、traceback、配備source、schemaの正確なパスを渡す。
6. 04-verifier-evidence.ps1でreceiver source/versionとissuer実行logを保全。05-cmd1020-local-hash.ps1で現地CMD1020 rev3をSHA256する。
7. 06-cmd2342-recompute.ps1では現行原本、issuer hash記録、issuerが定義した本文bytesを別々に渡す。本文境界は推測しない。
8. 07-diagnostic-inputs.ps1でverify issues、collection JSON、event/action evidenceを同一runまたはcycleごとに保全する。
9. 08-claim-fleet-mapping.ps1で正規claim/owner原票とFLEET実プロセス対応表を記録する。所有者や対応関係を推定しない。
10. CSVと各json manifestに取得UTC時刻、run/cycle、ファイルSHA256、サイズを記録。不一致や権限拒否、原票なしはNot retrievedのまま返す。
11. 返却は取得可否、日時、cycle/run、hash照合結果と参照だけ。顧客値、個人情報、queue本文、認証情報を公開repoへ書かない。

これらは対象の読み取り・コピー・ハッシュのみを意図する。実機変更、強制実行、サービス再起動、送信、応募、投稿、納品、定期job変更は行わない。出力destinationへのファイル作成だけを行う。

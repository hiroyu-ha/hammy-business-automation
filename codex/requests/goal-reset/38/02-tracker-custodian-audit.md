# goal-reset/38 — 正規tracker custodian・照合audit担当向け請求票

状態：リポジトリ内の送信前ドラフト。未送信。正規tracker custodian、ACL管理者、公式date-field/audit管理者の実名・連絡先は未取得。複数役割なら該当箇所ごとに回答する。

## ゴールとの関係

HAMMY-MONEY-001：対象事業1件で証跡付き実入金をまず月5万円、将来は事業単体で月20万円、本人労力10〜15%。この請求は進行中案件の有無・件数を正規tracker上で再現できる状態にするもの。目標達成、売上、入金、公式最新照合日のいずれも、原典を確認するまでは認定しない。

## 宛先と請求内容

正規trackerの登録・custodian/ACL管理者、および公式照合日field定義・audit logの管理者。既知候補表が正規trackerかどうかは未確認。候補表名、modified時刻、一般的な更新日時だけでは正本・公式照合日と認定しない。

## 照会文案（送信しない）

> 商業実行の正規trackerと、進行中案件数・公式最新照合日を再現できる原典を特定するため、read-onlyで次のstatus-only情報を確認してください。既知候補が正規trackerか、異なる場合は正規のsystem-of-recordの種別を回答してください。管理者の役割、ACL上の確認可能範囲、対象scope、状態fieldと各値の定義、重複・除外ルール、公式の照合日field ID/定義/timezone、当該scopeの最新完了reconciliation eventの識別子・event時刻・recorded時刻・actor role・outcomeを返してください。対象スナップショットの時点（JST）、全対象件数、原典の「進行中」状態に該当する件数、終了・保留・未分類件数も集計で示し、母数と区分合計を照合してください。案件行、顧客・事業名、取引ID、金額、個人情報、非公開URL、認証情報、原票bytesは返さないでください。正規性・権限・field semantics・最新eventを確定できない場合は、未取得と不足している権限または原票の種別を記してください。外部送信・販売・応募・投稿・納品は依頼していません。

## 返却様式（集計・識別情報のみ）

```text
正規tracker：既知候補／別のsystem-of-record／未取得
確認者の役割：登録管理者／custodian・ACL管理者／field管理者／audit管理者／未取得
ACL上の確認可能範囲：値／未取得
対象scope・重複/除外ルール：値／未取得
状態field名・「進行中」の定義：値／未取得
スナップショット時点（JST）：YYYY-MM-DD HH:MM／未取得
対象母数：__件／未取得
進行中：__件／未取得
終了・非進行：__件／未取得
保留：__件／未取得
未分類・判定不能：__件／未取得
母数との照合：一致／差分__件／未取得
公式照合日field ID・定義・timezone：値／未取得
最新完了reconciliation event ID：値／未取得
event時刻（原典timezone）／recorded時刻／actor role／outcome：値／未取得
本部が再現できる証跡locator：承認済みread-onlyの非公開経路／未取得
不足している権限・原票：値／未取得
```

## 受領後の確認ゲート

- 正規性は登録台帳・system-of-record根拠で、custody/ACLは責任・権限台帳で確認する。閲覧権限だけで現担当claimを推定しない。
- 公式最新照合日は、明示されたfield semantics/timezoneと同一scopeの最新完了eventを使って再現する。ファイル更新時刻・画面の最終更新表示を代用しない。
- snapshot時点、対象scope、状態定義、重複・除外、母数と区分合計が揃うまで進行中案件数を確定しない。
- 本部は承認済みread-only経路で同じ範囲の集計・eventを独立再現する。根拠不足や差分は未取得/未解決のままとする。
- 案件行や取引値などの機微情報を公開repoに複写しない。

現時点の状態：請求文案と返却項目は準備済み。正規tracker、custodian/ACL、公式date field、最新audit event、進行中件数、実宛先は未取得。公式最新照合日は未取得のまま。

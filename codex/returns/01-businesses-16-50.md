# 返却 1–3: Businesses 16–50
ブランチ: codex/clarify-unknowns
照合元のGitHub先端SHA: 8eed7044abd0752c38e08021fc1eacc5970c913e
作成コミットSHAはGitHubの返却結果を参照。Contents APIは作成後にSHAを返すため、同一コミット内に自己SHAを格納できない。
設定: Luna / low / standardを選択するUIが表示されず、選択・変更できなかった。モデル名は申告しない。

## 1. 事業35・44
**確認:** Drive「20261130_0216_COMMON_MASTER_INDEX_v79_openrange.md」（version 2、modified 2026-11-29 17:44 UTC）本文を直接取得。GitHub先端SHA上のmanifest/collation-details-20261201.mdも参照。
**確認できたこと:** v79本文に35/44の個別記載は見当たらない。今回、正規受付の原票・注文記録を取得できず、入出力と現在claimは未確認。
**未取得:** 35・44それぞれの正規受付/注文原票、現行入出力仕様、owner/claim記録。正規受付システムを特定して現物を取得できていない。

## 2. 事業41・45
**確認:** Drive v79本文を直接取得。GitHub collation-detailsはv17とv79の差を記録。
**確認できたこと:** v79で41/45の個別状態更新を確認できない。GitHub記録ではv17（2026-11-26）に研究成果と条件付き不採用、v79には記載なし。これは終了・対象外・移管の証明にならない。状態UNKNOWN。
**未取得:** v17該当行の原本と現行状態を示す事業台帳/移管先記録。

## 3. 事業20
**確認:** Drive v79本文を直接取得。GitHub collation-detailsも参照。
**確認できたこと:** v79は本番シートを読取のみとし隔離QAでgrid/appendを検収。appendCellsは満杯gridを伸ばす一方、grid外updateCellsは失敗したと報告。ただし本番追記コード・current owner・claimは確認できない。QAを本番へ外挿しない。
**未取得:** 本番追記実装（append API/事前grid拡張/上限強制）、owner/claimの現行原票。本番コード保管先と事業20の正規claim台帳が必要。

## 未取得リスト
- 35/44: 正規受付の入出力、current claim/owner。必要: 受付システム/注文原票とclaim台帳。
- 41/45: 終了/対象外/移管の状態。必要: v17原本、現行事業台帳・移管記録。
- 20: 本番追記方式、owner、claim。必要: 本番追記コードと現行claim記録.
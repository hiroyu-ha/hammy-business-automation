# 返却 4–6: 履歴・定期ジョブ・CMD1020
ブランチ: codex/clarify-unknowns
照合元GitHub先端SHA: 8eed7044abd0752c38e08021fc1eacc5970c913e
作成コミットSHAはGitHubの返却結果を参照（同じcommit内に自己SHAは埋込不可）。
設定: Luna / low / standardを選択するUIは表示されず変更できなかった。モデル名は申告しない。

## 4. hama-skills-md 固定版履歴
**確認:** GitHub先端SHA上のmanifest/sources.md、manifest/fixed-tree-diff.md。そこに記載のcommitは39ac71adc6b5484df50b4f205ae820ad1e56c791、58717a20c94235bdff51efde7e434a5c4318f4ec、4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3。
**確認できたこと:** GitHub branches APIで `aibf-handoff-20261127` のtipが4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3と確認できた。よって指定履歴を持つbranch名はこれで、4f72babがそのbranchの先端。別branch `aibf-audit-20261130` のtipは9d8c44308c0799571e99b783997457dfb8840329であり、別枝に後続作業があるがhandoff branchのtipは更新されていない。
**未取得:** なし（確認対象のbranch/tipはbranches APIで読取済み）。

## 5. 既存7定期ジョブ
**確認:** Drive v79（version 2、modified 2026-11-29 17:44 UTC）本文。11/30 02:16 JST peek記録は全7件enabled=true。GitHub collation-detailsはHQ v42末尾12/1 22時記録として6有効・集中1終了。今回のautomation peekはFound 25 automationsのみで、個別レコードを返さなかった。
**確認できた当時のID・予定:**
- 16–50: 6b05b6f47cb88191b5a3e4d7b7536156、次回03:05 JST。
- 51–100: 6b05b6cd1e708191a9afb52a252cdfbe、次回03:09:49 JST。
- 11月集中・資産開発: 6b0637c0d84c81918b39426079e2bdbe、次回03:00。
- CORE恒久改善: 6b0613a89ce081918c5eafe9357893c6、次回09:30。
- スキル商品販売改善: Automation_ef584e3760788191bc70294b263500b4、次回03:00。
- 単発案件応募・納品: 6b05ba93e590819189c44d2e0b766710、次回03:00。
- 15事業収益化: 6b05900f418481918dd2d08bec65ef5a、次回02:45。
**照合:** 11/30 02:16の7有効と12/1 22時の6有効・集中終了の間に状態変化が報告されるが、正確な変更時刻・理由は未取得。周期表現と各jobの最新run結果も網羅できていない。今回、作成/再有効化/変更なし。
**未取得:** job systemの現在状態、全件周期・最新結果、6有効への移行記録。必要: 管理画面/APIの個別7件履歴。

## 6. CMD1020
**確認:** Drive CORE_MASTER_INDEX_v34（version 237、modified 2026-11-30 13:04 UTC）の本文とGitHub collation-detailsのHQ末尾。
**確認できたこと:** CORE記録は4部門ACKをBLOCKED、短縮hash一致4/4とする。HQ末尾は2026-11-28のBLOCKED一件の後に状態更新は無いと明記。到達可能な原票にも後続更新を発見できず、解除/適用済みとはしない。
**未取得:** 参照外の保存先を含む全ACK履歴の完全検索。必要: 正規発行元と各部門ACK保管先の横断検索。

## 未取得リスト
- 4: branch名と4f72babがtipか。必要: private repo全branch/tip。
- 5: 現在の状態、周期、最新結果、変更理由。必要: automation個別履歴。
- 6: 到達可能なHQ/CORE範囲では更新なし。全ACK保管先の横断権限が必要.
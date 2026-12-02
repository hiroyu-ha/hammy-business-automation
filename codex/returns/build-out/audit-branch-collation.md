# hama-skills-md 監査ブランチ外側パス照合

## 対象と方法

- 取得日時: 2026-12-02 19:17 JST（UTC 10:17）。GitHubから各指定commitをfetchし、`git ls-tree -r` で相対パス・mode・object type・blob SHAを列挙して照合した。ファイル本文は開かず、公開記録にはパス・SHA・状態だけを記す。
- 監査対象: `hiroyu-ha/hama-skills-md` の `aibf-audit-20261130@9d8c44308c0799571e99b783997457dfb8840329`。
- 比較元: 基準commit `39ac71adc6b5484df50b4f205ae820ad1e56c791`、`aibf-handoff-20261127@4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3`。
- 比較対象は `handoffs/` で始まらない全ファイルパス。三つのツリーに同じ206パスがあり、パスの存在・mode・type・blob SHAはすべて三者一致。相違、片側のみ存在は0件。

## handoffs/件数に関する照合メモ

当初共有された「基準の64ファイルとhandoffs/ツリー全体が一致」という説明について、全ツリーを実測したところ、基準commitは64パス、監査branchは84パス、handoff branchは66パスだった。基準64パスは監査branchにすべて同一mode/type/blob SHAで存在するが、監査branchには基準にないhandoffs/パスが20件あり、handoff branchには基準にないhandoffs/パスが2件ある。よって「共通する基準64件の一致」は確認できたが、「handoffs/ツリー全体の完全一致」はこの実測とは一致しない。内側の追加パス名・SHAは本依頼の外側比較では列挙しない。

## handoffs/外側の全パス・SHA照合

状態は各行について監査branch・基準commit・handoff branchの三者比較を示す。mode/typeはいずれも一致。

| 状態 | パス | 監査 branch blob SHA | 基準 blob SHA | handoff branch blob SHA |
|---|---|---|---|---|
| 一致 | `000_INDEX_このフォルダの使い方.txt` | `a6d1736925dc6aabf911ba21d7566b414bab1467` | `a6d1736925dc6aabf911ba21d7566b414bab1467` | `a6d1736925dc6aabf911ba21d7566b414bab1467` |
| 一致 | `00_作業ルール/00_この案件の地図_ひな形.md` | `4d760d08c8014479e7c2fc11c9f6814b8ffe1556` | `4d760d08c8014479e7c2fc11c9f6814b8ffe1556` | `4d760d08c8014479e7c2fc11c9f6814b8ffe1556` |
| 一致 | `00_作業ルール/20260728_経営コンサル向けスキル地図_提案.md` | `554ad6cf912a3c506b17fffd3928e671b982e8c9` | `554ad6cf912a3c506b17fffd3928e671b982e8c9` | `554ad6cf912a3c506b17fffd3928e671b982e8c9` |
| 一致 | `00_作業ルール/MD点検/MD点検_20260831.md` | `a8d5e746ab89030ee664608469c4e0192f84920d` | `a8d5e746ab89030ee664608469c4e0192f84920d` | `a8d5e746ab89030ee664608469c4e0192f84920d` |
| 一致 | `00_作業ルール/MD点検/MD点検_20260901.md` | `84449985dc1fe787cae64dea9c7828cbcc06cf2a` | `84449985dc1fe787cae64dea9c7828cbcc06cf2a` | `84449985dc1fe787cae64dea9c7828cbcc06cf2a` |
| 一致 | `00_作業ルール/MD点検/点検台帳.md` | `87f8667f9000cd4d7602670a2e2d2a455cb591d8` | `87f8667f9000cd4d7602670a2e2d2a455cb591d8` | `87f8667f9000cd4d7602670a2e2d2a455cb591d8` |
| 一致 | `00_作業ルール/【フォルダ整理ルール】.txt` | `415b161ba1a9d8c30775287ffcdc86627c911c5f` | `415b161ba1a9d8c30775287ffcdc86627c911c5f` | `415b161ba1a9d8c30775287ffcdc86627c911c5f` |
| 一致 | `00_作業ルール/サブエージェント運用ルール.md` | `5c8c048acdd37a6080c31ba231ac80bcb1c31809` | `5c8c048acdd37a6080c31ba231ac80bcb1c31809` | `5c8c048acdd37a6080c31ba231ac80bcb1c31809` |
| 一致 | `00_作業ルール/スキルカタログ.md` | `f97aef12828d54aea04545f02413d4abc4230704` | `f97aef12828d54aea04545f02413d4abc4230704` | `f97aef12828d54aea04545f02413d4abc4230704` |
| 一致 | `00_作業ルール/セッション履歴をリポジトリ化する手順.md` | `6ba36741af071d80a1b09f24aa45ef45bec81d2c` | `6ba36741af071d80a1b09f24aa45ef45bec81d2c` | `6ba36741af071d80a1b09f24aa45ef45bec81d2c` |
| 一致 | `00_作業ルール/セッション運用とMDの型.md` | `a438c33691cdb45382ebd842fc19503a3d0258aa` | `a438c33691cdb45382ebd842fc19503a3d0258aa` | `a438c33691cdb45382ebd842fc19503a3d0258aa` |
| 一致 | `00_作業ルール/作業スタイル_汎用ガイド.md` | `31b867559afe01a57a6cb0aace21b30d3071a1ea` | `31b867559afe01a57a6cb0aace21b30d3071a1ea` | `31b867559afe01a57a6cb0aace21b30d3071a1ea` |
| 一致 | `00_作業ルール/常駐スキル.txt` | `3dcae0dcaefeaea28e0e9adbe0d242cf62dba21b` | `3dcae0dcaefeaea28e0e9adbe0d242cf62dba21b` | `3dcae0dcaefeaea28e0e9adbe0d242cf62dba21b` |
| 一致 | `02_ガイド/やさしいスライドの型_完全再現ガイド.md` | `3dc9c757fb1472b0913e6d1ffe18b8e7612410bf` | `3dc9c757fb1472b0913e6d1ffe18b8e7612410bf` | `3dc9c757fb1472b0913e6d1ffe18b8e7612410bf` |
| 一致 | `02_ガイド/ヒアリング設計メソッド_MECE分解と図解_完全ガイド.md` | `0cdd1da28a8e2d5dc0209ea0cdcd4ca14e52703d` | `0cdd1da28a8e2d5dc0209ea0cdcd4ca14e52703d` | `0cdd1da28a8e2d5dc0209ea0cdcd4ca14e52703d` |
| 一致 | `02_ガイド/図解パーツ_完全ガイド.md` | `bef561af4e2448a95f642bc50107ca0bc525ee3a` | `bef561af4e2448a95f642bc50107ca0bc525ee3a` | `bef561af4e2448a95f642bc50107ca0bc525ee3a` |
| 一致 | `03_別方式_python/紺オレンジ_JSON投入プロンプト.md` | `511362b9de0c1962e507bbf4e856e381f9066143` | `511362b9de0c1962e507bbf4e856e381f9066143` | `511362b9de0c1962e507bbf4e856e381f9066143` |
| 一致 | `03_別方式_python/紺オレンジ_スライドデザイン仕様＆AI再現プロンプト.md` | `5f3db2e537a96f27cd91e5b615bdf6167683c0eb` | `5f3db2e537a96f27cd91e5b615bdf6167683c0eb` | `5f3db2e537a96f27cd91e5b615bdf6167683c0eb` |
| 一致 | `04_PMスキルセット/PM業務フロー_役割と成果物閘門.md` | `173ab7cbf816b5f17698b8c681ac397c58c72ff4` | `173ab7cbf816b5f17698b8c681ac397c58c72ff4` | `173ab7cbf816b5f17698b8c681ac397c58c72ff4` |
| 一致 | `04_PMスキルセット/SKILL.md` | `2c9120d1fe5a34b669d781a71543f8096f5a3d45` | `2c9120d1fe5a34b669d781a71543f8096f5a3d45` | `2c9120d1fe5a34b669d781a71543f8096f5a3d45` |
| 一致 | `05_カテゴリ別AIインパクト書き方/SKILL.md` | `5025da6ffb5c99742c6aba7fe2f33b0a7852b836` | `5025da6ffb5c99742c6aba7fe2f33b0a7852b836` | `5025da6ffb5c99742c6aba7fe2f33b0a7852b836` |
| 一致 | `07_Humanizer_AI臭除去/退役_移行先.md` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` |
| 一致 | `08_Humanizer_分析寄り_3層構造/退役_移行先.md` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` | `e3fe92c2fc145e421ab21131e1b1aa1ce2c5ab30` |
| 一致 | `09_投影デック_聞き手視点リライト/SKILL.md` | `5e2ca6335deec00d9949aa7c95eed323484309bc` | `5e2ca6335deec00d9949aa7c95eed323484309bc` | `5e2ca6335deec00d9949aa7c95eed323484309bc` |
| 一致 | `10_投影デック_ページバイページ目視QA/SKILL.md` | `97b468e1a4194b7a219024e732fe22f73ba5c452` | `97b468e1a4194b7a219024e732fe22f73ba5c452` | `97b468e1a4194b7a219024e732fe22f73ba5c452` |
| 一致 | `11_投影デック_最強総点検/SKILL.md` | `f006a3688c5b758d109b22ea7eca174f8dcbe6e0` | `f006a3688c5b758d109b22ea7eca174f8dcbe6e0` | `f006a3688c5b758d109b22ea7eca174f8dcbe6e0` |
| 一致 | `11_投影デック_最強総点検/総点検ログ_テンプレート.md` | `6a1bd9a5a5b1da859e94664397032eed8d0f2e8b` | `6a1bd9a5a5b1da859e94664397032eed8d0f2e8b` | `6a1bd9a5a5b1da859e94664397032eed8d0f2e8b` |
| 一致 | `12_スライド作成ルーティング_デザイン常時PM任意/SKILL.md` | `07ef123dd2f277f567b71944f75bf52dd9951d4a` | `07ef123dd2f277f567b71944f75bf52dd9951d4a` | `07ef123dd2f277f567b71944f75bf52dd9951d4a` |
| 一致 | `14_投影デック_初見可読づくり_作り方統合/SKILL.md` | `69e2bc2d05711a0e92716c29855a10d9ea6907f0` | `69e2bc2d05711a0e92716c29855a10d9ea6907f0` | `69e2bc2d05711a0e92716c29855a10d9ea6907f0` |
| 一致 | `15_PM脳_Claude移管引継ぎ/PM-BRAIN.md` | `cc0e5a0e8a4444e1e4433fe060b2c26f5b3ff479` | `cc0e5a0e8a4444e1e4433fe060b2c26f5b3ff479` | `cc0e5a0e8a4444e1e4433fe060b2c26f5b3ff479` |
| 一致 | `15_PM脳_Claude移管引継ぎ/SKILL.md` | `4de6353bf72e4892061defc50f5ba48830016d99` | `4de6353bf72e4892061defc50f5ba48830016d99` | `4de6353bf72e4892061defc50f5ba48830016d99` |
| 一致 | `16_PM標準フロー閘門総点検/SKILL.md` | `c0f55c804cb3073f11a94fea67b7cac364a57fe8` | `c0f55c804cb3073f11a94fea67b7cac364a57fe8` | `c0f55c804cb3073f11a94fea67b7cac364a57fe8` |
| 一致 | `16_PM標準フロー閘門総点検/フロー閘門点検ログ_テンプレート.md` | `7bd83623c5caa4400e3cc10464f4adb1b85f5c68` | `7bd83623c5caa4400e3cc10464f4adb1b85f5c68` | `7bd83623c5caa4400e3cc10464f4adb1b85f5c68` |
| 一致 | `17_我に返る/SKILL.md` | `d680299df12bb26a276e05e61a31ad3cd3079cc5` | `d680299df12bb26a276e05e61a31ad3cd3079cc5` | `d680299df12bb26a276e05e61a31ad3cd3079cc5` |
| 一致 | `17_我に返る/我に返るログ_テンプレート.md` | `919f4c978361e2370ecfb4194bb8d515950b6593` | `919f4c978361e2370ecfb4194bb8d515950b6593` | `919f4c978361e2370ecfb4194bb8d515950b6593` |
| 一致 | `18_意思決定ファースト_資料設計/audit-decision-first-work/SKILL.md` | `3e0d431ced12da99806fcc6855008539ce6d0a27` | `3e0d431ced12da99806fcc6855008539ce6d0a27` | `3e0d431ced12da99806fcc6855008539ce6d0a27` |
| 一致 | `18_意思決定ファースト_資料設計/build-decision-first-decks/SKILL.md` | `4b13db0c055a0dc7763843fbe58add1c906bc56f` | `4b13db0c055a0dc7763843fbe58add1c906bc56f` | `4b13db0c055a0dc7763843fbe58add1c906bc56f` |
| 一致 | `18_意思決定ファースト_資料設計/frame-decision-first-work/SKILL.md` | `4b5acd02fb26388370928a70d925588836addcfa` | `4b5acd02fb26388370928a70d925588836addcfa` | `4b5acd02fb26388370928a70d925588836addcfa` |
| 一致 | `18_意思決定ファースト_資料設計/shape-business-storylines/SKILL.md` | `e92c81195b0e54b2f057ef4fb089dcda3a1b92a7` | `e92c81195b0e54b2f057ef4fb089dcda3a1b92a7` | `e92c81195b0e54b2f057ef4fb089dcda3a1b92a7` |
| 一致 | `20_経営者水準_財務モデリングExcel/SKILL.md` | `33a926a7ac2f63e7993c0f15ca13774fa870ce8d` | `33a926a7ac2f63e7993c0f15ca13774fa870ce8d` | `33a926a7ac2f63e7993c0f15ca13774fa870ce8d` |
| 一致 | `21_役員会1枚要約/SKILL.md` | `986acc4187407652fb4cdcfe53743976b592eb8a` | `986acc4187407652fb4cdcfe53743976b592eb8a` | `986acc4187407652fb4cdcfe53743976b592eb8a` |
| 一致 | `22_コンサル流デスクリサーチ/SKILL.md` | `0f73d83df0057d8e80ef0193f08ae7d7a0557c57` | `0f73d83df0057d8e80ef0193f08ae7d7a0557c57` | `0f73d83df0057d8e80ef0193f08ae7d7a0557c57` |
| 一致 | `23_コンサル流議事録/SKILL.md` | `804033b9afaa00c76c95bf0ec89579102abc9a57` | `804033b9afaa00c76c95bf0ec89579102abc9a57` | `804033b9afaa00c76c95bf0ec89579102abc9a57` |
| 一致 | `24_実務Slackの型_構造で読ませる/SKILL.md` | `e163fca1b292ed8301c9d708f4d0ca354bddb110` | `e163fca1b292ed8301c9d708f4d0ca354bddb110` | `e163fca1b292ed8301c9d708f4d0ca354bddb110` |
| 一致 | `24_経理スキル/SKILL.md` | `e45147abc32d1df68ca5b3e19c68ddba060a2993` | `e45147abc32d1df68ca5b3e19c68ddba060a2993` | `e45147abc32d1df68ca5b3e19c68ddba060a2993` |
| 一致 | `25_デック_突っ込まれない検品/SKILL.md` | `169b05571893094d99358790455209b873351c65` | `169b05571893094d99358790455209b873351c65` | `169b05571893094d99358790455209b873351c65` |
| 一致 | `25_モダン紺オレンジ_デックデザイン仕様/SKILL.md` | `491697c4546f5e99b704a46b4b8888184b96b28f` | `491697c4546f5e99b704a46b4b8888184b96b28f` | `491697c4546f5e99b704a46b4b8888184b96b28f` |
| 一致 | `26_打ち手変換_分析を提案に変える/SKILL.md` | `3b95bcb33298893b6e1f5a0227475e144b8d1936` | `3b95bcb33298893b6e1f5a0227475e144b8d1936` | `3b95bcb33298893b6e1f5a0227475e144b8d1936` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/00_起動と問い台帳.md` | `9f94b2f59ba4fccc9b2744b12b285f33b382a3d8` | `9f94b2f59ba4fccc9b2744b12b285f33b382a3d8` | `9f94b2f59ba4fccc9b2744b12b285f33b382a3d8` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E1_評価_根拠と整合.md` | `5561b257f2d162911f6cac2c5719d5394311b3db` | `5561b257f2d162911f6cac2c5719d5394311b3db` | `5561b257f2d162911f6cac2c5719d5394311b3db` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E1_評価_根拠と整合_v2.md` | `d60ac81ae7afda6d00d7ad500eafc9d2f003e0a3` | `d60ac81ae7afda6d00d7ad500eafc9d2f003e0a3` | `d60ac81ae7afda6d00d7ad500eafc9d2f003e0a3` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E1_評価_根拠と整合_v3.md` | `1eda964b6f7cc65ba10a8bacfb25c607a2326dce` | `1eda964b6f7cc65ba10a8bacfb25c607a2326dce` | `1eda964b6f7cc65ba10a8bacfb25c607a2326dce` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E2_評価_実資料への適用.md` | `dbbf39e02e7b83e237681e8ca99e8561f3a1c7f0` | `dbbf39e02e7b83e237681e8ca99e8561f3a1c7f0` | `dbbf39e02e7b83e237681e8ca99e8561f3a1c7f0` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E2_評価_実資料への適用_v2.md` | `5728f7e73f1ca6d45f11a2530cb3caca2b6dbece` | `5728f7e73f1ca6d45f11a2530cb3caca2b6dbece` | `5728f7e73f1ca6d45f11a2530cb3caca2b6dbece` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E2_評価_実資料への適用_v3.md` | `1b399c9776291b14207d9205d0c1d7cbcd9a9ad9` | `1b399c9776291b14207d9205d0c1d7cbcd9a9ad9` | `1b399c9776291b14207d9205d0c1d7cbcd9a9ad9` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E2_評価_実資料への適用_v4.md` | `c480887569b4dc3ee41a9fbce3a10c59b85967e5` | `c480887569b4dc3ee41a9fbce3a10c59b85967e5` | `c480887569b4dc3ee41a9fbce3a10c59b85967e5` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/E2_評価_実資料への適用_v4b.md` | `cefd358eaf003b0554cf146a896f3f41574f606e` | `cefd358eaf003b0554cf146a896f3f41574f606e` | `cefd358eaf003b0554cf146a896f3f41574f606e` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/R1_題とメッセージ.md` | `d00a5d3a8f03bb3d144dadd2976e35e2219b4b17` | `d00a5d3a8f03bb3d144dadd2976e35e2219b4b17` | `d00a5d3a8f03bb3d144dadd2976e35e2219b4b17` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/R2_本文の語彙.md` | `0e4d28025ca9a5073dfc454f5da2a22c87f14cfe` | `0e4d28025ca9a5073dfc454f5da2a22c87f14cfe` | `0e4d28025ca9a5073dfc454f5da2a22c87f14cfe` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/R3_確度と根拠の言い方.md` | `4a75658e9eeadf1499e9e8225d41d23318593f67` | `4a75658e9eeadf1499e9e8225d41d23318593f67` | `4a75658e9eeadf1499e9e8225d41d23318593f67` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/R4_読み手と場面.md` | `77d480924582c48af0ca1794e7fe785cb19b3762` | `77d480924582c48af0ca1794e7fe785cb19b3762` | `77d480924582c48af0ca1794e7fe785cb19b3762` |
| 一致 | `27_コンサル資料の言葉選び_調査_20261025/R5_表記とNG表現.md` | `922627e30de83e3a33a4d7fc4a581a97c222822a` | `922627e30de83e3a33a4d7fc4a581a97c222822a` | `922627e30de83e3a33a4d7fc4a581a97c222822a` |
| 一致 | `27_資料の完全理解_構成解説/SKILL.md` | `36797902c193f34121470a72c55734450f3c867d` | `36797902c193f34121470a72c55734450f3c867d` | `36797902c193f34121470a72c55734450f3c867d` |
| 一致 | `28_価値の明瞭さの梯子_到達段を決める/価値の明瞭さの梯子_考え方.md` | `711ffc608f2bcf24e05c020ae66dffd76bba351f` | `711ffc608f2bcf24e05c020ae66dffd76bba351f` | `711ffc608f2bcf24e05c020ae66dffd76bba351f` |
| 一致 | `29_デック対話設計_構成からページ3案まで/SKILL.md` | `dbe891c2fb438a9fbf7d5128634fe485d331b311` | `dbe891c2fb438a9fbf7d5128634fe485d331b311` | `dbe891c2fb438a9fbf7d5128634fe485d331b311` |
| 一致 | `30_分析設計書_ひな型/00_起動と問い台帳.md` | `c01214bbb47eb7f6f2b9ab2c1f9a03e3e4ee671d` | `c01214bbb47eb7f6f2b9ab2c1f9a03e3e4ee671d` | `c01214bbb47eb7f6f2b9ab2c1f9a03e3e4ee671d` |
| 一致 | `30_分析設計書_ひな型/01_表現の対訳表_案_20261025.md` | `0f1625bd5640493b091aea370043a86bdbb87565` | `0f1625bd5640493b091aea370043a86bdbb87565` | `0f1625bd5640493b091aea370043a86bdbb87565` |
| 一致 | `30_分析設計書_ひな型/SKILL.md` | `a8170bd79fd0acc2c9c79c0209fbaa15cca3eeea` | `a8170bd79fd0acc2c9c79c0209fbaa15cca3eeea` | `a8170bd79fd0acc2c9c79c0209fbaa15cca3eeea` |
| 一致 | `30_分析設計書_ひな型/references/出典と採用理由.md` | `4d83d5cd94781767208fafcf494191149c6da858` | `4d83d5cd94781767208fafcf494191149c6da858` | `4d83d5cd94781767208fafcf494191149c6da858` |
| 一致 | `30_分析設計書_ひな型/references/分析の種類別_追加項目.md` | `792c44668c2f33ab943ac2a402e0102633f2b0d2` | `792c44668c2f33ab943ac2a402e0102633f2b0d2` | `792c44668c2f33ab943ac2a402e0102633f2b0d2` |
| 一致 | `30_分析設計書_ひな型/references/分析設計書_ひな型.md` | `e8581109ed9a5dd86b74b774583dd40a507fa62a` | `e8581109ed9a5dd86b74b774583dd40a507fa62a` | `e8581109ed9a5dd86b74b774583dd40a507fa62a` |
| 一致 | `30_分析設計書_ひな型/references/品質ゲートと採点基準.md` | `9ec99791380fc72146debaec754b04d185629bd1` | `9ec99791380fc72146debaec754b04d185629bd1` | `9ec99791380fc72146debaec754b04d185629bd1` |
| 一致 | `31_スライドデザインの型_調査_20261026/00_評価_r1_65点.md` | `e9f07c819f0658d720bc051934ebfea6d42c9f73` | `e9f07c819f0658d720bc051934ebfea6d42c9f73` | `e9f07c819f0658d720bc051934ebfea6d42c9f73` |
| 一致 | `31_スライドデザインの型_調査_20261026/00_評価_r2_66点.md` | `a469ac6647f96b702d1fe50a5ab0fff6af5f50ec` | `a469ac6647f96b702d1fe50a5ab0fff6af5f50ec` | `a469ac6647f96b702d1fe50a5ab0fff6af5f50ec` |
| 一致 | `31_スライドデザインの型_調査_20261026/00_評価_r3_82点.md` | `4fea66312f13a5a3a65e01dddc1f0c74c55d88c0` | `4fea66312f13a5a3a65e01dddc1f0c74c55d88c0` | `4fea66312f13a5a3a65e01dddc1f0c74c55d88c0` |
| 一致 | `31_スライドデザインの型_調査_20261026/00_評価_r4_85点.md` | `e2e2d569bd943f2f901596d0bf5001e6a90dc104` | `e2e2d569bd943f2f901596d0bf5001e6a90dc104` | `e2e2d569bd943f2f901596d0bf5001e6a90dc104` |
| 一致 | `31_スライドデザインの型_調査_20261026/reports/きれいなスライドの型と作り方.md` | `5e59a79e8af892a87b205b45e63f35effb8ef911` | `5e59a79e8af892a87b205b45e63f35effb8ef911` | `5e59a79e8af892a87b205b45e63f35effb8ef911` |
| 一致 | `31_スライドデザインの型_調査_20261026/reports/きれいなスライドの型と作り方_別紙_論点の選択肢.md` | `1195163f7e552ddbf718cb9eb0e45ca87ff7405b` | `1195163f7e552ddbf718cb9eb0e45ca87ff7405b` | `1195163f7e552ddbf718cb9eb0e45ca87ff7405b` |
| 一致 | `31_スライドデザインの型_調査_20261026/research_notes/きれいなスライドの型と作り方/01_骨格と型.md` | `a033356b7d56be26f66e5788653ec71cca17b877` | `a033356b7d56be26f66e5788653ec71cca17b877` | `a033356b7d56be26f66e5788653ec71cca17b877` |
| 一致 | `31_スライドデザインの型_調査_20261026/research_notes/きれいなスライドの型と作り方/02_文字の組み方と字数.md` | `5d16387ec82074e9edff6bded720017b867f6477` | `5d16387ec82074e9edff6bded720017b867f6477` | `5d16387ec82074e9edff6bded720017b867f6477` |
| 一致 | `31_スライドデザインの型_調査_20261026/research_notes/きれいなスライドの型と作り方/03_色.md` | `5d7ed22e1e4938e2c2b5006eebfa06ffab0fe8e2` | `5d7ed22e1e4938e2c2b5006eebfa06ffab0fe8e2` | `5d7ed22e1e4938e2c2b5006eebfa06ffab0fe8e2` |
| 一致 | `31_スライドデザインの型_調査_20261026/research_notes/きれいなスライドの型と作り方/04_図形と配置.md` | `ad4f0ed6a3aa7b944a004a74be8451efe82d7f31` | `ad4f0ed6a3aa7b944a004a74be8451efe82d7f31` | `ad4f0ed6a3aa7b944a004a74be8451efe82d7f31` |
| 一致 | `31_スライドデザインの型_調査_20261026/research_notes/きれいなスライドの型と作り方/05_作り方とツール設定.md` | `dd3d66682bba0321f2c25dcb7dd113487e53396d` | `dd3d66682bba0321f2c25dcb7dd113487e53396d` | `dd3d66682bba0321f2c25dcb7dd113487e53396d` |
| 一致 | `31_資料の見せ方_順序・強調・タイムライン/SKILL.md` | `9d029e35d618f089a5da209c4bf240e495ee9454` | `9d029e35d618f089a5da209c4bf240e495ee9454` | `9d029e35d618f089a5da209c4bf240e495ee9454` |
| 一致 | `32_好みのデザイン_JOM試作4案_20261028/SKILL.md` | `381ac67daae4a53bd0a59c3e1422dc31992aee0a` | `381ac67daae4a53bd0a59c3e1422dc31992aee0a` | `381ac67daae4a53bd0a59c3e1422dc31992aee0a` |
| 一致 | `32_好みのデザイン_JOM試作4案_20261028/jom_trial_A_flow.png` | `9d3311360578759cdcb288e817cff0876c24ba89` | `9d3311360578759cdcb288e817cff0876c24ba89` | `9d3311360578759cdcb288e817cff0876c24ba89` |
| 一致 | `32_好みのデザイン_JOM試作4案_20261028/jom_trial_B_timeline.png` | `637a88f405ab8e6e64f5a0ec3a7f27371d7d2ef7` | `637a88f405ab8e6e64f5a0ec3a7f27371d7d2ef7` | `637a88f405ab8e6e64f5a0ec3a7f27371d7d2ef7` |
| 一致 | `32_好みのデザイン_JOM試作4案_20261028/jom_trial_C_cards.png` | `b94d9aa0596f7480301bfcb4371e78785334a557` | `b94d9aa0596f7480301bfcb4371e78785334a557` | `b94d9aa0596f7480301bfcb4371e78785334a557` |
| 一致 | `32_好みのデザイン_JOM試作4案_20261028/jom_trial_D_table.png` | `7c8007065305a22b52b07508280771574a2a975c` | `7c8007065305a22b52b07508280771574a2a975c` | `7c8007065305a22b52b07508280771574a2a975c` |
| 一致 | `33_SBN現在地1枚_完全再現_20261028/SKILL.md` | `be9ca7d6cab77094c663df078f3cc351662953f8` | `be9ca7d6cab77094c663df078f3cc351662953f8` | `be9ca7d6cab77094c663df078f3cc351662953f8` |
| 一致 | `33_SBN現在地1枚_完全再現_20261028/build_one.py` | `6e2ee331810abb21e482ffa51fcda7ee8d6247c8` | `6e2ee331810abb21e482ffa51fcda7ee8d6247c8` | `6e2ee331810abb21e482ffa51fcda7ee8d6247c8` |
| 一致 | `33_SBN現在地1枚_完全再現_20261028/sbn_onepage_20261028.png` | `1b8ef57220d2b7e0a9a156ddef9312d132f50ee1` | `1b8ef57220d2b7e0a9a156ddef9312d132f50ee1` | `1b8ef57220d2b7e0a9a156ddef9312d132f50ee1` |
| 一致 | `AGENTS.md` | `9dcc17f2816f9103cf9a5412cfb4385d363a06bb` | `9dcc17f2816f9103cf9a5412cfb4385d363a06bb` | `9dcc17f2816f9103cf9a5412cfb4385d363a06bb` |
| 一致 | `CLAUDE.md` | `e1c6ba1049521c3b95a26e3aa36fd39549fed020` | `e1c6ba1049521c3b95a26e3aa36fd39549fed020` | `e1c6ba1049521c3b95a26e3aa36fd39549fed020` |
| 一致 | `Codex成果最大化_運用設計_20261027.md` | `0d79278cbd799a462dba3e9d28b9474b643d7b01` | `0d79278cbd799a462dba3e9d28b9474b643d7b01` | `0d79278cbd799a462dba3e9d28b9474b643d7b01` |
| 一致 | `GitHub_repo・Projects立ち上げ_完全手順スキル.md` | `762a4f41d27a316625e714b1d07f7c2e5bdcd0bf` | `762a4f41d27a316625e714b1d07f7c2e5bdcd0bf` | `762a4f41d27a316625e714b1d07f7c2e5bdcd0bf` |
| 一致 | `MUSE_CUSTOM_SKILLS/README.md` | `eabeba9cae813f021c9100e1fcd05a39e5f05f63` | `eabeba9cae813f021c9100e1fcd05a39e5f05f63` | `eabeba9cae813f021c9100e1fcd05a39e5f05f63` |
| 一致 | `MUSE_CUSTOM_SKILLS/autonomous_thinking_loop/SKILL.md` | `272899fca8801a876d7c95ce1fa7a9bb5901e6ac` | `272899fca8801a876d7c95ce1fa7a9bb5901e6ac` | `272899fca8801a876d7c95ce1fa7a9bb5901e6ac` |
| 一致 | `MUSE_CUSTOM_SKILLS/codex_orchestration_max/SKILL.md` | `5368e7fe2953f9776329d91b07f4b37e19fb267c` | `5368e7fe2953f9776329d91b07f4b37e19fb267c` | `5368e7fe2953f9776329d91b07f4b37e19fb267c` |
| 一致 | `MUSE_CUSTOM_SKILLS/codex_orchestration_max/TEMPLATE.md` | `accd981b404c6b2f94ff04127509cbe08d444cc9` | `accd981b404c6b2f94ff04127509cbe08d444cc9` | `accd981b404c6b2f94ff04127509cbe08d444cc9` |
| 一致 | `MUSE_CUSTOM_SKILLS/concise_japanese_writing/SKILL.md` | `0c3cb759489626a47c8ae307230d90a1aa283761` | `0c3cb759489626a47c8ae307230d90a1aa283761` | `0c3cb759489626a47c8ae307230d90a1aa283761` |
| 一致 | `MUSE_CUSTOM_SKILLS/consulting_playbook/SKILL.md` | `2a94571fc6a285706e2f7286ec47dea4f4bae0c7` | `2a94571fc6a285706e2f7286ec47dea4f4bae0c7` | `2a94571fc6a285706e2f7286ec47dea4f4bae0c7` |
| 一致 | `MUSE_CUSTOM_SKILLS/deck_emphasis_timeline/SKILL.md` | `7fcc0b317c8e143d710af8023fc9416d2eede2a7` | `7fcc0b317c8e143d710af8023fc9416d2eede2a7` | `7fcc0b317c8e143d710af8023fc9416d2eede2a7` |
| 一致 | `MUSE_CUSTOM_SKILLS/deck_emphasis_timeline/skill.yaml` | `a0277e1f07be76d078bdf324aadee97d23e00a47` | `a0277e1f07be76d078bdf324aadee97d23e00a47` | `a0277e1f07be76d078bdf324aadee97d23e00a47` |
| 一致 | `MUSE_CUSTOM_SKILLS/delegate_execution_reality_check/SKILL.md` | `e73548fcc3928c25bd20067c070bf140303afa11` | `e73548fcc3928c25bd20067c070bf140303afa11` | `e73548fcc3928c25bd20067c070bf140303afa11` |
| 一致 | `MUSE_CUSTOM_SKILLS/delegate_execution_reality_check/skill.yaml` | `e8a5cfb1b14da8cf8459464de8fd8ba0e67b92a4` | `e8a5cfb1b14da8cf8459464de8fd8ba0e67b92a4` | `e8a5cfb1b14da8cf8459464de8fd8ba0e67b92a4` |
| 一致 | `MUSE_CUSTOM_SKILLS/document_total_audit/SKILL.md` | `fc48897d6de76eed3bfe54ec5883b5894b0771db` | `fc48897d6de76eed3bfe54ec5883b5894b0771db` | `fc48897d6de76eed3bfe54ec5883b5894b0771db` |
| 一致 | `MUSE_CUSTOM_SKILLS/draft_consistency_check/SKILL.md` | `5208c46b58a90621fdf04cd009febf5fb83fd8fd` | `5208c46b58a90621fdf04cd009febf5fb83fd8fd` | `5208c46b58a90621fdf04cd009febf5fb83fd8fd` |
| 一致 | `MUSE_CUSTOM_SKILLS/draft_consistency_check/skill.yaml` | `203517ce177343c204e97999328d181c3b6a3614` | `203517ce177343c204e97999328d181c3b6a3614` | `203517ce177343c204e97999328d181c3b6a3614` |
| 一致 | `MUSE_CUSTOM_SKILLS/execution_evidence_counts/SKILL.md` | `427b12916102c5663d1b87a27b85b3029688f894` | `427b12916102c5663d1b87a27b85b3029688f894` | `427b12916102c5663d1b87a27b85b3029688f894` |
| 一致 | `MUSE_CUSTOM_SKILLS/execution_evidence_counts/skill.yaml` | `cb038f7a21b6e672ca40d624b90367b7d43bae14` | `cb038f7a21b6e672ca40d624b90367b7d43bae14` | `cb038f7a21b6e672ca40d624b90367b7d43bae14` |
| 一致 | `MUSE_CUSTOM_SKILLS/fix_propagation_sweep/SKILL.md` | `d7474aecfc7827726a8ac17324a81d6856778361` | `d7474aecfc7827726a8ac17324a81d6856778361` | `d7474aecfc7827726a8ac17324a81d6856778361` |
| 一致 | `MUSE_CUSTOM_SKILLS/fix_propagation_sweep/skill.yaml` | `eb1f06d8607d7bbd193398700c09b827f94ddddd` | `eb1f06d8607d7bbd193398700c09b827f94ddddd` | `eb1f06d8607d7bbd193398700c09b827f94ddddd` |
| 一致 | `MUSE_CUSTOM_SKILLS/governing_premise_check/SKILL.md` | `b19e69fcb527b173a4ac45823ea50fbc0b05d4d0` | `b19e69fcb527b173a4ac45823ea50fbc0b05d4d0` | `b19e69fcb527b173a4ac45823ea50fbc0b05d4d0` |
| 一致 | `MUSE_CUSTOM_SKILLS/governing_premise_check/skill.yaml` | `d5b4b953600e4a2fc1fe42d372bbd8cc655d4281` | `d5b4b953600e4a2fc1fe42d372bbd8cc655d4281` | `d5b4b953600e4a2fc1fe42d372bbd8cc655d4281` |
| 一致 | `MUSE_CUSTOM_SKILLS/in_chat_login_handover/SKILL.md` | `015cf57b2dbad3c60d359b81ba118e8fa981a91a` | `015cf57b2dbad3c60d359b81ba118e8fa981a91a` | `015cf57b2dbad3c60d359b81ba118e8fa981a91a` |
| 一致 | `MUSE_CUSTOM_SKILLS/in_chat_login_handover/skill.yaml` | `eae0bb01bec94c5d3fa354a5d9159cd35e99a09b` | `eae0bb01bec94c5d3fa354a5d9159cd35e99a09b` | `eae0bb01bec94c5d3fa354a5d9159cd35e99a09b` |
| 一致 | `MUSE_CUSTOM_SKILLS/key_message_style/SKILL.md` | `97cf27ba37d72bca8e9e1d3446aeb3326dfe7cc2` | `97cf27ba37d72bca8e9e1d3446aeb3326dfe7cc2` | `97cf27ba37d72bca8e9e1d3446aeb3326dfe7cc2` |
| 一致 | `MUSE_CUSTOM_SKILLS/outbound_text_continuity_gate/SKILL.md` | `f118cb7fe3855932eb7ee56feffc9d93b4f2d198` | `f118cb7fe3855932eb7ee56feffc9d93b4f2d198` | `f118cb7fe3855932eb7ee56feffc9d93b4f2d198` |
| 一致 | `MUSE_CUSTOM_SKILLS/outbound_text_continuity_gate/skill.yaml` | `618d03f183ffb28af97737b665bbd7d725dfc2e6` | `618d03f183ffb28af97737b665bbd7d725dfc2e6` | `618d03f183ffb28af97737b665bbd7d725dfc2e6` |
| 一致 | `MUSE_CUSTOM_SKILLS/pre_interview_proposal/SKILL.md` | `abb4e4e5fb7ab59f4fb4ca4385600942f1292637` | `abb4e4e5fb7ab59f4fb4ca4385600942f1292637` | `abb4e4e5fb7ab59f4fb4ca4385600942f1292637` |
| 一致 | `MUSE_CUSTOM_SKILLS/process_decomposition/SKILL.md` | `8baec788b8c2dbf395b1b858081afd6177c8577f` | `8baec788b8c2dbf395b1b858081afd6177c8577f` | `8baec788b8c2dbf395b1b858081afd6177c8577f` |
| 一致 | `MUSE_CUSTOM_SKILLS/reply_receptacle_readiness_check/SKILL.md` | `8e9016b3538554f3bb3858321bad18d2bd174b97` | `8e9016b3538554f3bb3858321bad18d2bd174b97` | `8e9016b3538554f3bb3858321bad18d2bd174b97` |
| 一致 | `MUSE_CUSTOM_SKILLS/reply_receptacle_readiness_check/skill.yaml` | `f8057f990d116d2c4da0f5da0314ed2bf04ae606` | `f8057f990d116d2c4da0f5da0314ed2bf04ae606` | `f8057f990d116d2c4da0f5da0314ed2bf04ae606` |
| 一致 | `MUSE_CUSTOM_SKILLS/scheduled_automation_liveness_check/SKILL.md` | `dcb4f371fbbd88a38db5ed6a5e98b92be65c9e4e` | `dcb4f371fbbd88a38db5ed6a5e98b92be65c9e4e` | `dcb4f371fbbd88a38db5ed6a5e98b92be65c9e4e` |
| 一致 | `MUSE_CUSTOM_SKILLS/scheduled_automation_liveness_check/skill.yaml` | `b218c3dfec136cf3c50948a44972a873fd8733b8` | `b218c3dfec136cf3c50948a44972a873fd8733b8` | `b218c3dfec136cf3c50948a44972a873fd8733b8` |
| 一致 | `MUSE_CUSTOM_SKILLS/session_stop_transfer_guard/SKILL.md` | `640d520a2707180221b0019dfba9c7eb693672d2` | `640d520a2707180221b0019dfba9c7eb693672d2` | `640d520a2707180221b0019dfba9c7eb693672d2` |
| 一致 | `MUSE_CUSTOM_SKILLS/session_stop_transfer_guard/skill.yaml` | `f3d807cc92388c4a88133a083958e1ba712eb68b` | `f3d807cc92388c4a88133a083958e1ba712eb68b` | `f3d807cc92388c4a88133a083958e1ba712eb68b` |
| 一致 | `MUSE_CUSTOM_SKILLS/source_exact_name_transfer/SKILL.md` | `1ca0c62ee8d4dc363efb19ec7c6948ec1cb53cf8` | `1ca0c62ee8d4dc363efb19ec7c6948ec1cb53cf8` | `1ca0c62ee8d4dc363efb19ec7c6948ec1cb53cf8` |
| 一致 | `MUSE_CUSTOM_SKILLS/source_exact_name_transfer/skill.yaml` | `c69addda3b70d64ea0d7f91ffaa4795abdf8ebc3` | `c69addda3b70d64ea0d7f91ffaa4795abdf8ebc3` | `c69addda3b70d64ea0d7f91ffaa4795abdf8ebc3` |
| 一致 | `MUSE_CUSTOM_SKILLS/spoken_sent_style_scope_check/SKILL.md` | `1372b317c051f261ab9e35bfa35f161164a9cc8a` | `1372b317c051f261ab9e35bfa35f161164a9cc8a` | `1372b317c051f261ab9e35bfa35f161164a9cc8a` |
| 一致 | `MUSE_CUSTOM_SKILLS/spoken_sent_style_scope_check/skill.yaml` | `3fad3d456d0dec1d1e14f60514c66ca549bd8f7e` | `3fad3d456d0dec1d1e14f60514c66ca549bd8f7e` | `3fad3d456d0dec1d1e14f60514c66ca549bd8f7e` |
| 一致 | `MUSE_CUSTOM_SKILLS/statistical_analysis_playbook/SKILL.md` | `512a2ff8e75c876973b0ffd4e0253f81cf5983c4` | `512a2ff8e75c876973b0ffd4e0253f81cf5983c4` | `512a2ff8e75c876973b0ffd4e0253f81cf5983c4` |
| 一致 | `MUSE_CUSTOM_SKILLS/verify_before_relay/SKILL.md` | `b67f1f2f31588c6e3a2cbf018a08b95382690b3a` | `b67f1f2f31588c6e3a2cbf018a08b95382690b3a` | `b67f1f2f31588c6e3a2cbf018a08b95382690b3a` |
| 一致 | `MUSE_CUSTOM_SKILLS/verify_before_relay/skill.yaml` | `d4d1153dc214e0b3c86197b9223036c7205c9429` | `d4d1153dc214e0b3c86197b9223036c7205c9429` | `d4d1153dc214e0b3c86197b9223036c7205c9429` |
| 一致 | `PROCESS_DECOMPOSITION_SKILL.md` | `8baec788b8c2dbf395b1b858081afd6177c8577f` | `8baec788b8c2dbf395b1b858081afd6177c8577f` | `8baec788b8c2dbf395b1b858081afd6177c8577f` |
| 一致 | `QUESTIONS_TO_HQ.md` | `bf2f87e8cbef38659fa4249cffd68fbb0b0c170d` | `bf2f87e8cbef38659fa4249cffd68fbb0b0c170d` | `bf2f87e8cbef38659fa4249cffd68fbb0b0c170d` |
| 一致 | `README.md` | `066a216a0b547f60d75487a71c828e825f45971e` | `066a216a0b547f60d75487a71c828e825f45971e` | `066a216a0b547f60d75487a71c828e825f45971e` |
| 一致 | `RULES_MASTER_2026-10-27.md` | `cb878995d5abefb245d42e963a35e6b3bbb4502f` | `cb878995d5abefb245d42e963a35e6b3bbb4502f` | `cb878995d5abefb245d42e963a35e6b3bbb4502f` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-10-28.md` | `637a54eead1e94b8885af78fe5c5dacb4e75406b` | `637a54eead1e94b8885af78fe5c5dacb4e75406b` | `637a54eead1e94b8885af78fe5c5dacb4e75406b` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-10-29.md` | `ee7693bddcf87de97f17cd2f6e2056d868e94b86` | `ee7693bddcf87de97f17cd2f6e2056d868e94b86` | `ee7693bddcf87de97f17cd2f6e2056d868e94b86` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-10-30.md` | `ad071c0dafe19c05de1bfb78377c4470b0b7c039` | `ad071c0dafe19c05de1bfb78377c4470b0b7c039` | `ad071c0dafe19c05de1bfb78377c4470b0b7c039` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-02.md` | `bd378101f544e5339e7b3b9defd4b0add76a1903` | `bd378101f544e5339e7b3b9defd4b0add76a1903` | `bd378101f544e5339e7b3b9defd4b0add76a1903` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-05.md` | `7c54f7658ec5ef2e0371126389388486aaba4f88` | `7c54f7658ec5ef2e0371126389388486aaba4f88` | `7c54f7658ec5ef2e0371126389388486aaba4f88` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-06.md` | `aa097cbaf3f5723101b662d9593c69bcb1d9b02f` | `aa097cbaf3f5723101b662d9593c69bcb1d9b02f` | `aa097cbaf3f5723101b662d9593c69bcb1d9b02f` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-08-2.md` | `80def319717f6044bef6f6129169be64bbab7dd1` | `80def319717f6044bef6f6129169be64bbab7dd1` | `80def319717f6044bef6f6129169be64bbab7dd1` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-08.md` | `b41c539a063a0a5d292b68210af51b229dd44f93` | `b41c539a063a0a5d292b68210af51b229dd44f93` | `b41c539a063a0a5d292b68210af51b229dd44f93` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-11.md` | `de53fe8ad22f1fff053c71e724c330e3b32a45c7` | `de53fe8ad22f1fff053c71e724c330e3b32a45c7` | `de53fe8ad22f1fff053c71e724c330e3b32a45c7` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-13.md` | `500a17c7ef9efca342fe64de4ee75e44e5135f1b` | `500a17c7ef9efca342fe64de4ee75e44e5135f1b` | `500a17c7ef9efca342fe64de4ee75e44e5135f1b` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-18-2.md` | `e5abfe1bf497f78cb4eb1f68507da2e59700fa3a` | `e5abfe1bf497f78cb4eb1f68507da2e59700fa3a` | `e5abfe1bf497f78cb4eb1f68507da2e59700fa3a` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-18.md` | `2b15d51be0ab067ad198820caea5d6023b04b14e` | `2b15d51be0ab067ad198820caea5d6023b04b14e` | `2b15d51be0ab067ad198820caea5d6023b04b14e` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-20.md` | `d3660e4299cd597e617b092d82c68f49310906ab` | `d3660e4299cd597e617b092d82c68f49310906ab` | `d3660e4299cd597e617b092d82c68f49310906ab` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-21.md` | `ee4fc71d7f4d039b0dfa83b0cf7343abf32d129c` | `ee4fc71d7f4d039b0dfa83b0cf7343abf32d129c` | `ee4fc71d7f4d039b0dfa83b0cf7343abf32d129c` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-22.md` | `5f086dc7465ac39fc96423b8c3702a09ab337059` | `5f086dc7465ac39fc96423b8c3702a09ab337059` | `5f086dc7465ac39fc96423b8c3702a09ab337059` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-23.md` | `761bad23c5b6a24b985a143047ef4150e2030a77` | `761bad23c5b6a24b985a143047ef4150e2030a77` | `761bad23c5b6a24b985a143047ef4150e2030a77` |
| 一致 | `RULES_MASTER_SUPPLEMENT_2026-11-24.md` | `418f16f55cff1e720f643ed0b153fa66544ef5fc` | `418f16f55cff1e720f643ed0b153fa66544ef5fc` | `418f16f55cff1e720f643ed0b153fa66544ef5fc` |
| 一致 | `RULE_GATE.md` | `fe111e5b755c12fb122f6fdae0718f659f0c8fd2` | `fe111e5b755c12fb122f6fdae0718f659f0c8fd2` | `fe111e5b755c12fb122f6fdae0718f659f0c8fd2` |
| 一致 | `TOPICO_4つの問い_キャッチアップ_20261105.md` | `b4da9d9662c0382dfb02dd98185ee89b19fd58bc` | `b4da9d9662c0382dfb02dd98185ee89b19fd58bc` | `b4da9d9662c0382dfb02dd98185ee89b19fd58bc` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/README.md` | `3e36fdbca9cf4d57c0ff223eed42c006f4f29e88` | `3e36fdbca9cf4d57c0ff223eed42c006f4f29e88` | `3e36fdbca9cf4d57c0ff223eed42c006f4f29e88` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/TOPICO_4つの問い_回答スライド_完璧版.pptx` | `8208e37ab0477e1c7218a7bc3c27cb64679af4de` | `8208e37ab0477e1c7218a7bc3c27cb64679af4de` | `8208e37ab0477e1c7218a7bc3c27cb64679af4de` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/回答文_甲1.md` | `bb80a39a3738e76304b9d2745c5594ff905f6f7a` | `bb80a39a3738e76304b9d2745c5594ff905f6f7a` | `bb80a39a3738e76304b9d2745c5594ff905f6f7a` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/回答文_甲2.md` | `3e3bfe38539cd48bc21858bfde136ad6a0cdb4ca` | `3e3bfe38539cd48bc21858bfde136ad6a0cdb4ca` | `3e3bfe38539cd48bc21858bfde136ad6a0cdb4ca` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/回答文_甲3.md` | `1df03df882b64e753cc4954dbd23a377d81d32cc` | `1df03df882b64e753cc4954dbd23a377d81d32cc` | `1df03df882b64e753cc4954dbd23a377d81d32cc` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/回答文_甲4.md` | `04835e10082c4ceae7dff2874150e0e4cabddfe2` | `04835e10082c4ceae7dff2874150e0e4cabddfe2` | `04835e10082c4ceae7dff2874150e0e4cabddfe2` |
| 一致 | `TOPICO_4つの問い_完璧版_20261106/自己点検_前提攻撃.md` | `95a4a5ce24a4109e496b3b3547247d8e67a28d41` | `95a4a5ce24a4109e496b3b3547247d8e67a28d41` | `95a4a5ce24a4109e496b3b3547247d8e67a28d41` |
| 一致 | `_snapshots/20261026_PwCスキル必須化/codex_AGENTS.md` | `56ed64d8c2e3339e632f41da7119aa26e74cc28a` | `56ed64d8c2e3339e632f41da7119aa26e74cc28a` | `56ed64d8c2e3339e632f41da7119aa26e74cc28a` |
| 一致 | `_snapshots/20261026_PwCスキル必須化/consulting-slides_原本_SKILL.md` | `2ce124aab4b5ea16734f5337ed6a9d77834d9805` | `2ce124aab4b5ea16734f5337ed6a9d77834d9805` | `2ce124aab4b5ea16734f5337ed6a9d77834d9805` |
| 一致 | `_snapshots/20261026_PwCスキル必須化/global_CLAUDE.md` | `d925d50f5f98d37e68b8827b5b53696c7052069c` | `d925d50f5f98d37e68b8827b5b53696c7052069c` | `d925d50f5f98d37e68b8827b5b53696c7052069c` |
| 一致 | `_snapshots/20261026_PwCスキル必須化/jidou-unten-shiryou_SKILL.md` | `1dc5fd187994d97f325a24919b937e7dd12c2fa3` | `1dc5fd187994d97f325a24919b937e7dd12c2fa3` | `1dc5fd187994d97f325a24919b937e7dd12c2fa3` |
| 一致 | `audits/2026-10-27_remediation_p0.md` | `c4520011f7b06ba20e5e649b01e6b51ad5b43b26` | `c4520011f7b06ba20e5e649b01e6b51ad5b43b26` | `c4520011f7b06ba20e5e649b01e6b51ad5b43b26` |
| 一致 | `audits/2026-10-27_skills_audit.md` | `220c1cd2dff5ffeae5f4c7b9ca44936db89d865f` | `220c1cd2dff5ffeae5f4c7b9ca44936db89d865f` | `220c1cd2dff5ffeae5f4c7b9ca44936db89d865f` |
| 一致 | `rules-archive/2026-11-05/AGENTS.md` | `2e9f02750df2f5f1d74de3e7651c728d51e42661` | `2e9f02750df2f5f1d74de3e7651c728d51e42661` | `2e9f02750df2f5f1d74de3e7651c728d51e42661` |
| 一致 | `rules-archive/2026-11-05/GATE.md` | `0c0c6aac8ebea6ed4ad63c2586453183cf390e01` | `0c0c6aac8ebea6ed4ad63c2586453183cf390e01` | `0c0c6aac8ebea6ed4ad63c2586453183cf390e01` |
| 一致 | `rules-archive/2026-11-05/MEMORY.md` | `c110eeb777f05d5bce279e3c1d6bb3e5d5cae0e1` | `c110eeb777f05d5bce279e3c1d6bb3e5d5cae0e1` | `c110eeb777f05d5bce279e3c1d6bb3e5d5cae0e1` |
| 一致 | `rules-archive/2026-11-05/到達台帳.md` | `0615c723baee741972e06322b2ae997766d335f3` | `0615c723baee741972e06322b2ae997766d335f3` | `0615c723baee741972e06322b2ae997766d335f3` |
| 一致 | `rules-archive/2026-11-05/棚卸し_20261105.md` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` |
| 一致 | `rules-archive/2026-11-05/版台帳.md` | `65c42389e7088d16146383944319a50a7ac817f7` | `65c42389e7088d16146383944319a50a7ac817f7` | `65c42389e7088d16146383944319a50a7ac817f7` |
| 一致 | `rules-archive/2026-11-05/超大事ルール_基準_20261105.md` | `bee426fe870da5574eaa76a5bbdb0372e6be54e1` | `bee426fe870da5574eaa76a5bbdb0372e6be54e1` | `bee426fe870da5574eaa76a5bbdb0372e6be54e1` |
| 一致 | `rules-archive/2026-11-06-light/AGENTS.md` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` |
| 一致 | `rules-archive/2026-11-06-light/GATE.md` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` |
| 一致 | `rules-archive/2026-11-06-light/MEMORY.md` | `7875d5f6d18b1cbab6c274555a2546c6b8b94e1e` | `7875d5f6d18b1cbab6c274555a2546c6b8b94e1e` | `7875d5f6d18b1cbab6c274555a2546c6b8b94e1e` |
| 一致 | `rules-archive/2026-11-06-light/版台帳.md` | `34d89d6f6b8c0b8080e8bc431424273e7706b1e6` | `34d89d6f6b8c0b8080e8bc431424273e7706b1e6` | `34d89d6f6b8c0b8080e8bc431424273e7706b1e6` |
| 一致 | `rules-archive/2026-11-06-q100/AGENTS.md` | `62bac2ceafeae5932737abd68fdfde1fb6e22535` | `62bac2ceafeae5932737abd68fdfde1fb6e22535` | `62bac2ceafeae5932737abd68fdfde1fb6e22535` |
| 一致 | `rules-archive/2026-11-06-q100/GATE.md` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` |
| 一致 | `rules-archive/2026-11-06-q100/MEMORY.md` | `4ab478837fac4738fe2bd9d14d12ea53a33f889c` | `4ab478837fac4738fe2bd9d14d12ea53a33f889c` | `4ab478837fac4738fe2bd9d14d12ea53a33f889c` |
| 一致 | `rules-archive/2026-11-06-q100/超大事ルール_基準_20261105.md` | `88a997599c959b261df94f4fd94d036156ca0121` | `88a997599c959b261df94f4fd94d036156ca0121` | `88a997599c959b261df94f4fd94d036156ca0121` |
| 一致 | `rules-archive/2026-11-06-round2/AGENTS.md` | `0622a6e61a40a331238b7103f5a5a710e6b502e3` | `0622a6e61a40a331238b7103f5a5a710e6b502e3` | `0622a6e61a40a331238b7103f5a5a710e6b502e3` |
| 一致 | `rules-archive/2026-11-06-round2/GATE.md` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` | `8ad60da6d9d4646301c77ec0d42915d75290ea76` |
| 一致 | `rules-archive/2026-11-06-round2/MEMORY.md` | `6a2851dd02bd1fc7122a5391fa0f9f93dd4c0019` | `6a2851dd02bd1fc7122a5391fa0f9f93dd4c0019` | `6a2851dd02bd1fc7122a5391fa0f9f93dd4c0019` |
| 一致 | `rules-archive/2026-11-06/AGENTS.md` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` | `9a58eaea7b16e7d702f94bbd9cd2734cf1ed0009` |
| 一致 | `rules-archive/2026-11-06/GATE.md` | `f03ce6b557527f8028be9400ea6d94b0e410afcf` | `f03ce6b557527f8028be9400ea6d94b0e410afcf` | `f03ce6b557527f8028be9400ea6d94b0e410afcf` |
| 一致 | `rules-archive/2026-11-06/MEMORY.md` | `d05543ac54a1b4a8d3a06796787e5ebdcddbcb1d` | `d05543ac54a1b4a8d3a06796787e5ebdcddbcb1d` | `d05543ac54a1b4a8d3a06796787e5ebdcddbcb1d` |
| 一致 | `rules-archive/2026-11-06/到達台帳.md` | `8508f06fdf7598332cb568bcde80246de6f247ec` | `8508f06fdf7598332cb568bcde80246de6f247ec` | `8508f06fdf7598332cb568bcde80246de6f247ec` |
| 一致 | `rules-archive/2026-11-06/棚卸し_20261105.md` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` | `f79d6ecbaae54fd98572a6339ed4e4d54433d1be` |
| 一致 | `rules-archive/2026-11-06/版台帳.md` | `7e6fddea0fa0672b76af1675a6688f0da0dc621e` | `7e6fddea0fa0672b76af1675a6688f0da0dc621e` | `7e6fddea0fa0672b76af1675a6688f0da0dc621e` |
| 一致 | `rules-archive/2026-11-06/超大事ルール_基準_20261105.md` | `88a997599c959b261df94f4fd94d036156ca0121` | `88a997599c959b261df94f4fd94d036156ca0121` | `88a997599c959b261df94f4fd94d036156ca0121` |
| 一致 | `rules-compliance/GATE.md` | `ea1668c06c1372b88d3be0d50ec50e0885ad7f1d` | `ea1668c06c1372b88d3be0d50ec50e0885ad7f1d` | `ea1668c06c1372b88d3be0d50ec50e0885ad7f1d` |
| 一致 | `rules-compliance/やり方_総括_20261111.md` | `2b8fa5e938e9edcea59e3b010d4d40a18e56fa14` | `2b8fa5e938e9edcea59e3b010d4d40a18e56fa14` | `2b8fa5e938e9edcea59e3b010d4d40a18e56fa14` |
| 一致 | `rules-compliance/営業の仕組み_統合設計_20261111.md` | `9b9bb6ae4b55d3b8520ecf2f3e9d57f7f57d0d30` | `9b9bb6ae4b55d3b8520ecf2f3e9d57f7f57d0d30` | `9b9bb6ae4b55d3b8520ecf2f3e9d57f7f57d0d30` |
| 一致 | `rules-compliance/業種プール_やるべきこと一覧_20261112.md` | `f9a524106b1e6dc57c94dbf292a7703e72b1d126` | `f9a524106b1e6dc57c94dbf292a7703e72b1d126` | `f9a524106b1e6dc57c94dbf292a7703e72b1d126` |
| 一致 | `rules-compliance/正本マップ_営業系_20261111.md` | `2d39a6a3de5735fe3c96a5ba18b7621326e8de71` | `2d39a6a3de5735fe3c96a5ba18b7621326e8de71` | `2d39a6a3de5735fe3c96a5ba18b7621326e8de71` |
| 一致 | `シート安全自動補完メソッド_マスタ照合＋Web検索_完全ガイド.md` | `c61ff8677aef5198e27c3b1e4c2f3b8a58b00e89` | `c61ff8677aef5198e27c3b1e4c2f3b8a58b00e89` | `c61ff8677aef5198e27c3b1e4c2f3b8a58b00e89` |
| 一致 | `スライド総点検_目視QAスキル.md` | `1083e2638276438b42eb5fa4af6a55f10f67daed` | `1083e2638276438b42eb5fa4af6a55f10f67daed` | `1083e2638276438b42eb5fa4af6a55f10f67daed` |
| 一致 | `チームプレイ_SKILL.md` | `a196da4567985e3d21cdbc1ab9abd5bcd43fc16f` | `a196da4567985e3d21cdbc1ab9abd5bcd43fc16f` | `a196da4567985e3d21cdbc1ab9abd5bcd43fc16f` |
| 一致 | `超重要_自律思考型ループ_SKILL.md` | `e5ad9e38f391de49579bda0df39e41b899e9ba16` | `e5ad9e38f391de49579bda0df39e41b899e9ba16` | `e5ad9e38f391de49579bda0df39e41b899e9ba16` |
| 一致 | `週次進捗ログ_総集編メソッド_スキル.md` | `5ad3ea482b327fc35ea1f44be3a7285c24bc350a` | `5ad3ea482b327fc35ea1f44be3a7285c24bc350a` | `5ad3ea482b327fc35ea1f44be3a7285c24bc350a` |

## 集計と未完了事項

- `handoffs/` 外側: 206/206パスが存在し、SHA一致。相違0、片側のみ0。
- handoffs/ 内側の20/2パス差の個別確認は今回の依頼範囲外として行っていない。上記の件数差の解消には、元の64件が「同一の部分集合」を意味するのか「ツリー全体」を意味するのかの基準定義と、監査branch/handoff branchの追加パスを含めた正式な比較対象の指示が必要。
- 顧客非公開情報を含むファイル本文は取得・転記していない。STOP・HOLD50および定期ジョブの状態は変更していない。対外送信はしていない。

やりのこしたこと: handoffs/ ツリー全体の件数不一致（監査84、基準64、handoff branch66）の扱いについて、正本とする全体範囲の定義を確認すること。

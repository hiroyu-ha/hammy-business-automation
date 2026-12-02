# CORE Windows 実機原票回収 — 送付セット

**担当者の方は最初に [00-表紙・担当者指示.md](00-表紙・担当者指示.md) を読み、同書の順で進めてください。** 本セットは読取専用の回収手順と空様式です。Windows原票11群は未到着であり、ここに原票は含みません。

## 含まれるもの

1. [表紙・担当者指示](00-表紙・担当者指示.md): 何を、どの順で、どの様式で返すか。目安時間と境界。
2. [Windowsオペレーターパック](01-windows-operator-pack.md): 必須の実機原票11群。
3. [改訂版HQ受入チェックリスト](02-改訂版-HQ受入チェックリスト.md): 受領、manifest信頼、UTC取得/受領時刻、run/cycle、bytes hash、判定と不一致処理。
4. [オペレーター返却様式](03-返却様式.csv): file単位1行。run/execution ID・time、declared/computed SHA/bytes、必要時のGit blob欄、manifest trust用欄を持つ。群1/9/10/11は必要なfile数だけ行を追加。初期状態は `not retrieved`。
5. [HQ本部受入検証手順](05-HQ本部受入検証手順.md): 共通のhash/sizeコマンドと11群別の形式、metadata、PASS/Not retrieved基準。
6. [HQ未取得原票・担当取得経路一覧](06-HQ未取得原票_担当取得経路一覧.md): 11群と既存jobの未取得証跡を一つずつ列挙し、必要file、責任role、正規取得経路、再開条件を示す。
7. [群1/7/10 HQ最終確認表](07-HQ最終確認表-群1-7-10.csv): S01 bytes、CMD1020 hash record/original/attestation、FLEET snapshot/mapping/sourceを項目別に確認する空表。初期statusはnot retrieved。
8. [windows-kit/](windows-kit/): build-out固定版から取得した8つの読取専用回収script、README、per-file manifest template。
9. [HQ受入記録様式](04-HQ受入記録様式.csv): 本部が到着後にpackage/file hash、時刻、信頼基準、execution metadata、判定を1 file 1行で記録する空CSV。必要file数だけ行を追加。

## キットの出典・同一性

- 要求定義: `feat/initial-handover-index@7c5bc3676093a65d7c60865734f8ca683a3f5dc5`, `operations/windows-operator-pack.md`, blob `9123175be6729ba9072c14ee97a1dd14d8a4828c`。
- キット: 点検時最新 `codex/build-out@8d59eabaf8eb9a5d0926b5f1cc0f00c0ccfef5ce`, `codex/returns/build-out/windows-kit/`。同梱10 fileは最新先端の各blobと10/10一致。
- このパッケージに含めた10 kit filesは全件Git blob IDで固定出典と同一である。
- `01-windows-operator-pack.md` は指定されたfeature source blobと同一。残りの文書と空様式は本返却で作成。

このセットを使った実機作業・送付はまだ行われていません。担当者が原票を私有経路で返した後、HQが改訂版チェックリストを実際に適用します。

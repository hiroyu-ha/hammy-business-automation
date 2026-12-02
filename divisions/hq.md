# HQ (1-15)

Status as of 2026-12-01, with evidence. Historical items are labelled.

- Done: GitHub fixed tree vs baseline verified (see manifest/fixed-tree-diff.md).
  64/64 blob SHA match, fixed tree adds the 2 migration files only.
- Done: Drive HQ master metadata retrieved. Name
  20261128_1645_HQ_MASTER_DELTA_v42, version 584, modified 2026-12-01,
  i.e. newer than the GitHub snapshot. Content retrieved 2026-12-01; version-level collation done (see manifest/content-collation-20261201.md). Per-business line-level diff pending.
- Historical (2026-11-30 checkpoint, not a current pass): 7 recurring jobs
  reported active; queue exception type/function/line and current gate
  judgement were still to be returned by the local owner.
- Not retrieved: current instruction version and approvals in the HQ
  master content; queue exception details; B04/B06 current state.
- Next action: collate the HQ Drive master content (v42) against the
  GitHub snapshot START_HERE and HQ_MASTER_INDEX_v16, and record the
  difference. Owner of the source: HQ Drive master (reference in
  manifest/drive-sources.md).
- STOP / rules in force: no new recurring jobs, no re-enabling disabled
  jobs, no duplicate execution. Codex: not connected (owner connects
  separately).

## 2026-12-02 item 08 source check

- Re-read the current HQ Drive master and the B04 product master, and checked
  the 1–15 Drive folder's 469 direct children. B04/B06 have current HQ-side
  handoff conditions; their current owner/claim and purchaser-supplied
  destination/evidence are not retrieved. B01/B02/B03/B05 have only older
  individually keyed mentions; B07–B15 have no individually mapped current
  record in the retrieved source set.
- The business-progress sheet's visible business rows did not expose a
  mapping to B01–B15. Do not treat it as the division's current claim roster.
- Item 08 remains in progress, not PASS. Per-business source gaps and safe
  next actions are listed in `codex/returns/businesses-1-15.md`.
- STOP and HOLD50 remain in force. No jobs changed and no customer action was
  taken.

## 2026-12-02 原典請求パック

- A per-business original-record request pack for 1–15 is recorded in
  `codex/returns/businesses-1-15.md`. It identifies known locators and
  explicitly records unlocated sources, unresolved requestee identities,
  and the prerequisite owner/claim roster.
- B04/B06 destination, owner, and claim are separate unresolved evidence
  fields. No purchaser record was requested or provided in this task; the
  pack is an internal draft, not a sent request.
- Item 08 remains in progress; no new source record, owner/claim, or proof of
  delivery was received. STOP and HOLD50 remain unchanged.

## 2026-12-02 原典再照合・FINAL-v2突合

- `feat/initial-handover-index@514cb2937abfe97c96c8954e0a4540049bb1ca8c` と `codex/build-out@c9f471bcac4e44da518d3a338807b27f188b3f7b` をfetchして照合。Drive HQ v42とB04商品マスターを全文再取得し、build-out FINAL-v2と事業handoverを読んだ。
- B04/B06購入者提供は宛先・owner・claim・注文/receiptの原票を未取得。役割別の次の原票請求と外部依存、残13事業の裏取り可能範囲、FINAL-v2との一致/未照合、優先順位は `codex/returns/businesses-1-15.md` に追記。
- 原票読了で更新できた現行割当・購入事実はなし。項目08 In progress、STOP/HOLD50継続。請求・送信・提供・ジョブ変更は行っていない。


## 2026-12-02 latest-source status alignment

- The fetched main source `feat/initial-handover-index@7c5bc3676093a65d7c60865734f8ca683a3f5dc5` marks checklist item 08 `Not retrieved`. The previous 1–15 return at `0fcb4703539221c7cde20237aa5c86cf8935da21` described it as In progress; that wording is historical and is superseded for current status.
- This update adds complete unsent request texts for all 15 labels and shared queue/Windows evidence requests. It does not add business source records or verify current owners/claims, so item 08 remains Not retrieved.
- STOP/HOLD50 remain in force; no request was sent and no recurring job was changed or created.

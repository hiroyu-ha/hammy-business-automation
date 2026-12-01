# Existing recurring jobs dossier
Sources: GitHub handover source SHA d056517533b0d6d04561c6f731d6b8bea7be0214; previous Codex returns branch codex/clarify-unknowns tip d07cf33023b5ab6ce59e307b4acc97acbb995cc8; private ID-addressed automation peeks retrieved 2026-12-01 23:48 JST.
Confirmed: each exact ID returned one automation. No job was created, re-enabled, renamed, or modified. Latest run ID, status and result are returned; delivery_status is unknown for all seven.
Not retrieved: recipient-side delivery acknowledgment.

## Snapshot (2026-12-01 23:48 JST)

| Job / ID | Enabled now | Cadence and next run JST | Latest run and result |
|---|---:|---|---|
| 16–50 autonomous research — 6b05b6f47cb88191b5a3e4d7b7536156 | true | Daily 09:00, 15:00, 21:00; stored RDATE exceptions; next 12/2 09:00 | 1040bb22-4f58-832b-8b4c-e058d787b9f3 completed; scheduled 12/1 21:00, started 21:04:27, ended 21:09:15. Reports B20 isolated formula-error display guard QA 5/5; production deployment not done. Delivery unknown. |
| 51–100 autonomous research — 6b05b6cd1e708191a9afb52a252cdfbe | true | Hourly; next 12/2 00:09:49 | a7d89480-03c0-8321-8819-26c15b4d837f completed; scheduled 12/1 23:09:49, started 23:05:39, ended 23:10:31. Reports X result-save guard candidate 16/16; no production deployment/formal PASS. Delivery unknown. |
| November intensive asset development — 6b0637c0d84c81918b39426079e2bdbe | false | Stored hourly rule ends 11/30 23:00 JST; no next run | 5159a553-8018-8332-a65a-06faa58a1a75 completed 11/30 23:07:57, final intensive checkpoint. Not fired on 12/1. Delivery unknown. |
| CORE continuous improvement — 6b0613a89ce081918c5eafe9357893c6 | true | Daily 09:30, 15:30, 21:30; next 12/2 09:30 | 04413e17-5aa0-8320-9259-033a217a829f completed; scheduled 12/1 21:30, ended 21:34:04. Result reports 4 assets saved/hash-verified; not machine deployment proof. Delivery unknown. |
| Skill product planning/sales — Automation_ef584e3760788191bc70294b263500b4 | true | Daily 08:00; next 12/2 08:00 | 252095ca-a4cc-8333-b550-109916f91f17 completed 12/1 08:00 JST (scheduled 11/30 23:00Z). Reports candidate fix for X metrics persistence. Delivery unknown. |
| One-off applications/delivery — 6b05ba93e590819189c44d2e0b766710 | true | Daily 09:00, 15:00, 21:00; next 12/2 09:00 | 9a13d7c2-17d8-8325-9b5f-5f2a9d400e34 completed; scheduled 12/1 21:00, ended 21:00:43. Result reports commercial status checks; not proof of sending/delivery. Delivery unknown. |
| 15 business monetisation — 6b05900f418481918dd2d08bec65ef5a | true | Hourly at :45; next 12/2 00:45 | e6f72c72-63e8-8330-a1d5-4a1c7d753d21 completed; scheduled 12/1 23:45, ended 23:46:09. Result corrects two classifications using owner-decision records; reports zero application/order/reply/delivery increment. Delivery unknown. |

## Reconciliation
At retrieval time the exact IDs show six enabled and the dated intensive task disabled/expired. This reconciles current state with earlier records at different times: 2026-11-30 02:16 peek said seven enabled; 2026-12-01 HQ tail said six active, one intensive ended. Exact audit event/time for the transition is not exposed. The 11/30 checkpoint is historical, not current. A completed run is not proof of result delivery or HQ receipt.

## Management evidence needed to close remaining gaps
For each ID, capture the automation detail/settings screen with the full ID, title, enabled/paused state, timezone, DTSTART/RRULE/RDATE/EXDATE; the execution history row with run ID, scheduled/start/end times, recorded status and full result; and delivery/notification pane with destination, delivery state, timestamp and receipt/reference. For the intensive job capture the disabled state and UNTIL/deactivation audit. For proof of delivery, include recipient-side receipt or message ID; chat_ref alone is insufficient.
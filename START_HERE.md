# START HERE — hammy-business-automation handover record

The workspace repository is hiroyu-ha/hammy-business-automation. This file
is its entry point: public structure, references, and handover index for
the business automation handover.

## Purpose

Automate case acquisition, orders, production, delivery, and payment so the
business earns continuously with the owner's effort kept to the minimum that
the profit justifies. Repositories, divisions, ledgers, and reviews are means
to that goal, not goals in themselves.

Orders, deliveries, and payments are confirmed only by source records under
the same transaction ID. Design, tests, migration, and publication alone are
never counted as sales or profit.

## Public / private boundary

This repository is public by the owner's decision on 2026-12-01, overriding
the private-repository wording in the original handover prompt.

Public scope only:

- Structure, entry points, and division indexes
- References to source materials (URL, commit SHA, retrieval status)
- Checklists, procedures, and next actions without confidential detail

Never stored here:

- Copies of Drive source documents
- Customer data, case source records, personal data
- Credentials, tokens, or internal ledger raw data

## Divisions

1. HQ (1-15): direction, priorities, instruction and return routing
2. Businesses 16-50: source records, research, data, prototypes, review
3. Businesses 51-100: source records, research, selection, prototypes, review.
   The research commercial HOLD is never lifted without authorization.
4. Commercial execution: existing cases, replies, deadlines, production,
   delivery, and settlement handover. Existing STOPs apply; no duplicate
   submissions to the same customer.
5. CORE: shared platform, source preservation, Windows recovery, independent
   review.

## Entry points

- manifest/ : source references, versions, SHAs, retrieval status
- baseline/ : 44 GOAL / 89 WBS / 101 business baseline and current differences
- divisions/ : one entry document per division
- ledger/ : handover ledger index, differences, not-retrieved list
- operations/ : job mapping, instruction ACK / execution / result routing
- recovery/ : Windows operator procedures and return templates
- acceptance/ : 20-item checklist, restore test, independent review
- NEXT_ACTIONS.md : owner, target ID, required input, permission, done criteria

## Status rule

Anything not verified against a current source record is recorded as
unconfirmed. A repository existing does not mean Codex is connected, a
division has migrated, or a job is running.

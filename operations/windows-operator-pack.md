# Windows operator pack: required original records

Prepared 2026-12-01 from the CORE master collation. Muse cannot operate
the owner's Windows machine; this pack lists exactly what the Windows
side must return so each item can be verified instead of assumed.

1. S01 current deployment version and full SHA256 of the deployed file
   set (full hashes, not shortened values).
2. stage0_runs.jsonl original for two natural cycles (not forced runs).
3. Windows OS event logs for the same two natural cycles.
4. Original verify issues text and the diagnostic inputs (collection
   JSON, event / Action evidence).
5. For the queue fetch failure ('t'): the same run's original queue
   data, the full traceback, the currently deployed source and its
   hash, and the queue schema.
6. Receiver-side verifier source and deployed version, plus the issuer
   verification execution log (for the CMD1020 issuer refusal).
7. The locally computed full hash of CMD1020 rev3.
8. Current CMD2342 revision original bytes and the issuer's recomputed
   declared and full-text hashes, including the heading-origin
   exception handling.
9. Current claim and local owner identification for S01, queue, and
   receiver, returned through the regular channel.
10. The mapping between FLEET aggregates and the real jobs / OS
    processes they summarise.
11. Return format: every record carries its retrieval datetime, the
    run or cycle it belongs to, and its file hash. Anything that
    cannot be obtained is marked not retrieved, never filled in by
    inference.

# CORE fixed-tree intake checklist dry run — 2026-12-02

## Exercise scope and receipt time

This is a paper exercise using the 19 file entries in the fixed private tree's `recovery_0942/SOURCE_MANIFEST.json` as simulated arrivals. Fixed source: `hiroyu-ha/hama-skills-md`, branch `aibf-handoff-20261127`, commit `4f72bab9b7389f6a0d242f4a01ab73cb4ef187c3`. The commit metadata is `2026-11-30T15:21:13Z`; that is repository commit time, **not** proof of the original Windows retrieval or execution time.

The 19 assets were fetched for this exercise from `2026-12-02T10:36:40Z` through `2026-12-02T10:36:58Z`. For this simulation only, the batch was treated as received by HQ at `2026-12-02T10:36:58Z`. This exercise receipt timestamp is not an original asset retrieval timestamp. The 19 source-manifest entries live alongside a 20th tree file, `SOURCE_MANIFEST.json`, which was used as the comparison reference and not counted as one of the 19 arrivals.

## Procedure run, item by item

For each row, the fixed path was fetched at the pinned commit. I compared:
1. the exact fetched bytes' SHA-256 with the declared SHA-256 in `SOURCE_MANIFEST.json`;
2. the exact fetched bytes' Git blob SHA-1 with the pinned tree's blob SHA;
3. byte length with the pinned tree size.

All 19 files matched on all three checks. There were **0 hash mismatches** and **0 size mismatches**. “Match” here means the archived file matches its pinned manifest/tree identity; it does not compare to any Windows device original.

| # | Fixed-tree asset | Run/cycle check | Bytes | Hash result |
|---:|---|---|---:|---|
| 01 | `diagnostics/stage0/upstream/Collect-Stage0Evidence.ps1` | N/A — pinned static source/code/document; no run/cycle expected | 4668 | SHA-256 `6539298ede01b6e8843be460b59e84a2c25a3fa79633d8c467ebaf19e6548d94` match; Git blob `4e65b0f37374fd5d9701424483aa206f1d1ca196` match |
| 02 | `diagnostics/stage0/upstream/verify_stage0_evidence.py` | N/A — pinned static source/code/document; no run/cycle expected | 6201 | SHA-256 `55a8e52548c6ca74db50173cc551384985ffba6560ac7353a1b70a54be5a9788` match; Git blob `bbf8a25ae7616b4b135410e148ef925bc965d70a` match |
| 03 | `diagnostics/stage0/upstream/test_verify_stage0_evidence.py` | N/A — pinned static source/code/document; no run/cycle expected | 4056 | SHA-256 `cc6e3dcc4ec24ac26bf088aa41bbafbce7aff01e28c8dbc5ee3606207d35ea44` match; Git blob `e74311eaba60a3a25a30a3807c3776ee98fef08d` match |
| 04 | `diagnostics/stage0/upstream/README.md` | N/A — pinned static source/code/document; no run/cycle expected | 4115 | SHA-256 `d021aa6225895b7cb7f41b8523cb3fd70a86b234c9baa4cb4672cc9331f16030` match; Git blob `6e54464227e447087952a5beee1d191ee3b03914` match |
| 05 | `diagnostics/stage0/upstream/TEST_RESULTS.txt` | Test output: execution run ID and execution UTC absent | 1733 | SHA-256 `6c2d6bab9f3e9cc0ed467dba18944efdece805b269026a67a33a44f6b41697a3` match; Git blob `5b0dffb4f04c52c5238cd03f5ffc44deedbc5823` match |
| 06 | `diagnostics/stage0/upstream/SHA256SUMS.txt` | N/A — pinned static source/code/document; no run/cycle expected | 441 | SHA-256 `5cc7b494a616b75cd62e47d773956958213ba30c9c680aa0ce2a79fc06373a49` match; Git blob `fccb66040a1ceaf4995bc18aeeee3f468b05ff21` match |
| 07 | `diagnostics/stage0/explain_hold.py` | N/A — pinned static source/code/document; no run/cycle expected | 5588 | SHA-256 `9fb934c735693869a8b42f51bdf77371b7e9f7b62bdfc7118fa031872a9097ac` match; Git blob `add0b34ea9fc04e45f71fe5ea09b574f81d147b3` match |
| 08 | `diagnostics/stage0/test_explain_hold.py` | N/A — pinned static source/code/document; no run/cycle expected | 3188 | SHA-256 `33e9434411a9b15f250ba0f72e8d8f798db9d3f09ce51fb2103b24ae07a0168a` match; Git blob `51e839b1eb9872774d829deff18a98cad028090c` match |
| 09 | `diagnostics/stage0/README.md` | N/A — pinned static source/code/document; no run/cycle expected | 1931 | SHA-256 `8c13cbaa6a84db5f636ea9506b0a9c5a67bd7adff9d7e1d872b46f7268b68c0f` match; Git blob `8e803f2de0f784992f2b2dfa075b3ec7782db695` match |
| 10 | `diagnostics/fleet/acceptance.py` | N/A — pinned static source/code/document; no run/cycle expected | 3473 | SHA-256 `39e1b6e3c89a791c36d70f57382e9557aaae365c58c656b8ad91b00039790b36` match; Git blob `2e18eabb44db7126b0da9a7bdab06bed5a6f12c1` match |
| 11 | `diagnostics/fleet/CORE_20261126_0100_fleet_delta_v1.py` | N/A — pinned static source/code/document; no run/cycle expected | 1766 | SHA-256 `13c72e734b8dbc5cacb6db51080ca9b3bb105e50c581ae2b8e96aa4fc76fb320` match; Git blob `40487e6559542cfd568b31bc79593e73ca677ff4` match |
| 12 | `diagnostics/fleet/CORE_20261126_0230_fleet_delta_v2.py` | N/A — pinned static source/code/document; no run/cycle expected | 2099 | SHA-256 `1112a6cb90c5996c41e816fb6ac89c00df6435d8b357e9e371eee6f27deb0061` match; Git blob `d433b6e218e4c38ed17e56d912399c85f51bbe3f` match |
| 13 | `diagnostics/fleet/README.md` | N/A — pinned static source/code/document; no run/cycle expected | 2003 | SHA-256 `f2f131e071f8dc1c250f09042e4795a6207f9c5c82383fc83078df49942b0587` match; Git blob `c8bf4695a1e72bf161105a503b4493f2e87baaa5` match |
| 14 | `diagnostics/queue/queue_repair_acceptance.py` | N/A — pinned static source/code/document; no run/cycle expected | 5399 | SHA-256 `4763a77229424b22c9f743ad1f29dcf1b23966cd91a4c5640ea80574097e1216` match; Git blob `cbdc91b1b236a2e70a543f325dd7427757a78f81` match |
| 15 | `diagnostics/gate/archived_decision_reference.py` | N/A — pinned static source/code/document; no run/cycle expected | 2980 | SHA-256 `13011cad8e90e74e5b1bdbc89e44009d180d60f18e056a066778efe0e22414b8` match; Git blob `577c3d6badafa447d49a065cf3f8a5287674263e` match |
| 16 | `RECOVERY_TEST_RESULTS.json` | Report: embedded fleet_timestamp 2026-11-27T09:42:33+09:00; report run ID and collection UTC absent | 3392 | SHA-256 `92d9acb9760869ffa062c43516ef55c1316ca23163cfffd8e0fe1e52e9abf2c7` match; Git blob `f44c02bc12b3b6c5ff07f37d0dd35225bc64dcbf` match |
| 17 | `RECOVERY_30.md` | N/A — pinned static source/code/document; no run/cycle expected | 11622 | SHA-256 `68abb80030c3f3919a0d7193e40c36bdb51cd3235ca0104204abf2f1bb3c1793` match; Git blob `999197e64df8a72555ec7f6afc3266cbccb43302` match |
| 18 | `LOCAL_RECOVERY_RUNBOOK.md` | N/A — pinned static source/code/document; no run/cycle expected | 6974 | SHA-256 `f9db2b971645906b369ab53f7e63d3ef4803b4c5738bc1e3899ac4d1136a9d59` match; Git blob `9f8dc879df075c2c5f5b15181bab09a2894895c8` match |
| 19 | `CODEX_RECOVERY_START.md` | N/A — pinned static source/code/document; no run/cycle expected | 1544 | SHA-256 `adf20499466769bfe5fb57fccdf2c54cdace044f621cac201146bfcd00c65955` match; Git blob `1864238145d0364ad66d48428f86763663491e71` match |

## Intake result

- **File identity:** 19/19 SHA-256 matches; 19/19 Git blob IDs match; 19/19 byte sizes match.
- **Run/cycle and original retrieval metadata:** 17 files are static source, documentation, or test-code files; run/cycle is explicitly not applicable. Two test-result artifacts do not pass lineage/time checks:
  - `diagnostics/stage0/upstream/TEST_RESULTS.txt`: contains 21 test case outcomes but no test execution ID or execution timestamp.
  - `RECOVERY_TEST_RESULTS.json`: contains `fleet_timestamp=2026-11-27T09:42:33+09:00`, but no report run ID or collection/retrieval timestamp. The embedded FLEET time cannot substitute for those missing fields.
- **Decision:** accept file identity for the simulation; mark the two result artifacts **received-unverified** for run/time provenance. Do not mark the packet fully accepted. Do not treat any item as one of the 11 Windows originals.
- The source manifest's private Drive-origin locator for the queue diagnostic was not copied into this public return. The file's path, size and hashes are sufficient for the exercise.

## Checklist gaps found and corrective change

1. The original template had one `retrieved_datetime_utc` field while the checklist separately asked HQ to record receipt time. It did not clearly separate operator source-retrieval time from HQ package-receipt time. The bundle now distinguishes `operator_retrieved_datetime_utc` and `hq_received_datetime_utc`.
2. “Run/cycle where applicable” did not prescribe a machine-readable N/A value. A blank could mean either static source or missing evidence. The bundle now requires `run_cycle_status=not_applicable_static_source` for static assets and an explicit run/cycle ID for execution outputs.
3. The checklist did not explicitly require a test/execution ID and execution timestamp for result artifacts. These are missing in the two files above, so their hash match alone does not pass lineage validation.
4. `SOURCE_MANIFEST.json` is the reference manifest and does not self-list its own SHA-256. This simulation was anchored by the immutable Git commit and its Git blob ID. For a file package received outside a pinned repository, HQ should separately authenticate the manifest via a trusted package hash/signature or another approved immutable reference before trusting its declared file hashes.

The matching source files and the simulation results are archived-record checks only. No Windows original was generated, received, or marked retrieved. No script was run; no device/job was touched; STOP/HOLD50 and CMD1020 BLOCKED remain in force.


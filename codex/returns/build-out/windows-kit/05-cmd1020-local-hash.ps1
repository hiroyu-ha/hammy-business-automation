# Source: GitHub operations/windows-operator-pack.md blob 9123175be6729ba9072c14ee97a1dd14d8a4828c; CORE Drive master CORE_MASTER_INDEX_v34 v237 modified 2026-11-30 13:04 UTC; source snapshot commit d056517533b0d6d04561c6f731d6b8bea7be0214.
# Confirmed: this script reads/copies/hashes the explicitly supplied local source group and writes only to OutputDirectory.
# Not retrieved: source machine originals/paths/results. Run only on owner-side Windows under authorized access; do not publish raw outputs.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Cmd1020Rev3Path,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop';$p=(Resolve-Path -LiteralPath $Cmd1020Rev3Path).Path
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
[pscustomobject]@{retrieved_utc=(Get-Date).ToUniversalTime().ToString('o');run_or_cycle='CMD1020 rev3 local original';file_name=(Split-Path $p -Leaf);sha256=(Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant();bytes=(Get-Item -LiteralPath $p).Length}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $OutputDirectory 'cmd1020-local-hash.json') -Encoding UTF8
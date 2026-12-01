# Source: GitHub operations/windows-operator-pack.md blob 9123175be6729ba9072c14ee97a1dd14d8a4828c; CORE Drive master CORE_MASTER_INDEX_v34 v237 modified 2026-11-30 13:04 UTC; source commit d056517533b0d6d04561c6f731d6b8bea7be0214.
# Confirmed: copies operator-supplied mapping/claim source records and hashes them. This does not discover or infer owner/claim.
# Not retrieved: local owner and actual process/job mappings. Keep raw files in private storage.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$ClaimOwnerRecordPath,[Parameter(Mandatory=$true)][string]$FleetMappingPath,[Parameter(Mandatory=$true)][string]$RetrievedForCycle,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop'
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path;$stamp=(Get-Date).ToUniversalTime().ToString('o');$rows=@()
foreach($x in @(@{name='claim-owner-record';path=$ClaimOwnerRecordPath},@{name='fleet-process-mapping';path=$FleetMappingPath})){$p=(Resolve-Path -LiteralPath $x.path).Path;$dest=Join-Path $out ($RetrievedForCycle+'-'+$x.name+'-'+(Split-Path $p -Leaf));Copy-Item -LiteralPath $p -Destination $dest;$rows += [pscustomobject]@{retrieved_utc=$stamp;run_or_cycle=$RetrievedForCycle;record=$x.name;file=(Split-Path $dest -Leaf);sha256=(Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash.ToLowerInvariant()}}
$rows|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $out ($RetrievedForCycle+'-mapping-manifest.json')) -Encoding UTF8
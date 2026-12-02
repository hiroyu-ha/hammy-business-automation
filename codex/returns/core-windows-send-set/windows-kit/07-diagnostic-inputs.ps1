# Source: GitHub operations/windows-operator-pack.md blob 9123175be6729ba9072c14ee97a1dd14d8a4828c; CORE Drive master CORE_MASTER_INDEX_v34 v237 modified 2026-11-30 13:04 UTC; source commit d056517533b0d6d04561c6f731d6b8bea7be0214.
# Confirmed: reads/copies supplied diagnostic originals into the specified output destination and hashes them.
# Not retrieved: current machine originals and paths; local owner must supply them. Raw diagnostics may be sensitive.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$VerifyIssuesPath,[Parameter(Mandatory=$true)][string]$CollectionJsonPath,[Parameter(Mandatory=$true)][string]$EventActionEvidencePath,[Parameter(Mandatory=$true)][string]$RunOrCycleId,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop'
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path;$stamp=(Get-Date).ToUniversalTime().ToString('o');$rows=@()
foreach($x in @(@{name='verify-issues';path=$VerifyIssuesPath},@{name='collection-json';path=$CollectionJsonPath},@{name='event-action-evidence';path=$EventActionEvidencePath})){$p=(Resolve-Path -LiteralPath $x.path).Path;$dest=Join-Path $out ($RunOrCycleId+'-'+$x.name+'-'+(Split-Path $p -Leaf));Copy-Item -LiteralPath $p -Destination $dest;$rows += [pscustomobject]@{retrieved_utc=$stamp;run_or_cycle=$RunOrCycleId;record=$x.name;file=(Split-Path $dest -Leaf);sha256=(Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash.ToLowerInvariant();bytes=(Get-Item -LiteralPath $dest).Length}}
$rows|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $out ($RunOrCycleId+'-diagnostic-manifest.json')) -Encoding UTF8
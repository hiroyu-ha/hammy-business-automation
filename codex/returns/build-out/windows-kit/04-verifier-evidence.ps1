# Source: GitHub operations/windows-operator-pack.md blob 9123175be6729ba9072c14ee97a1dd14d8a4828c; CORE Drive master CORE_MASTER_INDEX_v34 v237 modified 2026-11-30 13:04 UTC; source snapshot commit d056517533b0d6d04561c6f731d6b8bea7be0214.
# Confirmed: this script reads/copies/hashes the explicitly supplied local source group and writes only to OutputDirectory.
# Not retrieved: source machine originals/paths/results. Run only on owner-side Windows under authorized access; do not publish raw outputs.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$VerifierSourcePath,[Parameter(Mandatory=$true)][string]$DeployedVersionPath,[Parameter(Mandatory=$true)][string]$IssuerExecutionLogPath,[Parameter(Mandatory=$true)][string]$RunId,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop'
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path;$stamp=(Get-Date).ToUniversalTime().ToString('o');$rows=@()
foreach($x in @(@{name='verifier-source';path=$VerifierSourcePath},@{name='deployed-version';path=$DeployedVersionPath},@{name='issuer-execution-log';path=$IssuerExecutionLogPath})){$p=(Resolve-Path -LiteralPath $x.path).Path;$dest=Join-Path $out ($RunId+'-'+$x.name+'-'+(Split-Path $p -Leaf));Copy-Item -LiteralPath $p -Destination $dest;$rows += [pscustomobject]@{retrieved_utc=$stamp;run_or_cycle=$RunId;record=$x.name;file=(Split-Path $dest -Leaf);sha256=(Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash.ToLowerInvariant()}}
$rows|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $out ($RunId+'-verifier-manifest.json')) -Encoding UTF8
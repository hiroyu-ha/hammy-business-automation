[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$CurrentOriginalPath,[Parameter(Mandatory=$true)][string]$IssuerHashRecordPath,[Parameter(Mandatory=$true)][string]$IssuerDefinedBodyBytesPath,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop'
# Does not guess the declared-body boundary. Supply issuer-defined bytes and the issuer hash record.
$o=(Resolve-Path -LiteralPath $CurrentOriginalPath).Path;$i=(Resolve-Path -LiteralPath $IssuerHashRecordPath).Path;$b=(Resolve-Path -LiteralPath $IssuerDefinedBodyBytesPath).Path
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path;$stamp=(Get-Date).ToUniversalTime().ToString('o')
$rawHash=(Get-FileHash -LiteralPath $o -Algorithm SHA256).Hash.ToLowerInvariant();$bodyHash=(Get-FileHash -LiteralPath $b -Algorithm SHA256).Hash.ToLowerInvariant()
Copy-Item -LiteralPath $o -Destination (Join-Path $out (Split-Path $o -Leaf));Copy-Item -LiteralPath $i -Destination (Join-Path $out (Split-Path $i -Leaf));Copy-Item -LiteralPath $b -Destination (Join-Path $out (Split-Path $b -Leaf))
[pscustomobject]@{retrieved_utc=$stamp;run_or_cycle='CMD2342 current revision';original_sha256=$rawHash;issuer_hash_record=(Split-Path $i -Leaf);issuer_defined_body_bytes=(Split-Path $b -Leaf);local_body_bytes_sha256=$bodyHash;note='Compare with issuer declaration; no boundary inferred.'}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $out 'cmd2342-hash-comparison.json') -Encoding UTF8
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Cmd1020Rev3Path,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop';$p=(Resolve-Path -LiteralPath $Cmd1020Rev3Path).Path
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
[pscustomobject]@{retrieved_utc=(Get-Date).ToUniversalTime().ToString('o');run_or_cycle='CMD1020 rev3 local original';file_name=(Split-Path $p -Leaf);sha256=(Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant();bytes=(Get-Item -LiteralPath $p).Length}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $OutputDirectory 'cmd1020-local-hash.json') -Encoding UTF8
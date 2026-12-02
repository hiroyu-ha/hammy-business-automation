# Source: GitHub operations/windows-operator-pack.md blob 9123175be6729ba9072c14ee97a1dd14d8a4828c; CORE Drive master CORE_MASTER_INDEX_v34 v237 modified 2026-11-30 13:04 UTC; source snapshot commit d056517533b0d6d04561c6f731d6b8bea7be0214.
# Confirmed: this script reads/copies/hashes the explicitly supplied local source group and writes only to OutputDirectory.
# Not retrieved: source machine originals/paths/results. Run only on owner-side Windows under authorized access; do not publish raw outputs.
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$DeploymentRoot,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
# Read-only source scan; writes only the requested output package.
$root=(Resolve-Path -LiteralPath $DeploymentRoot).Path
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path
if($out.StartsWith($root,[StringComparison]::OrdinalIgnoreCase)){throw 'OutputDirectory must be outside DeploymentRoot.'}
$stamp=(Get-Date).ToUniversalTime().ToString('o')
$items=Get-ChildItem -LiteralPath $root -File -Recurse
$rows=@(foreach($f in $items){[pscustomobject]@{retrieved_utc=$stamp;run_or_cycle='S01 deployment snapshot';source_relative_path=$f.FullName.Substring($root.Length).TrimStart([char]92,[char]47);sha256=(Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLowerInvariant();file_version=$f.VersionInfo.FileVersion;product_version=$f.VersionInfo.ProductVersion;bytes=$f.Length}})
$rows|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $out 's01-manifest.json') -Encoding UTF8
[pscustomobject]@{retrieved_utc=$stamp;file_count=$rows.Count;root_label=(Split-Path $root -Leaf);manifest='s01-manifest.json';source_modified=$false}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $out 's01-summary.json') -Encoding UTF8

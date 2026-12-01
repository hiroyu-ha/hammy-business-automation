[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Stage0RunsPath,[Parameter(Mandatory=$true)][string]$Cycle1Start,[Parameter(Mandatory=$true)][string]$Cycle1End,[Parameter(Mandatory=$true)][string]$Cycle2Start,[Parameter(Mandatory=$true)][string]$Cycle2End,[Parameter(Mandatory=$true)][string]$OutputDirectory)
Set-StrictMode -Version Latest;$ErrorActionPreference='Stop'
$src=(Resolve-Path -LiteralPath $Stage0RunsPath).Path
if(-not(Test-Path -LiteralPath $OutputDirectory)){New-Item -ItemType Directory -Path $OutputDirectory|Out-Null}
$out=(Resolve-Path -LiteralPath $OutputDirectory).Path;$stamp=(Get-Date).ToUniversalTime().ToString('o')
Copy-Item -LiteralPath $src -Destination (Join-Path $out 'stage0_runs.jsonl')
$rows=@([pscustomobject]@{retrieved_utc=$stamp;run_or_cycle='stage0_runs original';file='stage0_runs.jsonl';sha256=(Get-FileHash -LiteralPath (Join-Path $out 'stage0_runs.jsonl') -Algorithm SHA256).Hash.ToLowerInvariant()})
foreach($c in @(@{name='natural-cycle-1';start=$Cycle1Start;end=$Cycle1End},@{name='natural-cycle-2';start=$Cycle2Start;end=$Cycle2End})){
 $s=[datetime]::Parse($c.start);$e=[datetime]::Parse($c.end);if($e -le $s){throw 'Cycle end must follow cycle start.'}
 foreach($log in @('System','Application')){$events=Get-WinEvent -FilterHashtable @{LogName=$log;StartTime=$s;EndTime=$e} -ErrorAction SilentlyContinue;$file=Join-Path $out ($c.name+'-'+$log+'.clixml');@($events)|Export-Clixml -LiteralPath $file;$rows += [pscustomobject]@{retrieved_utc=$stamp;run_or_cycle=$c.name;file=(Split-Path $file -Leaf);event_count=@($events).Count;sha256=(Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant()}}
}
$rows|ConvertTo-Json -Depth 4|Set-Content -LiteralPath (Join-Path $out 'cycle-manifest.json') -Encoding UTF8
# Reads event logs only; does not trigger cycles or restart services.
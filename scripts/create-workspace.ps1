[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Root)
$ErrorActionPreference = 'Stop'
foreach ($name in @('Client','Runner','Server','Verification')) {
    New-Item -ItemType Directory -Force -Path (Join-Path $Root $name) | Out-Null
}
Get-ChildItem -LiteralPath $Root -Directory

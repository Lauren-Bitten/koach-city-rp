[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Root)
$ErrorActionPreference = 'Stop'
$checks = @(
    @{ File='Client/SixM-Windows-Launcher.zip'; Manifest='Verification/SHA256SUMS.txt' },
    @{ File='Runner/vodka-win64.zip'; Manifest='Verification/vodka-SHA256SUMS.txt' }
)
$results = foreach ($check in $checks) {
    $file = Join-Path $Root $check.File
    $manifest = Join-Path $Root $check.Manifest
    $name = Split-Path -Leaf $file
    $pattern = '^([a-fA-F0-9]{64})\s+\*?' + [regex]::Escape($name) + '\s*$'
    $entries = @(Get-Content -LiteralPath $manifest | Where-Object { $_ -match $pattern })
    if ($entries.Count -ne 1) { throw "Expected exactly one manifest entry for $name" }
    $expected = [regex]::Match($entries[0], $pattern).Groups[1].Value
    $actual = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash
    [pscustomobject]@{ File=$name; Expected=$expected; Actual=$actual; Match=($actual -eq $expected) }
}
$results
if ($results.Match -contains $false) { throw 'One or more checksum mismatches.' }

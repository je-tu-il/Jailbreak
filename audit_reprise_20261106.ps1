param([string]$ProjectRoot = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $ProjectRoot).Path
$out = Join-Path $root ('audit_' + (Get-Date -Format 'yyyyMMdd_HHmmss_fff'))
New-Item -ItemType Directory -Path $out | Out-Null
$files = @(Get-ChildItem -LiteralPath $root -Recurse -File | Where-Object { -not $_.FullName.StartsWith($out + [IO.Path]::DirectorySeparatorChar) })
$inventory = foreach ($file in $files) {
    # Les archives IPSW sont inventoriées sans relire leurs dizaines de Go.
    $hash = $null
    if ($file.Extension -ne '.ipsw') { $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash }
    [pscustomobject]@{ Path=$file.FullName; Bytes=$file.Length; SHA256=$hash; HashStatus=$(if ($hash) {'computed'} else {'not_computed_large_IPSW'}); LastWriteTimeUtc=$file.LastWriteTimeUtc.ToString('o') }
}
$inventory | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath (Join-Path $out 'inventaire.json') -Encoding UTF8
[pscustomobject]@{ Root=$root; CollectedAtUtc=(Get-Date).ToUniversalTime().ToString('o'); PowerShell=$PSVersionTable.PSVersion.ToString(); FileCount=$files.Count; Method='Read-only listing; SHA256 except IPSW; no device interaction' } | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $out 'execution.json') -Encoding UTF8
Write-Output $out

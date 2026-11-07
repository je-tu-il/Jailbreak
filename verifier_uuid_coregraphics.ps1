param([string]$ProjectRoot = $PSScriptRoot)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $ProjectRoot).Path
$results = foreach ($relative in @('extracted_27_0\CoreGraphics','extracted_27_2\CoreGraphics')) {
    $path = Join-Path $root $relative
    $bytes = [IO.File]::ReadAllBytes($path)
    if ($bytes.Length -lt 32 -or [BitConverter]::ToString($bytes,0,4) -ne 'CF-FA-ED-FE') { throw "Unsupported Mach-O: $path" }
    $commands = [BitConverter]::ToUInt32($bytes,16)
    $commandBytes = [BitConverter]::ToUInt32($bytes,20)
    $limit = 32L + $commandBytes
    if ($limit -gt $bytes.Length) { throw 'Truncated load commands' }
    $offset = 32L
    $uuid = $null
    for ($i=0; $i -lt $commands; $i++) {
        if ($offset + 8 -gt $limit) { throw 'Truncated command' }
        $command = [BitConverter]::ToUInt32($bytes,[int]$offset)
        $size = [BitConverter]::ToUInt32($bytes,[int]($offset+4))
        if ($size -lt 8 -or $offset+$size -gt $limit) { throw 'Invalid command size' }
        if ($command -eq 27) {
            if ($size -lt 24 -or $null -ne $uuid) { throw 'Invalid or duplicate LC_UUID' }
            $hex = ([BitConverter]::ToString($bytes,[int]($offset+8),16)).Replace('-','')
            $uuid = $hex.Substring(0,8)+'-'+$hex.Substring(8,4)+'-'+$hex.Substring(12,4)+'-'+$hex.Substring(16,4)+'-'+$hex.Substring(20,12)
        }
        $offset += $size
    }
    if ($offset -ne $limit -or $null -eq $uuid) { throw 'Incomplete load-command parse or missing UUID' }
    [pscustomobject]@{Path=$path;Bytes=$bytes.Length;UUID=$uuid;SHA256=(Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash;Method='Read-only thin little-endian Mach-O LC_UUID';CollectedAtUtc=(Get-Date).ToUniversalTime().ToString('o')}
}
$output = Join-Path $root ('uuid_coregraphics_'+(Get-Date -Format 'yyyyMMdd_HHmmss_fff')+'.json')
$results | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $output -Encoding UTF8
Write-Output $output

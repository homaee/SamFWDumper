param([Parameter(Mandatory = $true)][string]$Path)
$ErrorActionPreference = "Stop"
if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "Report file not found: $Path"
}
$content = Get-Content -LiteralPath $Path -Raw
$required = @(
    "ro.product.model=", "ro.product.device=", "ro.bootloader=",
    "ro.boot.other.locked=", "KG STATE=", "FRP LOCK=", "RP SWREV="
)
$missing = @($required | Where-Object { $content -notmatch [regex]::Escape($_) })
if ($missing.Count -gt 0) {
    throw "Missing report fields: $($missing -join ', ')"
}
Write-Host "Report structure looks valid. This does not verify device values."

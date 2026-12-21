# Read-only Samsung Galaxy A55 diagnostic collector.
# No root, reboot, unlock, flash, wipe, or settings changes.
$ErrorActionPreference = "Stop"

if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    throw "ADB not found. Install Android Platform Tools and add adb.exe to PATH."
}

$deviceLines = & adb devices
$online = @($deviceLines | Select-String -Pattern "^[A-Za-z0-9._:-]+\s+device$")
if ($online.Count -lt 1) {
    throw "No authorized ADB device. Enable USB debugging and authorize this PC."
}

$properties = @(
    "ro.product.model", "ro.product.device", "ro.build.version.release",
    "ro.build.version.sdk", "ro.build.display.id", "ro.build.fingerprint",
    "ro.bootloader", "ro.boot.other.locked", "ro.boot.flash.locked",
    "ro.boot.verifiedbootstate", "ro.boot.vbmeta.device_state",
    "ro.boot.warranty_bit", "ro.boot.sales_code", "ro.csc.sales_code",
    "ro.frp.pst"
)

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add("Samsung A55 read-only diagnostic report")
$lines.Add("Collected (local time): $(Get-Date -Format o)")
$lines.Add("ADB device count: $($online.Count)")
$lines.Add("")
$lines.Add("Properties:")
foreach ($property in $properties) {
    $value = (& adb shell getprop $property 2>$null | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($value)) { $value = "<not exposed>" }
    $lines.Add("$property=$value")
}
$lines.Add("")
$lines.Add("Manual Download Mode fields (not read by this script):")
@("PRODUCT NAME", "OEM LOCK", "KG STATE", "FRP LOCK", "WARRANTY VOID", "RP SWREV") |
    ForEach-Object { $lines.Add("$_=") }
$lines.Add("")
$lines.Add("Privacy reminder: redact identifiers before sharing.")

$outFile = Join-Path (Get-Location) ("a55-diagnostics-{0}.txt" -f (Get-Date -Format "yyyyMMdd-HHmmss"))
$lines | Set-Content -Path $outFile -Encoding UTF8
Write-Host "Report saved to: $outFile"
Write-Host "No device settings or partitions were changed."

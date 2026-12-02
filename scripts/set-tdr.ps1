<#
.SYNOPSIS
    Sets Windows TDR (Timeout Detection and Recovery) registry values to prevent
    device removals when running the VIctory compatibility layer.

.DESCRIPTION
    The default TdrDelay of 2 seconds may be too low for the VIctory compatibility
    layer's GPU workload. A timeout can cause device removal (DXGI_ERROR_DEVICE_REMOVED,
    0x887A0005), but the reason for an individual removal must be diagnosed separately.

    This script sets:
    - TdrDelay = 60 (seconds GPU can take before counting as hung)
    - TdrDdiDelay = 60 (seconds a driver call can take)
    - TdrLevel = 3 (recover, the default - resets GPU on timeout)

    REQUIRES: Run as Administrator (elevated PowerShell).

    After running, a reboot is required for changes to take effect.

.PARAMETER DelaySeconds
    The TdrDelay and TdrDdiDelay value in seconds. Default: 60.

.EXAMPLE
    # Run as Administrator
    .\scripts\set-tdr.ps1

.EXAMPLE
    # Custom delay (e.g., 120 seconds for very heavy workloads)
    .\scripts\set-tdr.ps1 -DelaySeconds 120
#>

param(
    [Parameter(Mandatory=$false)]
    [ValidateRange(10, 3600)]
    [int]$DelaySeconds = 60
)

# Check for Administrator privileges
$principal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$isAdmin = $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Error "This script must be run as Administrator. Right-click PowerShell and select 'Run as Administrator'."
    exit 1
}

$regPath = "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers"

Write-Host "Setting TDR registry values at $regPath..." -ForegroundColor Cyan

# Set TdrDelay
Set-ItemProperty -Path $regPath -Name "TdrDelay" -Value $DelaySeconds -Type DWord -Force -ErrorAction Stop
Write-Host "  TdrDelay = $DelaySeconds" -ForegroundColor Green

# Set TdrDdiDelay (same as TdrDelay, minimum 10)
$ddiDelay = [Math]::Max($DelaySeconds, 10)
Set-ItemProperty -Path $regPath -Name "TdrDdiDelay" -Value $ddiDelay -Type DWord -Force -ErrorAction Stop
Write-Host "  TdrDdiDelay = $ddiDelay" -ForegroundColor Green

# Set TdrLevel to 3 (recover - default behavior)
Set-ItemProperty -Path $regPath -Name "TdrLevel" -Value 3 -Type DWord -Force -ErrorAction Stop
Write-Host "  TdrLevel = 3 (recover)" -ForegroundColor Green

Write-Host ""
Write-Host "TDR settings updated successfully!" -ForegroundColor Green
Write-Host "A reboot is required for changes to take effect." -ForegroundColor Yellow
Write-Host ""
Write-Host "To verify after reboot, run:" -ForegroundColor Cyan
Write-Host "  Get-ItemProperty -Path '$regPath' -Name 'TdrDelay', 'TdrDdiDelay', 'TdrLevel'" -ForegroundColor Gray

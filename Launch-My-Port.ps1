$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$pathDir = Join-Path $env:LOCALAPPDATA 'victory'
$pathFile = Join-Path $pathDir 'my-port-game-path.txt'
$gameExe = $null

if (Test-Path -LiteralPath $pathFile) {
    $savedPath = (Get-Content -LiteralPath $pathFile -Raw).Trim()
    if ($savedPath -and (Test-Path -LiteralPath $savedPath -PathType Leaf)) {
        $gameExe = $savedPath
    }
}

if (-not $gameExe) {
    Add-Type -AssemblyName System.Windows.Forms
    $picker = New-Object System.Windows.Forms.OpenFileDialog
    $picker.Title = 'Select your game executable (the launcher stores only its path)'
    $picker.Filter = 'Xbox game executable (game_scarlett_master.exe)|game_scarlett_master.exe|Executable files (*.exe)|*.exe'
    $picker.CheckFileExists = $true
    $picker.Multiselect = $false
    if ($picker.ShowDialog() -ne [System.Windows.Forms.DialogResult]::OK) {
        exit 0
    }
    $gameExe = $picker.FileName
    New-Item -ItemType Directory -Path $pathDir -Force | Out-Null
    Set-Content -LiteralPath $pathFile -Value $gameExe -Encoding UTF8
}

Write-Host 'Building the latest Release port from this folder...'
Push-Location $repo
try {
    cargo build --locked --release -p victory
    if ($LASTEXITCODE -ne 0) {
        throw "Build failed with exit code $LASTEXITCODE"
    }
    Write-Host 'Starting your game with the updated port. The game files are not copied or replaced.'
    & (Join-Path $repo 'scripts\play-nvidia.ps1') -Exe $gameExe -Build release -SeriesS -Dlss performance -NoFrameGenReady
} catch {
    Write-Host $_ -ForegroundColor Red
} finally {
    Pop-Location
}
Write-Host ''
Read-Host 'Press Enter to close this launcher window' | Out-Null

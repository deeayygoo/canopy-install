# Canopy by OLIVE — public prebuilt installer for Windows 10/11 (x86_64).
#
# One-line install (PowerShell):
#   irm https://raw.githubusercontent.com/deeayygoo/canopy-install/main/install.ps1 | iex
#
# Parameters:
#   -InstallDir <dir>  Install root (default: $env:LOCALAPPDATA\Canopy)
#   -NoDesktopShortcut Do not create a Desktop shortcut
#   -Uninstall         Remove Canopy binaries and shortcuts (preserves your OLIVE profile)
#   -DryRun            Print planned steps without modifying the system

[CmdletBinding()]
param(
    [string]$InstallDir = $(if ($env:CANOPY_INSTALL_DIR) { $env:CANOPY_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "Canopy" }),
    [switch]$NoDesktopShortcut,
    [switch]$Uninstall,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

function Write-Step([string]$Message) { Write-Host "==> $Message" -ForegroundColor Green }
function Write-Warn([string]$Message) { Write-Host "[warn] $Message" -ForegroundColor Yellow }
function Fail([string]$Message)       { Write-Host "[error] $Message" -ForegroundColor Red; exit 1 }

$ReleaseBase = if ($env:CANOPY_RELEASE_BASE) { $env:CANOPY_RELEASE_BASE } else { "https://github.com/deeayygoo/canopy-install/releases/latest/download" }
$BinDir = Join-Path $InstallDir "bin"
$StartMenuDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs"
$StartMenuShortcut = Join-Path $StartMenuDir "Canopy.lnk"
$DesktopShortcut = Join-Path ([Environment]::GetFolderPath("Desktop")) "Canopy.lnk"

if ($Uninstall) {
    Write-Step "Uninstalling Canopy — your profile data in %LOCALAPPDATA%\OLIVE is never deleted."
    foreach ($target in @($StartMenuShortcut, $DesktopShortcut, $BinDir)) {
        if (Test-Path $target) {
            if ($DryRun) { Write-Host "[dry-run] Remove-Item -Recurse -Force `"$target`"" }
            else { Remove-Item -Recurse -Force $target }
        }
    }
    Write-Step "Canopy uninstalled."
    exit 0
}

$AssetName = "Canopy-windows-x86_64.zip"
$ReleaseUrl = "$ReleaseBase/$AssetName"
$SumsUrl = "$ReleaseBase/SHA256SUMS.txt"

Write-Step "Installing Canopy by OLIVE on Windows ($env:PROCESSOR_ARCHITECTURE)..."
if ($DryRun) {
    Write-Host "[dry-run] Download $ReleaseUrl"
    Write-Host "[dry-run] Verify SHA-256 against $SumsUrl"
    Write-Host "[dry-run] Install into $BinDir"
    exit 0
}

$TmpDir = Join-Path $env:TEMP ("canopy-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null
try {
    $TmpZip = Join-Path $TmpDir $AssetName
    Write-Step "Downloading $AssetName..."
    try {
        Invoke-WebRequest -Uri $ReleaseUrl -OutFile $TmpZip -UseBasicParsing -ErrorAction Stop
    } catch {
        Fail "Could not download $ReleaseUrl. Check https://github.com/deeayygoo/canopy-install/releases/latest for available platforms."
    }

    $SumsFile = Join-Path $TmpDir "SHA256SUMS.txt"
    try {
        Invoke-WebRequest -Uri $SumsUrl -OutFile $SumsFile -UseBasicParsing -ErrorAction Stop
        $line = Get-Content $SumsFile | Where-Object { $_ -match "\s+\*?$([Regex]::Escape($AssetName))$" } | Select-Object -First 1
        if ($line) {
            $expected = ($line -split "\s+")[0].ToLowerInvariant()
            $actual = (Get-FileHash -Algorithm SHA256 -Path $TmpZip).Hash.ToLowerInvariant()
            if ($actual -ne $expected) {
                Fail "SHA-256 checksum mismatch for $AssetName (expected $expected, got $actual)."
            }
            Write-Step "SHA-256 checksum verified."
        }
    } catch {
        Write-Warn "Skipping checksum verification (SHA256SUMS.txt unavailable)."
    }

    New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
    Expand-Archive -Path $TmpZip -DestinationPath $BinDir -Force

    $AppExe = Join-Path $BinDir "Canopy.exe"
    $IconDst = Join-Path $BinDir "olive-canopy.ico"

    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $segments = @()
    if ($userPath) { $segments = $userPath.Split(";") | Where-Object { $_ } }
    if ($segments -notcontains $BinDir) {
        [Environment]::SetEnvironmentVariable("Path", (($segments + $BinDir) -join ";"), "User")
    }

    $shell = New-Object -ComObject WScript.Shell
    $targets = @($StartMenuShortcut)
    if (-not $NoDesktopShortcut) { $targets += $DesktopShortcut }
    foreach ($lnkPath in $targets) {
        $sc = $shell.CreateShortcut($lnkPath)
        $sc.TargetPath = $AppExe
        $sc.WorkingDirectory = $BinDir
        $sc.Description = "Canopy by OLIVE — Local-first native AI workspace"
        if (Test-Path $IconDst) { $sc.IconLocation = "$IconDst,0" }
        $sc.Save()
    }

    Write-Step "Installed Canopy to $BinDir."
    Write-Step "Launch Canopy from the Start Menu or run 'Canopy.exe'."
} finally {
    Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue
}

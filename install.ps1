param(
    [ValidateSet("antigravity", "vscode")]
    [string]$Target = "antigravity"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Pkg = Get-Content -Raw -Encoding UTF8 -Path (Join-Path $RepoRoot "package.json") | ConvertFrom-Json
$VsixName = "$($Pkg.name)-$($Pkg.version).vsix"
$VsixPath = Join-Path $RepoRoot $VsixName
$PluginSourcePath = Join-Path $RepoRoot "antigravity-theme-plugin\periline"

if ($Target -eq "antigravity") {
    $CliPath = Join-Path $env:LOCALAPPDATA "Programs\Antigravity IDE\bin\antigravity-ide.cmd"
    $SettingsPath = Join-Path $env:APPDATA "Antigravity IDE\User\settings.json"
    $Label = "Antigravity IDE"
} else {
    $CliPath = "code"
    $SettingsPath = Join-Path $env:APPDATA "Code\User\settings.json"
    $Label = "Visual Studio Code"
}

if (-not (Test-Path $VsixPath)) {
    Write-Host "==> Packaging $VsixName with @vscode/vsce..." -ForegroundColor Cyan
    Push-Location $RepoRoot
    try {
        npx --yes @vscode/vsce package --no-dependencies
        if ($LASTEXITCODE -ne 0) {
            throw "Failed to package extension (exit code $LASTEXITCODE)."
        }
    } finally {
        Pop-Location
    }
}

Write-Host "==> Installing $($Pkg.publisher).$($Pkg.name) v$($Pkg.version) into $Label..." -ForegroundColor Cyan
if ($Target -eq "antigravity" -and -not (Test-Path $CliPath)) {
    throw "Antigravity IDE CLI not found at: $CliPath"
}
& $CliPath --install-extension $VsixPath --force
if ($LASTEXITCODE -ne 0) {
    throw "Failed to install VSIX extension (exit code $LASTEXITCODE)."
}

Write-Host "==> Activating Periline themes in $SettingsPath..." -ForegroundColor Cyan
$SettingsDir = Split-Path -Parent $SettingsPath
if (-not (Test-Path $SettingsDir)) {
    New-Item -ItemType Directory -Force -Path $SettingsDir | Out-Null
}

if (Test-Path $SettingsPath) {
    Copy-Item -Force -Path $SettingsPath -Destination "$SettingsPath.bak"
    Write-Host "    Backed up existing settings to $SettingsPath.bak" -ForegroundColor DarkGray
    $ExistingJson = Get-Content -Raw -Encoding UTF8 -Path $SettingsPath | ConvertFrom-Json
} else {
    $ExistingJson = [pscustomobject]@{}
}

$DesiredSettings = @{
    "workbench.colorTheme"       = "Periline"
    "workbench.iconTheme"        = "periline-file-icons"
    "workbench.productIconTheme" = "periline-product-icons"
}

foreach ($entry in $DesiredSettings.GetEnumerator()) {
    if ($ExistingJson.PSObject.Properties[$entry.Key]) {
        $ExistingJson.PSObject.Properties[$entry.Key].Value = $entry.Value
    } else {
        $ExistingJson | Add-Member -NotePropertyName $entry.Key -NotePropertyValue $entry.Value
    }
}

$Output = $ExistingJson | ConvertTo-Json -Depth 16
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($SettingsPath, $Output + "`n", $Utf8NoBom)

if ($Target -eq "antigravity" -and (Test-Path $PluginSourcePath)) {
    Write-Host "==> Installing Periline Antigravity Chat/Home theme plugin..." -ForegroundColor Cyan
    $PluginDest = Join-Path $env:USERPROFILE ".gemini\config\plugins\periline"
    if (Test-Path $PluginDest) {
        Remove-Item -Recurse -Force -Path $PluginDest
    }
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $PluginDest) | Out-Null
    Copy-Item -Recurse -Force -Path $PluginSourcePath -Destination $PluginDest
}

Write-Host ""
Write-Host "Done! Next steps:" -ForegroundColor Green
Write-Host "  1. In $Label, press Ctrl+Shift+P and run 'Developer: Reload Window'."
if ($Target -eq "antigravity") {
    Write-Host "  2. In Antigravity Settings > Appearance > Preset (Dark), select 'Periline'."
}

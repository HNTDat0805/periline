param(
    [ValidateSet("antigravity", "vscode")]
    [string]$Target = "antigravity"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$VsixPath = Join-Path $RepoRoot "icon-theme\obsidian-violet-icons-2.1.0.vsix"
$ThemeSettingsPath = Join-Path $RepoRoot "ide\settings.theme.json"
$PluginSourcePath = Join-Path $RepoRoot "antigravity-theme-plugin\obsidian-violet"

if ($Target -eq "antigravity") {
    $CliPath = Join-Path $env:LOCALAPPDATA "Programs\Antigravity IDE\bin\antigravity-ide.cmd"
    $SettingsPath = Join-Path $env:APPDATA "Antigravity IDE\User\settings.json"
    $Label = "Antigravity IDE"
} else {
    $CliPath = "code"
    $SettingsPath = Join-Path $env:APPDATA "Code\User\settings.json"
    $Label = "Visual Studio Code"
}

Write-Host "==> Installing Obsidian Violet Icons v2.1.0 into $Label..." -ForegroundColor Cyan
if (-not (Test-Path $VsixPath)) {
    throw "VSIX package not found at: $VsixPath"
}
if ($Target -eq "antigravity" -and -not (Test-Path $CliPath)) {
    throw "Antigravity IDE CLI not found at: $CliPath"
}
& $CliPath --install-extension $VsixPath --force
if ($LASTEXITCODE -ne 0) {
    throw "Failed to install VSIX extension (exit code $LASTEXITCODE)."
}

Write-Host "==> Merging theme & syntax settings into $SettingsPath..." -ForegroundColor Cyan
$SettingsDir = Split-Path -Parent $SettingsPath
if (-not (Test-Path $SettingsDir)) {
    New-Item -ItemType Directory -Force -Path $SettingsDir | Out-Null
}

$ThemeJson = Get-Content -Raw -Encoding UTF8 -Path $ThemeSettingsPath | ConvertFrom-Json
if (Test-Path $SettingsPath) {
    Copy-Item -Force -Path $SettingsPath -Destination "$SettingsPath.bak"
    Write-Host "    Backed up existing settings to $SettingsPath.bak" -ForegroundColor DarkGray
    $ExistingJson = Get-Content -Raw -Encoding UTF8 -Path $SettingsPath | ConvertFrom-Json
} else {
    $ExistingJson = [pscustomobject]@{}
}

foreach ($prop in $ThemeJson.PSObject.Properties) {
    if ($ExistingJson.PSObject.Properties[$prop.Name]) {
        $ExistingJson.PSObject.Properties[$prop.Name].Value = $prop.Value
    } else {
        $ExistingJson | Add-Member -NotePropertyName $prop.Name -NotePropertyValue $prop.Value
    }
}

$Output = $ExistingJson | ConvertTo-Json -Depth 16
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($SettingsPath, $Output + "`n", $Utf8NoBom)

if ($Target -eq "antigravity") {
    Write-Host "==> Installing Antigravity Chat/Home theme plugin..." -ForegroundColor Cyan
    $PluginDest = Join-Path $env:USERPROFILE ".gemini\config\plugins\obsidian-violet"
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
    Write-Host "  2. In Antigravity Settings > Appearance > Preset (Dark), select 'Obsidian Violet'."
}

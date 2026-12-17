# Copies all .qplug files from this repo into the local Q-SYS Designer Plugins directory.
param(
    [string]$TargetDir = (Join-Path $env:USERPROFILE "Documents\QSC\Q-Sys Designer\Plugins")
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$PluginsRoot = Join-Path $RepoRoot "plugins"

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}

$qplugs = Get-ChildItem -Path $PluginsRoot -Filter "*.qplug" -Recurse -File
if ($qplugs.Count -eq 0) {
    Write-Host "No .qplug files found under $PluginsRoot."
    exit 0
}

foreach ($file in $qplugs) {
    $dest = Join-Path $TargetDir $file.Name
    Copy-Item -Path $file.FullName -Destination $dest -Force
    Write-Host "Installed: $($file.Name) -> $dest"
}

Write-Host "`nDone! Installed $($qplugs.Count) plugin(s). Restart or refresh Q-SYS Designer to load them."

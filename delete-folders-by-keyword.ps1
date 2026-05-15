# delete-folders-by-keyword.ps1
# Deletes any folder under a directory whose name contains a specified keyword

param(
    [string]$ConfigPath = "$PSScriptRoot\delete-folders-config.json",
    [switch]$WhatIf
)

# Load config
if (-not (Test-Path $ConfigPath)) {
    Write-Error "Config file not found: $ConfigPath"
    exit 1
}

$config = Get-Content $ConfigPath -Raw | ConvertFrom-Json

$directory = $config.directory
$keyword   = $config.keyword

if (-not $directory -or -not $keyword) {
    Write-Error "Config must define 'directory' and 'keyword'."
    exit 1
}

if (-not (Test-Path $directory)) {
    Write-Error "Directory does not exist: $directory"
    exit 1
}

# Find all folders whose name contains the keyword (case-insensitive)
$matches = Get-ChildItem -Path $directory -Recurse -Directory |
           Where-Object { $_.Name -like "*$keyword*" }

if ($matches.Count -eq 0) {
    Write-Host "No folders containing '$keyword' found in: $directory"
    exit 0
}

Write-Host "Found $($matches.Count) folder(s) matching '$keyword':"
$matches | ForEach-Object { Write-Host "  $($_.FullName)" }

if ($WhatIf) {
    Write-Host "`n-WhatIf specified. No folders were deleted."
    exit 0
}

# Confirm before deleting
$confirm = Read-Host "`nDelete all listed folders? (yes/no)"
if ($confirm -ne "yes") {
    Write-Host "Aborted. No folders were deleted."
    exit 0
}

# Delete deepest paths first to avoid parent-removal errors
$matches | Sort-Object FullName -Descending | ForEach-Object {
    if (Test-Path $_.FullName) {
        Remove-Item -Path $_.FullName -Recurse -Force
        Write-Host "Deleted: $($_.FullName)"
    }
}

Write-Host "`nDone."

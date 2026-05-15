# copy-by-extension.ps1
# Reads config.json and copies files of a specified extension from source to destination

param(
    [string]$ConfigPath = "$PSScriptRoot\config.json"
)

# Load config
if (-not (Test-Path $ConfigPath)) {
    Write-Error "Config file not found: $ConfigPath"
    exit 1
}

$config = Get-Content $ConfigPath -Raw | ConvertFrom-Json

$source      = $config.source
$destination = $config.destination
$extension   = $config.extension

# Validate config values
if (-not $source -or -not $destination -or -not $extension) {
    Write-Error "Config must define 'source', 'destination', and 'extension'."
    exit 1
}

if (-not (Test-Path $source)) {
    Write-Error "Source directory does not exist: $source"
    exit 1
}

# Ensure extension starts with a dot
if (-not $extension.StartsWith(".")) {
    $extension = ".$extension"
}

# Create destination if it doesn't exist
if (-not (Test-Path $destination)) {
    New-Item -ItemType Directory -Path $destination | Out-Null
    Write-Host "Created destination directory: $destination"
}

# Find and copy matching files
$files = Get-ChildItem -Path $source -Filter "*$extension" -File -Recurse

if ($files.Count -eq 0) {
    Write-Host "No '$extension' files found in: $source"
    exit 0
}

foreach ($file in $files) {
    # Preserve relative subfolder structure under destination
    $relativePath = $file.FullName.Substring($source.Length).TrimStart('\','/')
    $destPath = Join-Path $destination $relativePath
    $destDir  = Split-Path $destPath -Parent

    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir | Out-Null
    }

    Copy-Item -Path $file.FullName -Destination $destPath -Force
    Write-Host "Copied: $($file.FullName) -> $destPath"
}

Write-Host "`nDone. $($files.Count) file(s) copied."

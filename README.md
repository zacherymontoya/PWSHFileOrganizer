# PWSHFileOrganizer

A collection of PowerShell scripts for organizing files and folders on Windows. These tools help automate repetitive file management tasks like copying files by extension and bulk-deleting folders by keyword.

## Scripts

### copy-by-extension.ps1

Copies all files of a specified extension from a source directory to a destination directory, preserving the relative folder structure.

**Usage:**

```powershell
.\copy-by-extension.ps1
```

Reads from `config.json` in the same directory. You can also specify a custom config path:

```powershell
.\copy-by-extension.ps1 -ConfigPath "C:\path\to\my-config.json"
```

**Config format (`config.json`):**

```json
{
  "source": "C:\\Users\\YourUsername\\Downloads\\2026",
  "destination": "D:\\2026\\",
  "extension": ".jpg"
}
```

### delete-folders-by-keyword.ps1

Recursively finds and deletes all folders whose name contains a specified keyword (case-insensitive). Prompts for confirmation before deleting.

**Usage:**

```powershell
# Preview what would be deleted (no actual deletion)
.\delete-folders-by-keyword.ps1 -WhatIf

# Run for real (will prompt for confirmation)
.\delete-folders-by-keyword.ps1
```

**Config format (`delete-folders-config.json`):**

```json
{
  "directory": "D:\\YourFolder\\",
  "keyword": "INSTA"
}
```

## Setup

1. Clone the repository:

   ```powershell
   git clone https://github.com/zacherymontoya/PWSHFileOrganizer.git
   cd PWSHFileOrganizer
   ```

2. Create your config files from the examples:

   ```powershell
   Copy-Item config.example.json config.json
   Copy-Item delete-folders-config.example.json delete-folders-config.json
   ```

3. Edit the config files with your local paths and preferences.

4. (If needed) Allow script execution in PowerShell:

   ```powershell
   Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
   ```

## Requirements

- Windows PowerShell 5.1+ or PowerShell 7+
- No external modules required

## Notes

- The `config.json` and `delete-folders-config.json` files are gitignored because they contain machine-specific paths. Use the `.example.json` files as templates.
- `delete-folders-by-keyword.ps1` always asks for confirmation before deleting. Use `-WhatIf` to safely preview matches.

## License

MIT

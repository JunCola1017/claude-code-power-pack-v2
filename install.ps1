# Install claude-code-hooks into %USERPROFILE%\.claude\
# Requires Git Bash on PATH (comes with Git for Windows) for the bash hook scripts to run.

$ErrorActionPreference = "Stop"

$ClaudeDir = if ($env:CLAUDE_DIR) { $env:CLAUDE_DIR } else { Join-Path $env:USERPROFILE ".claude" }
$HooksDir = Join-Path $ClaudeDir "hooks"
$SettingsFile = Join-Path $ClaudeDir "settings.json"
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

# Check Git Bash presence (provides bash + jq).
$bash = Get-Command bash -ErrorAction SilentlyContinue
if (-not $bash) {
    Write-Error "bash not found on PATH. Install Git for Windows (includes Git Bash)."
    exit 1
}

$jq = Get-Command jq -ErrorAction SilentlyContinue
if (-not $jq) {
    Write-Warning "jq not found. Hook scripts require jq. Install with: winget install jqlang.jq"
    Write-Warning "Continuing — hooks will fail silently until jq is installed."
}

# Create hooks directory.
New-Item -ItemType Directory -Force -Path $HooksDir | Out-Null

# Copy hook scripts.
Copy-Item -Path (Join-Path $ScriptDir "hooks\*.sh") -Destination $HooksDir -Force
Write-Output "Installed 6 hook scripts to $HooksDir"

# Back up existing settings.
if (Test-Path $SettingsFile) {
    $Backup = "$SettingsFile.backup-$Timestamp.json"
    Copy-Item $SettingsFile $Backup
    Write-Output "Backed up existing settings to $Backup"
}

# Write new settings.
Copy-Item (Join-Path $ScriptDir "settings.json") $SettingsFile -Force
Write-Output "Wrote new settings to $SettingsFile"

Write-Output ""
Write-Output "Installation complete. Restart Claude Code to apply."
Write-Output "To revert: rename the .backup-*.json file back to settings.json"

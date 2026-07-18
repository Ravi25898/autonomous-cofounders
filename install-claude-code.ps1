Write-Host "Installing Autonomous Cofounders (Claude Code)..." -ForegroundColor Cyan

$targetDir = "$env:USERPROFILE\.claude"
$repoRawUrl = "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/claude-code"
$importLine = '@~/.claude/TEAM_PROTOCOL.md'

# Ensure target directories exist
New-Item -ItemType Directory -Force -Path "$targetDir\agents" | Out-Null

Write-Host "Fetching configuration files..."
Invoke-RestMethod -Uri "$repoRawUrl/TEAM_PROTOCOL.md" -OutFile "$targetDir\TEAM_PROTOCOL.md"
Invoke-RestMethod -Uri "$repoRawUrl/TEAM_DOCUMENTATION.md" -OutFile "$targetDir\TEAM_DOCUMENTATION.md"

Write-Host "Fetching agent definitions..."
Invoke-RestMethod -Uri "$repoRawUrl/agents/developer.md" -OutFile "$targetDir\agents\developer.md"
Invoke-RestMethod -Uri "$repoRawUrl/agents/qa-engineer.md" -OutFile "$targetDir\agents\qa-engineer.md"
Invoke-RestMethod -Uri "$repoRawUrl/agents/code-reviewer.md" -OutFile "$targetDir\agents\code-reviewer.md"
Invoke-RestMethod -Uri "$repoRawUrl/agents/principal-engineer.md" -OutFile "$targetDir\agents\principal-engineer.md"
Invoke-RestMethod -Uri "$repoRawUrl/agents/ui-ux-designer.md" -OutFile "$targetDir\agents\ui-ux-designer.md"

Write-Host "Wiring the protocol into your global CLAUDE.md..."
$claudeMd = "$targetDir\CLAUDE.md"
if (-not (Test-Path $claudeMd)) {
    New-Item -ItemType File -Force -Path $claudeMd | Out-Null
}
$existing = Get-Content -Path $claudeMd -Raw -ErrorAction SilentlyContinue
if ($null -eq $existing -or -not $existing.Contains($importLine)) {
    Add-Content -Path $claudeMd -Value "`n$importLine"
    Write-Host "Added import line to CLAUDE.md."
} else {
    Write-Host "Import line already present in CLAUDE.md -- left untouched."
}

Write-Host "Installation Complete! Autonomous Cofounders are ready." -ForegroundColor Green

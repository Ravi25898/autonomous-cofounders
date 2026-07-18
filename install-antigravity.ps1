Write-Host "Installing Autonomous Cofounders..." -ForegroundColor Cyan

$targetDir = "$env:USERPROFILE\.gemini\config"
$repoRawUrl = "https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/antigravity"

# Ensure target directories exist
New-Item -ItemType Directory -Force -Path "$targetDir\plugins\startup-team\agents\developer" | Out-Null
New-Item -ItemType Directory -Force -Path "$targetDir\plugins\startup-team\agents\qa-engineer" | Out-Null
New-Item -ItemType Directory -Force -Path "$targetDir\plugins\startup-team\agents\code-reviewer" | Out-Null
New-Item -ItemType Directory -Force -Path "$targetDir\plugins\startup-team\agents\principal-engineer" | Out-Null
New-Item -ItemType Directory -Force -Path "$targetDir\plugins\startup-team\agents\ui-ux-designer" | Out-Null

Write-Host "Fetching configuration files..."
Invoke-RestMethod -Uri "$repoRawUrl/AGENTS.md" -OutFile "$targetDir\AGENTS.md"
Invoke-RestMethod -Uri "$repoRawUrl/STARTUP_TEAM_DOCS.md" -OutFile "$targetDir\STARTUP_TEAM_DOCS.md"
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/plugin.json" -OutFile "$targetDir\plugins\startup-team\plugin.json"

Write-Host "Fetching agent skills..."
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/agents/developer/SKILL.md" -OutFile "$targetDir\plugins\startup-team\agents\developer\SKILL.md"
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/agents/qa-engineer/SKILL.md" -OutFile "$targetDir\plugins\startup-team\agents\qa-engineer\SKILL.md"
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/agents/code-reviewer/SKILL.md" -OutFile "$targetDir\plugins\startup-team\agents\code-reviewer\SKILL.md"
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/agents/principal-engineer/SKILL.md" -OutFile "$targetDir\plugins\startup-team\agents\principal-engineer\SKILL.md"
Invoke-RestMethod -Uri "$repoRawUrl/plugins/startup-team/agents/ui-ux-designer/SKILL.md" -OutFile "$targetDir\plugins\startup-team\agents\ui-ux-designer\SKILL.md"

Write-Host "Installation Complete! Autonomous Cofounders are ready." -ForegroundColor Green

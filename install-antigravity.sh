#!/bin/bash

echo -e "\033[0;36mInstalling Autonomous Cofounders...\033[0m"

TARGET_DIR="$HOME/.gemini/config"
REPO_RAW_URL="https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/antigravity"

# Ensure target directories exist
mkdir -p "$TARGET_DIR/plugins/startup-team/agents/developer"
mkdir -p "$TARGET_DIR/plugins/startup-team/agents/qa-engineer"
mkdir -p "$TARGET_DIR/plugins/startup-team/agents/code-reviewer"
mkdir -p "$TARGET_DIR/plugins/startup-team/agents/principal-engineer"
mkdir -p "$TARGET_DIR/plugins/startup-team/agents/ui-ux-designer"

echo "Fetching configuration files..."
curl -sL "$REPO_RAW_URL/AGENTS.md" -o "$TARGET_DIR/AGENTS.md"
curl -sL "$REPO_RAW_URL/STARTUP_TEAM_DOCS.md" -o "$TARGET_DIR/STARTUP_TEAM_DOCS.md"
curl -sL "$REPO_RAW_URL/plugins/startup-team/plugin.json" -o "$TARGET_DIR/plugins/startup-team/plugin.json"

echo "Fetching agent skills..."
curl -sL "$REPO_RAW_URL/plugins/startup-team/agents/developer/SKILL.md" -o "$TARGET_DIR/plugins/startup-team/agents/developer/SKILL.md"
curl -sL "$REPO_RAW_URL/plugins/startup-team/agents/qa-engineer/SKILL.md" -o "$TARGET_DIR/plugins/startup-team/agents/qa-engineer/SKILL.md"
curl -sL "$REPO_RAW_URL/plugins/startup-team/agents/code-reviewer/SKILL.md" -o "$TARGET_DIR/plugins/startup-team/agents/code-reviewer/SKILL.md"
curl -sL "$REPO_RAW_URL/plugins/startup-team/agents/principal-engineer/SKILL.md" -o "$TARGET_DIR/plugins/startup-team/agents/principal-engineer/SKILL.md"
curl -sL "$REPO_RAW_URL/plugins/startup-team/agents/ui-ux-designer/SKILL.md" -o "$TARGET_DIR/plugins/startup-team/agents/ui-ux-designer/SKILL.md"

echo -e "\033[0;32mInstallation Complete! Autonomous Cofounders are ready.\033[0m"

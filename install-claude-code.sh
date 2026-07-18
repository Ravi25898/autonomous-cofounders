#!/bin/bash

echo -e "\033[0;36mInstalling Autonomous Cofounders (Claude Code)...\033[0m"

TARGET_DIR="$HOME/.claude"
REPO_RAW_URL="https://raw.githubusercontent.com/Ravi25898/autonomous-cofounders/master/claude-code"
IMPORT_LINE='@~/.claude/TEAM_PROTOCOL.md'

# Ensure target directories exist
mkdir -p "$TARGET_DIR/agents"

echo "Fetching configuration files..."
curl -sL "$REPO_RAW_URL/TEAM_PROTOCOL.md" -o "$TARGET_DIR/TEAM_PROTOCOL.md"
curl -sL "$REPO_RAW_URL/TEAM_DOCUMENTATION.md" -o "$TARGET_DIR/TEAM_DOCUMENTATION.md"

echo "Fetching agent definitions..."
curl -sL "$REPO_RAW_URL/agents/developer.md" -o "$TARGET_DIR/agents/developer.md"
curl -sL "$REPO_RAW_URL/agents/qa-engineer.md" -o "$TARGET_DIR/agents/qa-engineer.md"
curl -sL "$REPO_RAW_URL/agents/code-reviewer.md" -o "$TARGET_DIR/agents/code-reviewer.md"
curl -sL "$REPO_RAW_URL/agents/principal-engineer.md" -o "$TARGET_DIR/agents/principal-engineer.md"
curl -sL "$REPO_RAW_URL/agents/ui-ux-designer.md" -o "$TARGET_DIR/agents/ui-ux-designer.md"

echo "Wiring the protocol into your global CLAUDE.md..."
touch "$TARGET_DIR/CLAUDE.md"
if ! grep -qF "$IMPORT_LINE" "$TARGET_DIR/CLAUDE.md"; then
  printf '\n%s\n' "$IMPORT_LINE" >> "$TARGET_DIR/CLAUDE.md"
  echo "Added import line to CLAUDE.md."
else
  echo "Import line already present in CLAUDE.md — left untouched."
fi

echo -e "\033[0;32mInstallation Complete! Autonomous Cofounders are ready.\033[0m"

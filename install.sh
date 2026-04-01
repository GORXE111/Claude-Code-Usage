#!/bin/bash
# Quick install script for Claude Code Usage Skill
# Usage: bash install.sh [--global]

set -e

SCOPE="project"
if [ "$1" = "--global" ]; then
    SCOPE="global"
fi

# Install the analyzer tool
echo "Installing claude-usage-analyzer..."
pip install git+https://github.com/CookiRui/claude-usage-analyzer.git

# Install the skill
if [ "$SCOPE" = "global" ]; then
    TARGET="$HOME/.claude/commands"
else
    TARGET=".claude/commands"
fi

mkdir -p "$TARGET"
cp "$(dirname "$0")/skill/usage.md" "$TARGET/usage.md"

echo ""
echo "Done! Skill installed to: $TARGET/usage.md"
echo "Use '/usage' in Claude Code to analyze your usage."

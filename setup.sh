#!/bin/bash

# Cursor Workflow System - Setup Script
# Usage: ./setup.sh /path/to/your/project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Check if target directory is provided
if [ -z "$1" ]; then
    echo -e "${RED}Error: Please provide target project directory${NC}"
    echo "Usage: ./setup.sh /path/to/your/project"
    exit 1
fi

TARGET_DIR="$1"

# Check if target directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo -e "${RED}Error: Directory $TARGET_DIR does not exist${NC}"
    exit 1
fi

echo -e "${GREEN}🚀 Setting up Cursor Workflow System v1.2.0...${NC}"
echo "Target: $TARGET_DIR"

# Create cursor directory
echo -e "${YELLOW}Creating cursor/ directory...${NC}"
mkdir -p "$TARGET_DIR/cursor"
mkdir -p "$TARGET_DIR/cursor/scripts"
mkdir -p "$TARGET_DIR/cursor/hooks"

# Copy cursor files
echo -e "${YELLOW}Copying workflow files...${NC}"
cp "$SCRIPT_DIR/cursor/"*.md "$TARGET_DIR/cursor/" 2>/dev/null || {
    # If cursor/ doesn't exist in script dir, copy from parent
    cp "$SCRIPT_DIR/../cursor/"*.md "$TARGET_DIR/cursor/"
}

# Copy scripts
echo -e "${YELLOW}Copying utility scripts...${NC}"
if [ -d "$SCRIPT_DIR/scripts" ]; then
    cp "$SCRIPT_DIR/scripts/"*.sh "$TARGET_DIR/cursor/scripts/" 2>/dev/null
    chmod +x "$TARGET_DIR/cursor/scripts/"*.sh
fi

# Copy hooks
echo -e "${YELLOW}Copying git hooks...${NC}"
if [ -d "$SCRIPT_DIR/hooks" ]; then
    cp "$SCRIPT_DIR/hooks/"* "$TARGET_DIR/cursor/hooks/" 2>/dev/null
    chmod +x "$TARGET_DIR/cursor/hooks/"*
fi

# Create docs structure
echo -e "${YELLOW}Creating docs/ structure...${NC}"
mkdir -p "$TARGET_DIR/docs/git"
mkdir -p "$TARGET_DIR/docs/templates"
mkdir -p "$TARGET_DIR/docs/requirements"
mkdir -p "$TARGET_DIR/docs/research"
mkdir -p "$TARGET_DIR/docs/plans"
mkdir -p "$TARGET_DIR/docs/decisions"
mkdir -p "$TARGET_DIR/docs/validation"
mkdir -p "$TARGET_DIR/docs/release_notes"
mkdir -p "$TARGET_DIR/docs/code_documentation"
mkdir -p "$TARGET_DIR/docs/frontend"

# Copy templates
echo -e "${YELLOW}Copying document templates...${NC}"
if [ -d "$SCRIPT_DIR/docs/templates" ]; then
    cp "$SCRIPT_DIR/docs/templates/"*.md "$TARGET_DIR/docs/templates/"
elif [ -d "$SCRIPT_DIR/../docs/templates" ]; then
    cp "$SCRIPT_DIR/../docs/templates/"*.md "$TARGET_DIR/docs/templates/"
else
    echo -e "${YELLOW}Warning: Templates not found, skipping...${NC}"
fi

# Copy .cursorrules
echo -e "${YELLOW}Creating .cursorrules...${NC}"
if [ -f "$SCRIPT_DIR/.cursorrules.template" ]; then
    cp "$SCRIPT_DIR/.cursorrules.template" "$TARGET_DIR/.cursorrules"
elif [ -f "$SCRIPT_DIR/../.cursorrules" ]; then
    cp "$SCRIPT_DIR/../.cursorrules" "$TARGET_DIR/.cursorrules"
fi

# Copy subagents (.cursor/agents/)
echo -e "${YELLOW}Copying subagents...${NC}"
if [ -d "$SCRIPT_DIR/.cursor/agents" ]; then
    mkdir -p "$TARGET_DIR/.cursor/agents"
    cp "$SCRIPT_DIR/.cursor/agents/"*.md "$TARGET_DIR/.cursor/agents/" 2>/dev/null || true
    echo -e "${GREEN}✅ Copied $(ls -1 "$TARGET_DIR/.cursor/agents/"*.md 2>/dev/null | wc -l | tr -d ' ') subagent files${NC}"
elif [ -d "$SCRIPT_DIR/../.cursor/agents" ]; then
    mkdir -p "$TARGET_DIR/.cursor/agents"
    cp "$SCRIPT_DIR/../.cursor/agents/"*.md "$TARGET_DIR/.cursor/agents/" 2>/dev/null || true
    echo -e "${GREEN}✅ Copied $(ls -1 "$TARGET_DIR/.cursor/agents/"*.md 2>/dev/null | wc -l | tr -d ' ') subagent files${NC}"
else
    echo -e "${YELLOW}Warning: Subagents not found, skipping...${NC}"
fi

# Update project name in .cursorrules
PROJECT_NAME=$(basename "$TARGET_DIR")
if [ -f "$TARGET_DIR/.cursorrules" ]; then
    sed -i '' "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "$TARGET_DIR/.cursorrules" 2>/dev/null || \
    sed -i "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "$TARGET_DIR/.cursorrules"
fi

echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo "Files created:"
echo "  - $TARGET_DIR/cursor/ (workflow files)"
echo "  - $TARGET_DIR/.cursor/agents/ (subagents - Cursor 2.4+)"
echo "  - $TARGET_DIR/cursor/scripts/ (utility scripts)"
echo "  - $TARGET_DIR/cursor/hooks/ (git hooks)"
echo "  - $TARGET_DIR/docs/templates/ (document templates)"
echo "  - $TARGET_DIR/docs/{requirements,research,plans,...} (output folders)"
echo "  - $TARGET_DIR/.cursorrules (Cursor configuration)"
echo ""

# Prompt to install git hooks
if [ -d "$TARGET_DIR/.git" ]; then
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Git repository detected!${NC}"
    echo ""
    echo "Git hooks enable:"
    echo "  • Auto-changelog on git pull"
    echo "  • Pre-commit checks"
    echo "  • Branch switch reminders"
    echo ""
    read -p "Install git hooks now? (Y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        echo ""
        cd "$TARGET_DIR" && ./cursor/scripts/install-hooks.sh
    else
        echo -e "${YELLOW}Skipped. Run later: ./cursor/scripts/install-hooks.sh${NC}"
    fi
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
else
    echo -e "${YELLOW}Note: No .git folder found. Run 'git init' first, then:${NC}"
    echo "  ./cursor/scripts/install-hooks.sh"
    echo ""
fi

echo -e "${YELLOW}Useful scripts:${NC}"
echo "  - ./cursor/scripts/sync-review.sh    # Check repo changes"
echo "  - ./cursor/scripts/auto-version.sh   # Bump version"
echo "  - ./cursor/scripts/install-hooks.sh  # Install git hooks"
echo ""
echo -e "${GREEN}Happy coding! 🎉${NC}"


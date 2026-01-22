#!/bin/bash

# Install Git Hooks Script
# Installs pre-commit and other hooks for the workflow system

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
HOOKS_DIR="$SCRIPT_DIR/../hooks"

# Find git hooks directory
if [ -d ".git/hooks" ]; then
    GIT_HOOKS_DIR=".git/hooks"
elif [ -d "../../.git/hooks" ]; then
    GIT_HOOKS_DIR="../../.git/hooks"
else
    echo -e "${RED}Error: Not in a git repository${NC}"
    exit 1
fi

echo -e "${YELLOW}🔧 Installing Git Hooks...${NC}"
echo "Hooks directory: $GIT_HOOKS_DIR"
echo ""

# Install pre-commit hook
if [ -f "$HOOKS_DIR/pre-commit" ]; then
    cp "$HOOKS_DIR/pre-commit" "$GIT_HOOKS_DIR/pre-commit"
    chmod +x "$GIT_HOOKS_DIR/pre-commit"
    echo -e "${GREEN}✅ Installed pre-commit hook${NC}"
else
    echo -e "${YELLOW}⚠️  pre-commit hook not found in $HOOKS_DIR${NC}"
fi

# Install post-merge hook
if [ -f "$HOOKS_DIR/post-merge" ]; then
    cp "$HOOKS_DIR/post-merge" "$GIT_HOOKS_DIR/post-merge"
    chmod +x "$GIT_HOOKS_DIR/post-merge"
    echo -e "${GREEN}✅ Installed post-merge hook${NC}"
else
    echo -e "${YELLOW}⚠️  post-merge hook not found in $HOOKS_DIR${NC}"
fi

# Create post-checkout hook
cat > "$GIT_HOOKS_DIR/post-checkout" << 'EOF'
#!/bin/bash

# Post-checkout hook: Remind about sync review on branch switch
PREV_HEAD=$1
NEW_HEAD=$2
BRANCH_SWITCH=$3

if [ "$BRANCH_SWITCH" = "1" ]; then
    echo ""
    echo "📍 Switched branch. Consider running sync-review to check for changes."
fi
EOF
chmod +x "$GIT_HOOKS_DIR/post-checkout"
echo -e "${GREEN}✅ Installed post-checkout hook${NC}"

echo ""
echo -e "${GREEN}🎉 All hooks installed successfully!${NC}"
echo ""
echo "Installed hooks:"
echo "  - pre-commit: Checks for changelog updates"
echo "  - post-merge: Shows changes after git pull"
echo "  - post-checkout: Reminds about sync review on branch switch"
echo ""
echo "To uninstall, remove the hooks from $GIT_HOOKS_DIR"


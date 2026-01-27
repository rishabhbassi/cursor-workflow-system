#!/bin/bash
# Subagents Approach Switcher
# Usage: ./switch.sh [current|old]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CURSOR_AGENTS_DIR=".cursor/agents"
CONFIG_FILE="$SCRIPT_DIR/.subagents-config.md"

echo "🔄 Subagents Approach Switcher"
echo "================================"
echo ""

# Check current status
if [ -d "$CURSOR_AGENTS_DIR" ] && [ -f "$CURSOR_AGENTS_DIR/critique.md" ]; then
    CURRENT_APPROACH="native"
    echo "✅ Current: Native Subagents (Active)"
else
    CURRENT_APPROACH="none"
    echo "⚠️  No subagents found"
fi

echo ""

# Get target approach
TARGET="${1:-current}"

if [ "$TARGET" = "current" ] || [ "$TARGET" = "native" ]; then
    echo "📦 Switching to: Native Subagents (Current)"
    echo ""
    
    # Check if native subagents exist
    if [ ! -d "$CURSOR_AGENTS_DIR" ]; then
        echo "❌ Error: .cursor/agents/ directory not found"
        echo "   Please ensure subagent files are in .cursor/agents/"
        exit 1
    fi
    
    if [ ! -f "$CURSOR_AGENTS_DIR/critique.md" ]; then
        echo "❌ Error: Subagent files not found"
        echo "   Expected: .cursor/agents/*.md"
        exit 1
    fi
    
    echo "✅ Native subagents found"
    echo "✅ Approach: Native Subagents (Cursor 2.4+)"
    echo "✅ Status: Active"
    echo ""
    echo "📚 Documentation: cursor/subagents/current/README.md"
    
elif [ "$TARGET" = "old" ] || [ "$TARGET" = "archive" ]; then
    echo "⚠️  Switching to: Old Approach (Deprecated)"
    echo ""
    echo "⚠️  WARNING: Old approaches are deprecated and may not work"
    echo "   with Cursor 2.4+"
    echo ""
    echo "📚 See: cursor/subagents/archive/README.md"
    echo "📚 See: cursor/subagents/SWITCHING_GUIDE.md"
    
else
    echo "❌ Unknown approach: $TARGET"
    echo ""
    echo "Usage: ./switch.sh [current|old]"
    echo ""
    echo "Options:"
    echo "  current  - Use native subagents (recommended)"
    echo "  old      - Use old approach (deprecated)"
    exit 1
fi

echo ""
echo "✅ Switch complete"

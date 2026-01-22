#!/bin/bash
# Auto-Changelog Generator
# Automatically appends pulled changes to CHANGELOG.md with author info

set -e

CHANGELOG="CHANGELOG.md"
TEMP_FILE=".changelog_temp"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${YELLOW}📝 Auto-Changelog: Detecting new changes...${NC}"

# Get the previous HEAD (before pull)
PREV_HEAD=$(git reflog show HEAD@{1} --format=%H 2>/dev/null | head -1)
CURR_HEAD=$(git rev-parse HEAD)

if [ -z "$PREV_HEAD" ] || [ "$PREV_HEAD" = "$CURR_HEAD" ]; then
    echo -e "${BLUE}ℹ️  No new commits to log.${NC}"
    exit 0
fi

# Count new commits
NEW_COMMITS=$(git log --oneline "$PREV_HEAD..$CURR_HEAD" 2>/dev/null | wc -l | tr -d ' ')

if [ "$NEW_COMMITS" -eq 0 ]; then
    echo -e "${BLUE}ℹ️  No new commits to log.${NC}"
    exit 0
fi

echo -e "${GREEN}Found $NEW_COMMITS new commit(s)${NC}"

# Get current date
DATE=$(date +"%Y-%m-%d")
TIME=$(date +"%H:%M")

# Generate changelog entry
{
    echo ""
    echo "## [Pull: $DATE $TIME] - Incoming Changes"
    echo ""
    echo "### Commits Pulled"
    echo ""
    
    # Get commits with author
    git log --format="- **%s** - *%an* (%h)" "$PREV_HEAD..$CURR_HEAD" | while read line; do
        echo "$line"
    done
    
    echo ""
    echo "### Files Changed"
    echo ""
    echo "\`\`\`"
    git diff --stat "$PREV_HEAD..$CURR_HEAD" | tail -20
    echo "\`\`\`"
    echo ""
    echo "---"
} > "$TEMP_FILE"

# Check if CHANGELOG.md exists
if [ ! -f "$CHANGELOG" ]; then
    echo "# Changelog" > "$CHANGELOG"
    echo "" >> "$CHANGELOG"
    echo "All notable changes to this project will be documented in this file." >> "$CHANGELOG"
    echo "" >> "$CHANGELOG"
    echo "---" >> "$CHANGELOG"
fi

# Append new entries after the header (line 6)
if [ -f "$CHANGELOG" ]; then
    # Find the line after the first "---" to insert new content
    HEAD_LINES=$(grep -n "^---$" "$CHANGELOG" | head -1 | cut -d: -f1)
    
    if [ -n "$HEAD_LINES" ]; then
        # Insert after the first separator
        head -n "$HEAD_LINES" "$CHANGELOG" > "${CHANGELOG}.new"
        cat "$TEMP_FILE" >> "${CHANGELOG}.new"
        tail -n +$((HEAD_LINES + 1)) "$CHANGELOG" >> "${CHANGELOG}.new"
        mv "${CHANGELOG}.new" "$CHANGELOG"
    else
        # No separator found, append at end
        cat "$TEMP_FILE" >> "$CHANGELOG"
    fi
fi

rm -f "$TEMP_FILE"

echo -e "${GREEN}✅ CHANGELOG.md updated with $NEW_COMMITS commit(s)${NC}"
echo ""
echo -e "${BLUE}Preview of added entry:${NC}"
echo "---"
git log --format="  • %s (%an)" "$PREV_HEAD..$CURR_HEAD" | head -5
if [ "$NEW_COMMITS" -gt 5 ]; then
    echo "  ... and $((NEW_COMMITS - 5)) more"
fi
echo "---"


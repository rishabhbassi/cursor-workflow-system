#!/bin/bash

# Sync Review Script
# Shows repository changes since last session/pull
# Usage: ./sync-review.sh [branch]

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

BRANCH=${1:-main}

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║              📥 REPOSITORY SYNC REVIEW                     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Fetch latest from remote
echo -e "${YELLOW}Fetching latest changes from origin...${NC}"
git fetch origin $BRANCH 2>/dev/null || {
    echo -e "${RED}Failed to fetch from origin. Are you online?${NC}"
    exit 1
}

# Check for incoming changes
INCOMING=$(git log HEAD..origin/$BRANCH --oneline 2>/dev/null)
OUTGOING=$(git log origin/$BRANCH..HEAD --oneline 2>/dev/null)

# Current branch info
CURRENT_BRANCH=$(git branch --show-current)
LAST_COMMIT=$(git log -1 --pretty=format:"%h - %s (%an, %ar)")

echo -e "${CYAN}📍 Current Status:${NC}"
echo -e "   Branch: ${GREEN}$CURRENT_BRANCH${NC}"
echo -e "   Latest: $LAST_COMMIT"
echo ""

# Show incoming changes
if [ -n "$INCOMING" ]; then
    INCOMING_COUNT=$(echo "$INCOMING" | wc -l | tr -d ' ')
    echo -e "${YELLOW}📥 Incoming Changes ($INCOMING_COUNT commits):${NC}"
    echo ""
    
    # Show commits with authors
    git log HEAD..origin/$BRANCH --pretty=format:"   ${GREEN}%h${NC} ${YELLOW}(%an)${NC}: %s" 2>/dev/null
    echo ""
    echo ""
    
    # Show files changed
    echo -e "${CYAN}📁 Files Modified:${NC}"
    git diff --stat HEAD..origin/$BRANCH 2>/dev/null | head -20 | sed 's/^/   /'
    echo ""
    
    # Show authors summary
    echo -e "${CYAN}👥 Contributors:${NC}"
    git log HEAD..origin/$BRANCH --pretty=format:"%an" 2>/dev/null | sort | uniq -c | sort -rn | sed 's/^/   /'
    echo ""
    
    # Impact assessment
    echo -e "${CYAN}⚡ Impact Assessment:${NC}"
    
    # Check for critical file changes
    CRITICAL_FILES=$(git diff --name-only HEAD..origin/$BRANCH 2>/dev/null | grep -E "(requirements|package|config|\.env|migration)" || true)
    if [ -n "$CRITICAL_FILES" ]; then
        echo -e "   ${RED}🔴 HIGH IMPACT${NC} - Critical files changed:"
        echo "$CRITICAL_FILES" | sed 's/^/      - /'
    fi
    
    # Check for workflow changes
    WORKFLOW_CHANGES=$(git diff --name-only HEAD..origin/$BRANCH 2>/dev/null | grep -E "cursor/|\.cursorrules" || true)
    if [ -n "$WORKFLOW_CHANGES" ]; then
        echo -e "   ${YELLOW}🟡 MEDIUM IMPACT${NC} - Workflow system updated:"
        echo "$WORKFLOW_CHANGES" | sed 's/^/      - /'
    fi
    
    # Check for test changes
    TEST_CHANGES=$(git diff --name-only HEAD..origin/$BRANCH 2>/dev/null | grep -E "test_|_test\.|\.test\." || true)
    if [ -n "$TEST_CHANGES" ]; then
        echo -e "   ${GREEN}🟢 LOW IMPACT${NC} - Test files updated"
    fi
    
    if [ -z "$CRITICAL_FILES" ] && [ -z "$WORKFLOW_CHANGES" ]; then
        echo -e "   ${GREEN}🟢 LOW IMPACT${NC} - Standard code changes"
    fi
    
    echo ""
    echo -e "${BLUE}────────────────────────────────────────────────────────────${NC}"
    echo ""
    echo -e "To pull these changes: ${GREEN}git pull origin $BRANCH${NC}"
    echo ""
    
else
    echo -e "${GREEN}✅ No incoming changes - you're up to date!${NC}"
    echo ""
fi

# Show outgoing changes (unpushed)
if [ -n "$OUTGOING" ]; then
    OUTGOING_COUNT=$(echo "$OUTGOING" | wc -l | tr -d ' ')
    echo -e "${CYAN}📤 Unpushed Local Changes ($OUTGOING_COUNT commits):${NC}"
    echo "$OUTGOING" | sed 's/^/   /'
    echo ""
    echo -e "To push: ${GREEN}git push origin $CURRENT_BRANCH${NC}"
    echo ""
fi

# Check for uncommitted changes
UNCOMMITTED=$(git status --porcelain)
if [ -n "$UNCOMMITTED" ]; then
    echo -e "${YELLOW}📝 Uncommitted Local Changes:${NC}"
    echo "$UNCOMMITTED" | head -10 | sed 's/^/   /'
    UNCOMMITTED_COUNT=$(echo "$UNCOMMITTED" | wc -l | tr -d ' ')
    if [ "$UNCOMMITTED_COUNT" -gt 10 ]; then
        echo "   ... and $((UNCOMMITTED_COUNT - 10)) more files"
    fi
    echo ""
fi

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                    END OF SYNC REVIEW                      ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"


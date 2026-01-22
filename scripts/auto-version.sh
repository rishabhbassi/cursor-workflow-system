#!/bin/bash

# Auto-Version Script
# Automatically manages version numbers based on commit history
# Usage: ./auto-version.sh [major|minor|patch|auto]

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Version file (customize as needed)
VERSION_FILE="VERSION"
CHANGELOG_FILE="CHANGELOG.md"

# Get current version
get_current_version() {
    if [ -f "$VERSION_FILE" ]; then
        cat "$VERSION_FILE"
    else
        echo "0.0.0"
    fi
}

# Parse version into components
parse_version() {
    local version=$1
    IFS='.' read -ra PARTS <<< "$version"
    MAJOR=${PARTS[0]:-0}
    MINOR=${PARTS[1]:-0}
    PATCH=${PARTS[2]:-0}
}

# Bump version
bump_version() {
    local bump_type=$1
    local current=$(get_current_version)
    parse_version "$current"
    
    case $bump_type in
        major)
            MAJOR=$((MAJOR + 1))
            MINOR=0
            PATCH=0
            ;;
        minor)
            MINOR=$((MINOR + 1))
            PATCH=0
            ;;
        patch)
            PATCH=$((PATCH + 1))
            ;;
        *)
            echo -e "${RED}Invalid bump type: $bump_type${NC}"
            exit 1
            ;;
    esac
    
    echo "${MAJOR}.${MINOR}.${PATCH}"
}

# Detect bump type from commit messages
detect_bump_type() {
    local last_tag=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
    local range=""
    
    if [ -n "$last_tag" ]; then
        range="${last_tag}..HEAD"
    else
        range="HEAD~10..HEAD"
    fi
    
    # Check commit messages for conventional commits
    if git log $range --oneline 2>/dev/null | grep -qiE "BREAKING|!:"; then
        echo "major"
    elif git log $range --oneline 2>/dev/null | grep -qiE "^feat|^feature|^add"; then
        echo "minor"
    else
        echo "patch"
    fi
}

# Get changes since last version
get_changes() {
    local last_tag=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
    
    if [ -n "$last_tag" ]; then
        echo "## Changes since $last_tag"
        echo ""
        git log ${last_tag}..HEAD --pretty=format:"- %s (%an)" 2>/dev/null || echo "No changes found"
    else
        echo "## Recent Changes"
        echo ""
        git log --oneline -10 --pretty=format:"- %s (%an)" 2>/dev/null || echo "No commits found"
    fi
}

# Generate changelog entry
generate_changelog_entry() {
    local new_version=$1
    local date=$(date +%Y-%m-%d)
    
    echo ""
    echo "## [$new_version] - $date"
    echo ""
    
    # Group by type if using conventional commits
    local last_tag=$(git describe --tags --abbrev=0 2>/dev/null || echo "")
    local range=""
    
    if [ -n "$last_tag" ]; then
        range="${last_tag}..HEAD"
    else
        range="HEAD~10..HEAD"
    fi
    
    # Added
    local added=$(git log $range --oneline 2>/dev/null | grep -iE "^[a-f0-9]+ (feat|add|new)" || true)
    if [ -n "$added" ]; then
        echo "### Added"
        echo "$added" | sed 's/^[a-f0-9]* /- /'
        echo ""
    fi
    
    # Changed
    local changed=$(git log $range --oneline 2>/dev/null | grep -iE "^[a-f0-9]+ (change|update|refactor)" || true)
    if [ -n "$changed" ]; then
        echo "### Changed"
        echo "$changed" | sed 's/^[a-f0-9]* /- /'
        echo ""
    fi
    
    # Fixed
    local fixed=$(git log $range --oneline 2>/dev/null | grep -iE "^[a-f0-9]+ (fix|bug)" || true)
    if [ -n "$fixed" ]; then
        echo "### Fixed"
        echo "$fixed" | sed 's/^[a-f0-9]* /- /'
        echo ""
    fi
    
    # All other commits
    echo "### Other"
    git log $range --pretty=format:"- %s (%an)" 2>/dev/null | head -20 || echo "- No other changes"
    echo ""
}

# Main script
main() {
    local bump_type=${1:-auto}
    
    echo -e "${BLUE}🔢 Auto-Version Script${NC}"
    echo ""
    
    # Get current version
    local current_version=$(get_current_version)
    echo -e "Current version: ${YELLOW}$current_version${NC}"
    
    # Detect or use specified bump type
    if [ "$bump_type" = "auto" ]; then
        bump_type=$(detect_bump_type)
        echo -e "Detected bump type: ${YELLOW}$bump_type${NC}"
    else
        echo -e "Specified bump type: ${YELLOW}$bump_type${NC}"
    fi
    
    # Calculate new version
    local new_version=$(bump_version "$bump_type")
    echo -e "New version: ${GREEN}$new_version${NC}"
    echo ""
    
    # Show changes
    echo -e "${BLUE}📝 Changes to include:${NC}"
    get_changes
    echo ""
    
    # Confirm
    read -p "Proceed with version bump? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}Aborted${NC}"
        exit 0
    fi
    
    # Update VERSION file
    echo "$new_version" > "$VERSION_FILE"
    echo -e "${GREEN}✅ Updated $VERSION_FILE${NC}"
    
    # Generate changelog entry
    local changelog_entry=$(generate_changelog_entry "$new_version")
    
    # Prepend to CHANGELOG.md (after header)
    if [ -f "$CHANGELOG_FILE" ]; then
        # Create temp file with new entry
        head -n 2 "$CHANGELOG_FILE" > "${CHANGELOG_FILE}.tmp"
        echo "$changelog_entry" >> "${CHANGELOG_FILE}.tmp"
        tail -n +3 "$CHANGELOG_FILE" >> "${CHANGELOG_FILE}.tmp"
        mv "${CHANGELOG_FILE}.tmp" "$CHANGELOG_FILE"
    else
        echo "# Changelog" > "$CHANGELOG_FILE"
        echo "" >> "$CHANGELOG_FILE"
        echo "$changelog_entry" >> "$CHANGELOG_FILE"
    fi
    echo -e "${GREEN}✅ Updated $CHANGELOG_FILE${NC}"
    
    # Git operations
    echo ""
    read -p "Stage and commit version bump? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add "$VERSION_FILE" "$CHANGELOG_FILE"
        git commit -m "chore: bump version to $new_version"
        echo -e "${GREEN}✅ Committed version bump${NC}"
        
        read -p "Create git tag v$new_version? (y/N): " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            git tag -a "v$new_version" -m "Release v$new_version"
            echo -e "${GREEN}✅ Created tag v$new_version${NC}"
        fi
    fi
    
    echo ""
    echo -e "${GREEN}🎉 Version bumped to $new_version${NC}"
}

# Show help
if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
    echo "Auto-Version Script"
    echo ""
    echo "Usage: $0 [major|minor|patch|auto]"
    echo ""
    echo "Options:"
    echo "  major  - Bump major version (X.0.0) for breaking changes"
    echo "  minor  - Bump minor version (x.Y.0) for new features"
    echo "  patch  - Bump patch version (x.y.Z) for bug fixes"
    echo "  auto   - Detect bump type from commit messages (default)"
    echo ""
    echo "Commit message conventions for auto-detection:"
    echo "  BREAKING or !: → major"
    echo "  feat/add/new   → minor"
    echo "  fix/bug        → patch"
    exit 0
fi

main "$@"


#!/bin/bash

# OpenCode Skill Improver Installation Script
# This script installs the skill-improver skill to your OpenCode installation

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
SKILL_NAME="skill-improver"
OPENCODE_DIR="$HOME/.config/opencode"
SKILLS_DIR="$OPENCODE_DIR/skills"
BACKUP_DIR="$SKILLS_DIR/backup_$(date +%Y%m%d_%H%M%S)"

echo -e "${GREEN}OpenCode Skill Improver Installation${NC}"
echo "=========================================="

# Check if OpenCode is installed
if [ ! -d "$OPENCODE_DIR" ]; then
    echo -e "${RED}Error: OpenCode directory not found at $OPENCODE_DIR${NC}"
    echo "Please make sure OpenCode is installed and configured."
    exit 1
fi

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Backup existing skill if it exists
if [ -d "$SKILLS_DIR/$SKILL_NAME" ]; then
    echo -e "${YELLOW}Existing skill found. Creating backup...${NC}"
    mkdir -p "$BACKUP_DIR"
    cp -r "$SKILLS_DIR/$SKILL_NAME" "$BACKUP_DIR/"
    echo -e "${GREEN}Backup created at: $BACKUP_DIR/$SKILL_NAME${NC}"
fi

# Copy skill files
echo "Installing $SKILL_NAME..."
cp -r "$(dirname "$0")" "$SKILLS_DIR/$SKILL_NAME"

# Verify installation
if [ -f "$SKILLS_DIR/$SKILL_NAME/SKILL.md" ]; then
    echo -e "${GREEN}✓ Installation successful!${NC}"
    echo ""
    echo "The skill has been installed to: $SKILLS_DIR/$SKILL_NAME"
    echo ""
    echo "To use the skill, start OpenCode and say:"
    echo "  'Improve my skills'"
    echo "  'Evaluate all skills'"
    echo "  'Fix skill issues'"
    echo ""
    echo "For more information, see the README.md file."
else
    echo -e "${RED}✗ Installation failed!${NC}"
    echo "Please check the permissions and try again."
    exit 1
fi

# Optional: Run validation script if it exists
if [ -f "$SKILLS_DIR/$SKILL_NAME/scripts/verify-update.sh" ]; then
    echo ""
    echo "Running validation..."
    bash "$SKILLS_DIR/$SKILL_NAME/scripts/verify-update.sh"
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
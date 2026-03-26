#!/bin/bash

# OpenCode Skill Improver Validation Script
# This script validates the skill structure and content

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}OpenCode Skill Improver Validation${NC}"
echo "=========================================="

# Check if we're in the right directory
if [ ! -f "SKILL.md" ]; then
    echo -e "${RED}Error: SKILL.md not found. Please run this script from the skill directory.${NC}"
    exit 1
fi

# Validate SKILL.md structure
echo "1. Validating SKILL.md structure..."

# Check YAML frontmatter
if head -n 10 SKILL.md | grep -q "^---"; then
    echo -e "${GREEN}  ✓ YAML frontmatter found${NC}"
else
    echo -e "${RED}  ✗ Missing YAML frontmatter${NC}"
    exit 1
fi

# Check required fields
if head -n 20 SKILL.md | grep -q "^name:"; then
    echo -e "${GREEN}  ✓ name field found${NC}"
else
    echo -e "${RED}  ✗ Missing name field${NC}"
    exit 1
fi

if head -n 30 SKILL.md | grep -q "^description:"; then
    echo -e "${GREEN}  ✓ description field found${NC}"
else
    echo -e "${RED}  ✗ Missing description field${NC}"
    exit 1
fi

# Check file structure
echo ""
echo "2. Checking file structure..."

# Required directories
required_dirs=("examples" "references")
for dir in "${required_dirs[@]}"; do
    if [ -d "$dir" ]; then
        echo -e "${GREEN}  ✓ $dir/ directory exists${NC}"
    else
        echo -e "${RED}  ✗ $dir/ directory missing${NC}"
        exit 1
    fi
done

# Required files
required_files=("README.md" "LICENSE" "CHANGELOG.md")
for file in "${required_files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}  ✓ $file exists${NC}"
    else
        echo -e "${RED}  ✗ $file missing${NC}"
        exit 1
    fi
done

# Check reference files
echo ""
echo "3. Checking reference files..."

reference_files=(
    "references/error-handling.md"
    "references/improvement-patterns.md"
    "references/merge-strategies.md"
    "references/plan-format.md"
    "references/safety-guidelines.md"
    "references/scoring-rubric.md"
    "references/supported-updates.md"
)

for file in "${reference_files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}  ✓ $file exists${NC}"
    else
        echo -e "${YELLOW}  ⚠ $file missing (optional)${NC}"
    fi
done

# Check example files
echo ""
echo "4. Checking example files..."

example_files=(
    "examples/improvement-log-example.md"
    "examples/improvement-plan-example.md"
    "examples/update-report-example.md"
)

for file in "${example_files[@]}"; do
    if [ -f "$file" ]; then
        echo -e "${GREEN}  ✓ $file exists${NC}"
    else
        echo -e "${YELLOW}  ⚠ $file missing (optional)${NC}"
    fi
done

# Check scripts
echo ""
echo "5. Checking scripts..."

if [ -d "scripts" ]; then
    echo -e "${GREEN}  ✓ scripts/ directory exists${NC}"
    
    # Check if scripts are executable
    for script in scripts/*.sh; do
        if [ -f "$script" ]; then
            if [ -x "$script" ]; then
                echo -e "${GREEN}  ✓ $script is executable${NC}"
            else
                echo -e "${YELLOW}  ⚠ $script is not executable${NC}"
            fi
        fi
    done
else
    echo -e "${YELLOW}  ⚠ scripts/ directory missing (optional)${NC}"
fi

# Validate Markdown content
echo ""
echo "6. Validating Markdown content..."

# Check for broken links (basic check)
echo "  Checking for common Markdown issues..."

# Count lines in SKILL.md
line_count=$(wc -l < SKILL.md)
echo -e "${GREEN}  ✓ SKILL.md has $line_count lines${NC}"

# Check for trigger phrases
if grep -q "This skill should be used when" SKILL.md; then
    echo -e "${GREEN}  ✓ Trigger phrases found${NC}"
else
    echo -e "${YELLOW}  ⚠ No trigger phrases found${NC}"
fi

# Final summary
echo ""
echo "=========================================="
echo -e "${GREEN}✓ Validation completed successfully!${NC}"
echo ""
echo "The skill structure is valid and ready for use."
echo ""
echo "To install the skill locally:"
echo "  ./install.sh"
echo ""
echo "To test the skill:"
echo "  opencode run 'Improve my skills'"
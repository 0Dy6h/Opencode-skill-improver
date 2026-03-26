---
name: Skill Improver
description: |
  This skill should be used when the user asks to "improve skills", "evaluate all skills",
  "fix skill issues", "review and improve skills", "apply skill improvements",
  "改进skills", "评估所有skills", "检查skill质量", "优化skills", "修复skill问题",
  "全面审查skills", "skills需要改进吗", or mentions skill quality improvement.
  Provides systematic workflow for evaluating, proposing, and implementing
  improvements to existing skills.
version: 2.0.0
---

# Skill Improver

A systematic workflow for evaluating, proposing, and safely implementing improvements to existing OpenCode skills.

## Overview

This skill provides an end-to-end workflow:

```
Discover skills → Evaluate quality → Propose improvements → Implement safely → Document changes
```

It integrates with `skill-quality-reviewer` for scoring and `skill-development` for best practices.

## When to Use

### ✅ USE when

- User asks to improve, optimize, or fix existing skills
- User wants a quality assessment of all available skills
- User wants to apply improvements from a quality review report
- User mentions skill performance issues

### ❌ DO NOT USE when

- Creating a brand new skill (use `skill-development`)
- Writing first-time documentation (use `doc-coauthoring`)
- The task is about plugins, agents, or commands (use `plugin-structure`)

## Evaluation Framework

Evaluate each skill across 5 dimensions. See `references/scoring-rubric.md` for detailed criteria.

### Dimension 1: Content Depth (30%)

| Score | Criteria |
|-------|----------|
| 5 | Comprehensive, covers edge cases, deep technical detail |
| 4 | Good coverage, minor gaps |
| 3 | Adequate but superficial in places |
| 2 | Significant gaps, hard to follow |
| 1 | Too thin to be useful |

### Dimension 2: Trigger Quality (20%)

| Score | Criteria |
|-------|----------|
| 5 | Multiple specific phrases, third-person, covers all use cases |
| 4 | Good triggers, minor gaps |
| 3 | Basic triggers present |
| 2 | Vague or missing triggers |
| 1 | No usable triggers |

### Dimension 3: Structure & Organization (20%)

| Score | Criteria |
|-------|----------|
| 5 | Progressive disclosure, clear hierarchy, well-referenced |
| 4 | Good structure, minor issues |
| 3 | Acceptable organization |
| 2 | Confusing structure |
| 1 | No clear organization |

### Dimension 4: Practical Utility (15%)

| Score | Criteria |
|-------|----------|
| 5 | Immediately actionable, clear workflows, complete examples |
| 4 | Useful with minor adaptation |
| 3 | Requires some effort to apply |
| 2 | Hard to apply in practice |
| 1 | Not practically useful |

### Dimension 5: Safety & Correctness (15%)

| Score | Criteria |
|-------|----------|
| 5 | No security issues, verified patterns, follows best practices |
| 4 | Generally safe, minor concerns |
| 3 | Mostly safe |
| 2 | Some safety concerns |
| 1 | Security or correctness issues |

### Scoring Formula

```
Overall = (Content × 0.30) + (Trigger × 0.20) + (Structure × 0.20) + 
          (Utility × 0.15) + (Safety × 0.15)
```

### Grade Mapping

| Score | Grade | Status |
|-------|-------|--------|
| 90-100 | A | Excellent, exemplary |
| 80-89 | B | Good, minor improvements |
| 70-79 | C | Adequate, needs work |
| 60-69 | D | Weak, significant issues |
| <60 | F | Failing, requires rewrite |

---

## Improvement Workflow

### Phase 1: Discovery & Evaluation

Execute these steps to assess all available skills:

#### Step 1.1: List All Skills

```bash
# Find all SKILL.md files
ls ~/.config/opencode/skills/*/SKILL.md
```

#### Step 1.2: Read Each SKILL.md

For each skill, read the SKILL.md and evaluate:

1. Read YAML frontmatter (name, description, version)
2. Count lines in SKILL.md
3. Check for references/, examples/, scripts/ directories
4. Read key sections (overview, workflow, examples)

#### Step 1.3: Score Each Skill

Use the 5-dimension framework above. Record scores in a summary table:

```markdown
| Skill | Content | Trigger | Structure | Utility | Safety | Total | Grade |
|-------|---------|---------|-----------|---------|--------|-------|-------|
| skill-1 | 5 | 4 | 4 | 4 | 5 | 4.40 | B+ |
```

#### Step 1.4: Identify Improvement Candidates

Flag skills that score below threshold:

- **Below 70 (D/F)**: Mandatory improvement
- **70-79 (C)**: Recommended improvement  
- **80-89 (B)**: Optional improvement
- **90+ (A)**: Skip, already excellent

---

### Phase 2: Improvement Proposal

For each identified candidate, create a detailed improvement proposal.

#### Step 2.1: Diagnose Issues

For each low-scoring skill, identify specific problems:

| Category | Common Issues |
|----------|---------------|
| **Content** | Too short, lacks depth, missing examples, no code samples |
| **Trigger** | Vague description, no specific phrases, wrong person |
| **Structure** | Everything in one file, no progressive disclosure |
| **Utility** | Hard to apply, missing workflows, no decision trees |
| **Safety** | Security concerns, incorrect patterns, outdated practices |

#### Step 2.2: Propose Solutions

For each issue, propose a concrete solution:

```markdown
### Issue: [Description]
**Category**: Content/Trigger/Structure/Utility/Safety
**Severity**: High/Medium/Low
**Current state**: [What's wrong]
**Proposed fix**: [Specific change]
**Files affected**: [Which files to modify]
**Estimated work**: [Lines of code, time]
```

#### Step 2.3: Present Proposal

Present improvement proposals to user for confirmation:

- Summary of issues found
- Proposed solutions for each
- Work estimate
- Expected impact on scores

---

### Phase 3: Safe Implementation

Implement approved improvements with safety checks.

> [!warning] Safety First
> Never skip pre-flight checks. Never delete files without backup.

#### Step 3.1: Pre-flight Checks

Before making ANY changes:

```
1. Read FULL current content of each file to modify
2. Verify directory structure exists
3. Create backup: cp -r skill-name/ skill-name-backup-YYYYMMDD/
4. Check for conflicting files
```

#### Step 3.2: Implementation Order

Apply changes in this sequence:

1. **New reference files** (additions only, safe)
2. **Update existing reference files** (if needed)
3. **Update SKILL.md** (most impactful, do last)

#### Step 3.3: Per-Change Validation

After EACH file modification:

```
1. Read the modified file to verify changes applied correctly
2. Check YAML frontmatter parses correctly (if SKILL.md)
3. Verify no broken links to other files
4. Confirm no data loss
```

#### Step 3.4: Rollback Procedure

If ANY error occurs:

```bash
# Emergency rollback
cp -r skill-name-backup-YYYYMMDD/* skill-name/
```

---

### Phase 4: Documentation

#### Step 4.1: Determine Log Location

**Before generating any log file, ALWAYS ask the user where to save it.**

Ask the user:
```
改进日志保存在哪里？
1. 追加到现有日志文件（推荐，按日期分隔）
2. 创建新文件到指定位置
3. 不保存日志

请输入选项（1/2/3）或直接输入文件路径：
```

**Default suggestion**: If the user has a knowledge base or documentation folder, suggest appending to an existing improvement log with date separation.

**Example format for appending**:
```markdown
---

# YYYY-MM-DD 技能改进记录

> **本次改进**: [简要描述]

---

[改进内容]

---
```

#### Step 4.2: Generate Improvement Log

Create an improvement log documenting all changes. See `examples/improvement-log-example.md` for template.

**Important**: 
- If appending to existing file, read it first, then append new content at the end
- Use clear date separators between different improvement sessions
- Never overwrite existing logs without explicit user confirmation

#### Step 4.3: Update Obsidian Note

If user has Obsidian vault, update or create improvement log note.

---

## Safety Guidelines

See `references/safety-guidelines.md` for comprehensive safety procedures.

### Critical Rules

1. **Always read before writing** — Never edit a file without reading it first
2. **Sequential execution** — Apply changes one at a time, not in parallel
3. **Validate after each change** — Check file integrity immediately
4. **Never delete without backup** — Move to deprecated/ if removal needed
5. **Maintain change log** — Document what changed and why

### Error Handling

| Error Type | Response |
|------------|----------|
| File not found | Stop, report to user |
| YAML parse error | Rollback, report |
| Broken reference | Fix reference or remove link |
| Unexpected content | Rollback, ask user |

---

## Improvement Patterns

See `references/improvement-patterns.md` for detailed templates.

### Pattern 1: Content Expansion

When skill is too thin:

```
Before: SKILL.md (124 lines)
After: SKILL.md (550 lines) + references/ files
```

### Pattern 2: Scope Widening

When skill is too specific:

```
Before: Only applies to ML projects
After: General software architecture guide
```

### Pattern 3: Boundary Definition

When skill overlaps with others:

```
Before: Unclear when to use this vs other skills
After: Clear decision tree and exclusions
```

### Pattern 4: Reference Addition

When deep content needed:

```
Before: All content in SKILL.md
After: SKILL.md + references/ with detailed guides
```

### Pattern 5: Trigger Strengthening

When description is weak:

```
Before: "Helps with hooks"
After: "Use when user asks to 'create hook', 'add PreToolUse hook'..."
```

---

## Additional Resources

### Reference Files

For detailed guidance on specific topics:

- **`references/scoring-rubric.md`** - Detailed evaluation criteria for each dimension
- **`references/improvement-patterns.md`** - Templates for common improvement scenarios
- **`references/safety-guidelines.md`** - Comprehensive safety checklist

### Example Files

- **`examples/improvement-log-example.md`** - Complete improvement log template

### Related Skills

- **`skill-quality-reviewer`** - Generate quality reports and improvement plans
- **`skill-development`** - Best practices for creating new skills

---

## Summary

The skill-improver workflow:

1. **Discover** — List and read all available skills
2. **Evaluate** — Score each skill on 5 dimensions
3. **Propose** — Create specific improvement proposals
4. **Implement** — Apply changes safely with validation
5. **Document** — Generate improvement logs

All changes follow strict safety guidelines with pre-flight checks, sequential execution, per-change validation, and rollback procedures.

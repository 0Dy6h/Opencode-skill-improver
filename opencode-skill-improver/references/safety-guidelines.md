# Safety Guidelines

Comprehensive safety procedures for skill improvement operations.

## Core Safety Principles

> [!danger] Critical Rule
> Never modify a file without reading it first. Never delete without backup.

## Pre-flight Checklist

Complete EVERY item before making ANY changes:

### 1. Read Current State

```
□ Read FULL content of each file to modify
□ Understand the current structure
□ Identify dependencies between files
□ Note any existing issues
```

### 2. Verify Environment

```
□ Confirm correct skill directory
□ Check for any uncommitted changes
□ Verify no conflicting processes
□ Ensure write permissions
```

### 3. Create Backup

```bash
# Create timestamped backup
BACKUP_DIR="skill-name-backup-$(date +%Y%m%d-%H%M%S)"
cp -r skill-name/ "$BACKUP_DIR"

# Verify backup
ls -la "$BACKUP_DIR"
```

### 4. Document Plan

```
□ List files to modify
□ List files to create
□ List files to move (NOT delete)
□ Document expected outcome
```

---

## Execution Safety

### Sequential Processing

```
FOR EACH change:
    1. Read current file
    2. Apply change
    3. Read modified file
    4. Validate change applied correctly
    5. Log change in change log
    IF error:
        STOP
        ROLLBACK
```

### Per-Change Validation

After EACH file modification:

| Check | Method |
|-------|--------|
| YAML valid | Read frontmatter, verify parse |
| Content intact | Read full file after edit |
| Links resolved | Check all file references |
| No data loss | Compare before/after |

### Error Response

| Error Type | Action |
|------------|--------|
| File not found | Stop, report to user |
| YAML parse error | Rollback, report |
| Broken reference | Fix or remove link |
| Unexpected content | Rollback, ask user |
| Permission denied | Report, ask for help |

---

## Rollback Procedures

### Emergency Rollback

If ANY error occurs during implementation:

```bash
# Full rollback
cp -r skill-name-backup-YYYYMMDD/* skill-name/

# Verify rollback
diff -r skill-name-backup-YYYYMMDD skill-name/
```

### Partial Rollback

If only specific files need rollback:

```bash
# Single file rollback
cp skill-name-backup-YYYYMMDD/path/to/file.md skill-name/path/to/file.md
```

### Rollback Verification

```
□ All modified files restored
□ New files removed (if needed)
□ Directory structure intact
□ Skill works as before
```

---

## File Safety Rules

### Rule 1: Never Delete

```
❌ BAD:
rm skill-name/old-file.md

✅ GOOD:
mkdir -p skill-name/deprecated/
mv skill-name/old-file.md skill-name/deprecated/
```

### Rule 2: Never Overwrite Without Reading

```
❌ BAD:
Write("new content", "file.md")  # Without reading first

✅ GOOD:
Read("file.md")
Write("new content", "file.md")
```

### Rule 3: Validate After Each Edit

```
❌ BAD:
Edit("file1.md", change1)
Edit("file2.md", change2)
Edit("file3.md", change3)
# No validation

✅ GOOD:
Edit("file1.md", change1)
Read("file1.md")  # Verify
Edit("file2.md", change2)
Read("file2.md")  # Verify
Edit("file3.md", change3)
Read("file3.md")  # Verify
```

### Rule 4: Maintain Change Log

```
□ Document every change with:
  - File path
  - What was changed
  - Why it was changed
  - Before/after state
```

---

## Data Safety

### Before Changes

- [ ] Full file content read
- [ ] Backup created
- [ ] Dependencies identified
- [ ] Rollback plan ready

### During Changes

- [ ] Changes applied sequentially
- [ ] Each change validated
- [ ] Errors caught immediately
- [ ] Change log maintained

### After Changes

- [ ] All files read and verified
- [ ] YAML frontmatter valid
- [ ] All references resolved
- [ ] No data loss confirmed

---

## Common Pitfalls

### Pitfall 1: Parallel Processing

```
❌ BAD:
# Edit multiple files simultaneously
# Changes may conflict
```

```
✅ GOOD:
# Edit one file at a time
# Validate after each
```

### Pitfall 2: Assuming File State

```
❌ BAD:
# Assume SKILL.md has certain content
# Edit based on assumption
```

```
✅ GOOD:
# Read SKILL.md first
# Verify content before editing
```

### Pitfall 3: Skipping Validation

```
❌ BAD:
# Apply all changes
# Hope for the best
```

```
✅ GOOD:
# Apply one change
# Validate immediately
# Continue if valid
```

### Pitfall 4: Silent Failures

```
❌ BAD:
# Error occurs but not reported
# Changes partially applied
```

```
✅ GOOD:
# Error occurs
# Stop immediately
# Report to user
# Rollback if needed
```

---

## Change Documentation Template

For each change, log:

```markdown
## Change: [Brief Description]

**File**: path/to/file.md
**Action**: Modified/Created/Moved
**Reason**: Why this change was made

**Before**:
```
[relevant content before change]
```

**After**:
```
[relevant content after change]
```

**Validation**: ✓ Content verified
```

---

## Summary

### Minimum Safety Requirements

1. Read before writing
2. Backup before changes
3. Sequential execution
4. Validate after each change
5. Document everything

### Emergency Contact Points

If stuck or uncertain:
- Stop immediately
- Report the issue
- Provide rollback instructions
- Let user decide next steps

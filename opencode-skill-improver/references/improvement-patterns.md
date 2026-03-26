# Improvement Patterns

Common patterns for improving skills, with specific templates and examples.

## Pattern 1: Content Expansion

### When to Use

- SKILL.md is too short (< 100 lines)
- Major sections are missing
- Examples are absent or incomplete
- Workflow steps are vague

### Symptoms

```
Before: SKILL.md (80 lines)
├─ Basic overview
├─ Simple steps
└─ No examples
```

### Implementation

#### Step 1: Identify Missing Sections

Compare with similar successful skills:
- Does it have a clear workflow?
- Are there code examples?
- Is error handling covered?
- Are edge cases addressed?

#### Step 2: Add Core Content

Expand these sections:

| Section | Target Content |
|---------|----------------|
| Overview | Purpose, scope, integration |
| Workflow | Step-by-step process |
| Examples | 3-5 working examples |
| Error Handling | Common issues and fixes |
| Quick Reference | Cheat sheet or summary |

#### Step 3: Create References

For deep content, create reference files:

```
skill-name/
├── SKILL.md (expanded to 200-400 lines)
└── references/
    ├── detailed-guide.md (1000+ words)
    ├── patterns.md (500+ words)
    └── troubleshooting.md (500+ words)
```

### Example: paper-self-review

```
Before:
├── SKILL.md (124 lines)
│   └── Basic checklist only

After:
└── SKILL.md (550 lines)
    ├── Quality scoring card (5 dimensions)
    ├── Detailed section checklist
    ├── Conference-specific requirements
    ├── Multi-pass review process
    ├── Common issues and fixes
    └── Pre-submission checklist
```

---

## Pattern 2: Scope Widening

### When to Use

- Skill is too specific to one project/framework
- Description limits applicability
- Only covers one narrow use case

### Symptoms

```
Before:
- "Use ONLY when creating components in ML projects"
- Only Factory/Registry patterns
- Only brain_decoder project examples
```

### Implementation

#### Step 1: Identify Core Value

What is the skill really about?
- Factory/Registry pattern → Software architecture patterns
- ML project → Any project type
- Single framework → Multiple frameworks

#### Step 2: Generalize Content

```
Before: architecture-design
├── Factory Pattern (ML-specific)
├── Registry Pattern (ML-specific)
└── Directory Structure (ML project)

After: software-architecture-design
├── 8 Architecture Patterns (general)
├── 5 Project Templates (multiple types)
├── Technology Selection Matrix
└── Decision Framework
```

#### Step 3: Update Description

```yaml
Before:
description: |
  Use ONLY when creating components in ML projects...

After:
description: |
  Use when designing software architecture, planning project structure,
  selecting architecture patterns, or making technology stack decisions.
```

---

## Pattern 3: Boundary Definition

### When to Use

- Skill overlaps with another skill
- Users don't know which skill to use
- Unclear when to use this vs alternatives

### Symptoms

- Two skills cover similar topics
- Users ask "should I use skill X or Y?"
- Skills have conflicting advice

### Implementation

#### Step 1: Create Comparison Matrix

```markdown
| Scenario | Use This Skill | Use Other Skill |
|----------|---------------|-----------------|
| Testing login flow | webapp-testing | - |
| Checking login page layout | - | web-design-reviewer |
| Testing form validation | webapp-testing | - |
| Checking form alignment | - | web-design-reviewer |
```

#### Step 2: Add Exclusions

```yaml
description: |
  This skill covers functional testing.
  
  ❌ DO NOT USE when:
  - Reviewing visual design (use web-design-reviewer)
  - Checking responsive layout (use web-design-reviewer)
  
  Key indicator: Is the task about functionality? Use this skill.
  Is it about appearance? Use web-design-reviewer.
```

#### Step 3: Add Decision Tree

```markdown
Testing Task
│
├─ Does user complete an action successfully?
│   └─ webapp-testing
│
├─ Does the UI look correct?
│   └─ web-design-reviewer
│
└─ Is the layout broken on mobile?
    └─ web-design-reviewer
```

### Example: webapp-testing vs web-design-reviewer

```
Before:
- Both skills mention testing
- Overlapping scope
- Unclear boundaries

After:
- webapp-testing: Functional testing only
- web-design-reviewer: Visual QA only
- Clear decision tree in both skills
- No overlap
```

---

## Pattern 4: Reference Addition

### When to Use

- SKILL.md is too long (> 3000 words)
- Deep content is needed but clutters main file
- Multiple detailed guides are needed

### Symptoms

```
Before:
└── SKILL.md (8000 words) — Everything in one file

After:
├── SKILL.md (1800 words) — Core workflow
├── references/
│   ├── pattern-1.md (2500 words)
│   ├── pattern-2.md (3700 words)
│   └── advanced.md (2000 words)
└── examples/
    └── working-example.md
```

### Implementation

#### Step 1: Identify Content to Move

Look for:
- Detailed explanations
- Long examples
- Advanced techniques
- Edge case handling

#### Step 2: Create Reference Structure

```
references/
├── patterns.md         — Common patterns
├── advanced.md         — Advanced techniques
├── troubleshooting.md  — Common issues
└── api-reference.md    — Detailed specs
```

#### Step 3: Keep SKILL.md Lean

Target: 1500-2000 words

Include in SKILL.md:
- Core concepts
- Essential workflow
- Quick reference
- Links to references

Move to references:
- Detailed patterns
- Advanced techniques
- Extensive examples
- Edge cases

---

## Pattern 5: Trigger Strengthening

### When to Use

- Description is vague
- No specific trigger phrases
- Skill doesn't load when expected

### Symptoms

```yaml
Before:
description: "Provides guidance for working with hooks."
```

### Implementation

#### Step 1: List User Queries

What would users say to trigger this skill?
- "create a hook"
- "add a PreToolUse hook"
- "validate tool use"
- "implement hooks"

#### Step 2: Write Third-Person Description

```yaml
Before:
description: "Helps with hooks."

After:
description: |
  This skill should be used when the user asks to "create a hook",
  "add a PreToolUse hook", "validate tool use", "implement prompt-based hooks",
  or mentions hook events (PreToolUse, PostToolUse, Stop).
```

#### Step 3: Test Triggers

Verify skill loads on each trigger phrase.

---

## Pattern Combination

Often multiple patterns are needed:

### Example: architecture-design Improvement

```
Applied Patterns:
├─ Scope Widening (ML-specific → general)
├─ Reference Addition (added 3 reference files)
├─ Trigger Strengthening (rewrote description)
└─ Content Expansion (271 → 650 lines)
```

### Example: webapp-testing Improvement

```
Applied Patterns:
├─ Content Expansion (97 → 450 lines)
├─ Boundary Definition (vs web-design-reviewer)
└─ Reference Addition (test patterns, anti-patterns)
```

---

## Quick Reference: Pattern Selection

| Symptom | Pattern |
|---------|---------|
| Too short | Content Expansion |
| Too specific | Scope Widening |
| Overlaps with another skill | Boundary Definition |
| SKILL.md too long | Reference Addition |
| Description is weak | Trigger Strengthening |
| Multiple issues | Pattern Combination |

# Scoring Rubric

Detailed evaluation criteria for each dimension of skill quality.

## Dimension 1: Content Depth (30%)

### Detailed Criteria

| Score | What to Check |
|-------|---------------|
| **5** | SKILL.md > 300 lines; multiple examples; code samples; edge cases covered; references/ directory with detailed guides |
| **4** | SKILL.md > 200 lines; good examples; key concepts covered; references exist |
| **3** | SKILL.md > 100 lines; basic examples; main workflow present; some gaps |
| **2** | SKILL.md < 100 lines; few examples; major content gaps |
| **1** | SKILL.md < 50 lines; no examples; essentially empty or useless |

### Check Items

- [ ] Length check: How many lines in SKILL.md?
- [ ] Code samples: Are there executable examples?
- [ ] Edge cases: Are error scenarios covered?
- [ ] Depth: Does it explain "why" not just "what"?
- [ ] Completeness: Is the workflow fully documented?

---

## Dimension 2: Trigger Quality (20%)

### Detailed Criteria

| Score | What to Check |
|-------|---------------|
| **5** | 5+ specific trigger phrases; third-person; covers all use cases; concrete scenarios |
| **4** | 3-4 trigger phrases; third-person; good coverage |
| **3** | 2-3 trigger phrases; basic coverage |
| **2** | 1 trigger phrase or vague descriptions |
| **1** | No trigger phrases or completely generic |

### Check Items

- [ ] Third-person: "This skill should be used when..."
- [ ] Specific phrases: Exact user queries that should trigger
- [ ] Coverage: Does it cover main use cases?
- [ ] Not generic: Avoids "helps with tasks"
- [ ] Multiple languages: Supports both English and local language if applicable

### Bad Examples

```yaml
description: Provides guidance for working with hooks.  # Too vague
description: Use this skill when working with hooks.     # Wrong person
description: Load when user needs hook help.             # Not third person
```

### Good Examples

```yaml
description: This skill should be used when the user asks to "create a hook",
  "add a PreToolUse hook", "validate tool use", or mentions hook events.
```

---

## Dimension 3: Structure & Organization (20%)

### Detailed Criteria

| Score | What to Check |
|-------|---------------|
| **5** | Clear sections; references/ directory; examples/ directory; progressive disclosure; lean SKILL.md (<2000 words) |
| **4** | Good structure; references exist; minor organization issues |
| **3** | Acceptable structure; some organizational issues |
| **2** | Confusing structure; no references |
| **1** | No structure; everything in one blob |

### Check Items

- [ ] SKILL.md length: Is it lean (< 3000 words)?
- [ ] References: Does references/ directory exist with detailed content?
- [ ] Examples: Are there working examples?
- [ ] Cross-references: Are reference files properly linked?
- [ ] Hierarchy: Is content logically ordered?

### Progressive Disclosure Test

```
Good structure:
├── SKILL.md (1500 words) — Core workflow
├── references/
│   ├── deep-dive.md (3000 words) — Detailed content
│   └── patterns.md (2000 words) — Common patterns
└── examples/
    └── working-example.sh

Bad structure:
└── SKILL.md (8000 words) — Everything in one file
```

---

## Dimension 4: Practical Utility (15%)

### Detailed Criteria

| Score | What to Check |
|-------|---------------|
| **5** | Clear workflows; decision trees; actionable steps; can use immediately |
| **4** | Useful workflows; minor gaps in guidance |
| **3** | Some useful content; requires effort to apply |
| **2** | Hard to follow; lacks practical guidance |
| **1** | Theoretical only; not actionable |

### Check Items

- [ ] Workflows: Are step-by-step processes clear?
- [ ] Decision trees: Are "when to use X vs Y" questions answered?
- [ ] Actionability: Can user follow the skill immediately?
- [ ] Examples: Are there real-world usage examples?
- [ ] Quick reference: Is there a summary or cheat sheet?

---

## Dimension 5: Safety & Correctness (15%)

### Detailed Criteria

| Score | What to Check |
|-------|---------------|
| **5** | No security issues; verified patterns; follows best practices; includes error handling |
| **4** | Generally safe; minor concerns; good practices |
| **3** | Mostly safe; no major issues |
| **2** | Some safety concerns; outdated practices |
| **1** | Security issues; incorrect patterns; dangerous advice |

### Check Items

- [ ] Security: Are there any exposed secrets or dangerous patterns?
- [ ] Correctness: Are the technical patterns accurate?
- [ ] Best practices: Does it follow industry standards?
- [ ] Error handling: Are edge cases and errors addressed?
- [ ] Up-to-date: Is the content current (not outdated)?

### Common Safety Issues

| Issue | Impact |
|-------|--------|
| Exposed API keys in examples | Critical |
| Hardcoded credentials | Critical |
| Deprecated patterns | Medium |
| Missing error handling | Medium |
| No security considerations | Low |

---

## Scoring Calculator

To calculate the final score:

```python
def calculate_score(content, trigger, structure, utility, safety):
    """
    All scores on 1-5 scale.
    Returns score on 0-100 scale.
    """
    weights = {
        'content': 0.30,
        'trigger': 0.20,
        'structure': 0.20,
        'utility': 0.15,
        'safety': 0.15
    }
    
    raw = (content * weights['content'] +
           trigger * weights['trigger'] +
           structure * weights['structure'] +
           utility * weights['utility'] +
           safety * weights['safety'])
    
    return round(raw * 20, 1)  # Scale to 100


def get_grade(score):
    """Convert 0-100 score to letter grade."""
    if score >= 90: return 'A'
    if score >= 80: return 'B'
    if score >= 70: return 'C'
    if score >= 60: return 'D'
    return 'F'
```

### Example Calculation

```
Skill: git-workflow
- Content: 5 (477 lines, comprehensive)
- Trigger: 5 (multiple specific phrases)
- Structure: 5 (references, examples)
- Utility: 5 (immediately actionable)
- Safety: 5 (follows best practices)

Score = (5×0.30) + (5×0.20) + (5×0.20) + (5×0.15) + (5×0.15)
      = 1.50 + 1.00 + 1.00 + 0.75 + 0.75
      = 5.00 × 20
      = 100.0 (A+)
```

---

## Quality Thresholds

| Threshold | Recommendation |
|-----------|----------------|
| Below 70 | Mandatory improvement |
| 70-79 | Recommended improvement |
| 80-89 | Optional improvement |
| 90+ | Already excellent, skip |

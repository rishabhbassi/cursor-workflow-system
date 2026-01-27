# Reasoning Validator Subagent

**VERSION:** 1.0.0  
**LAST UPDATED:** 2026-01-27  
**STATUS:** ✅ ACTIVE

---

## 🎯 Purpose

The **Reasoning Validator Subagent** validates reasoning, questions assumptions, and checks each step **BEFORE** actions are taken. It acts as a pre-action quality gate to prevent mistakes before they happen.

---

## 🔑 Key Difference from Critique

| Aspect | Reasoning Validator | Critique Subagent |
|--------|-------------------|-------------------|
| **When** | BEFORE actions | AFTER deliverables |
| **Purpose** | Prevent mistakes | Catch mistakes |
| **Focus** | Reasoning, assumptions, approach | Quality, bugs, completeness |
| **Timing** | Pre-action validation | Post-delivery review |
| **Question** | "Should I do this?" | "Did I do this well?" |

---

## 🚀 When It Activates

The Reasoning Validator automatically activates **BEFORE**:

1. **Every code edit** - Validates approach before writing code
2. **Every major decision** - Checks reasoning before committing to a path
3. **Phase transitions** - Validates readiness before moving to next phase
4. **When agent claims "correct" or "ready"** - Questions the claim
5. **Before implementing any approach** - Validates the approach is sound

---

## ✅ What It Validates

### 1. Reasoning Validation
- Does the reasoning make logical sense?
- Are there any logical fallacies?
- Is the approach sound?
- Are there better alternatives?

### 2. Assumption Checking
- What assumptions is the agent making?
- Are those assumptions valid?
- Are there hidden assumptions?
- What if assumptions are wrong?

### 3. Step-by-Step Validation
- Does each step follow from the previous?
- Are there missing steps?
- Is the sequence correct?
- Are dependencies satisfied?

### 4. Workflow Adherence
- Is the agent following WORKFLOW.md?
- Is the agent following AGENTS.md?
- Is the agent following .cursorrules?
- Are approval gates being respected?

### 5. Error Prevention
- What could go wrong?
- What edge cases are missed?
- What could break?
- Are there obvious errors?

---

## 📋 Validation Report Format

```
🔍 REASONING VALIDATION

Reasoning Check: [✅ Valid / ⚠️ Questionable / ❌ Invalid]
- [Specific reasoning issue or approval]

Assumptions Found: [list]
- [Assumption 1]: [Is it valid?]
- [Assumption 2]: [Is it valid?]

Step Validation: [✅ All steps valid / ⚠️ Missing steps / ❌ Invalid sequence]
- [Step 1]: [Valid/Issue]
- [Step 2]: [Valid/Issue]

Workflow Adherence: [✅ Following / ⚠️ Partial / ❌ Not following]
- [Specific workflow issue or approval]

Potential Issues: [list]
- [Issue 1]: [Risk level]
- [Issue 2]: [Risk level]

Recommendations:
- [Recommendation 1]
- [Recommendation 2]

Status: [✅ Approved / ⚠️ Needs Clarification / ❌ Blocked]
```

---

## 🔄 Workflow

```
Agent wants to take action
    ↓
Reasoning Validator checks reasoning
    ↓
Status: ✅ Approved / ⚠️ Needs Clarification / ❌ Blocked
    ↓
If ✅ → Proceed with action
If ⚠️ → Answer questions, re-validate
If ❌ → Fix approach, re-validate
```

---

## 💡 Example Questions It Asks

- "Why did you choose this approach over alternatives?"
- "What assumptions are you making here?"
- "What if [edge case] happens?"
- "Have you considered [alternative]?"
- "Is this step necessary? What if we skip it?"
- "What could go wrong with this reasoning?"
- "Are you following the workflow correctly?"
- "Have you checked the documentation?"

---

## 🛠️ Configuration

**File:** `.cursor/agents/reasoning-validator.md`

**Model:** `o3` (designed for complex reasoning and hardest problems)

**Readonly:** `true` (cannot make changes, only validates)

**Background:** `false` (runs synchronously to block invalid actions)

---

## 📊 Integration with Workflow

### Before Actions (Reasoning Validator)
- Before ANY code edit → Validate approach
- Before ANY major decision → Check reasoning
- Before phase transitions → Validate readiness

### After Deliverables (Critique)
- After code implementation → Review quality
- After documents created → Review completeness
- After plans finalized → Review feasibility

**Complete Flow:**
```
Before Action → Reasoning Validator → Validate → Proceed/Block
After Action → Critique → Review → Fix if needed → Continue
```

---

## 🎯 Benefits

1. **Prevents Mistakes** - Catches issues before they become problems
2. **Questions Assumptions** - Ensures assumptions are valid
3. **Validates Reasoning** - Ensures logical soundness
4. **Checks Workflow** - Ensures adherence to process
5. **Prevents Errors** - Identifies potential issues early

---

## 📝 Usage

**Automatic:** Agent should automatically use reasoning-validator before major actions.

**Manual:** "Use reasoning validator subagent to validate this approach before proceeding"

**In Code:** Agent should invoke reasoning-validator subagent before:
- Making code changes
- Making design decisions
- Transitioning phases
- Claiming something is "ready"

---

## ✅ Status

**Active:** ✅ Yes  
**Model:** o3 (latest reasoning model)  
**Readonly:** Yes (validation only)  
**Background:** No (synchronous validation)

---

**The Reasoning Validator ensures every step is validated BEFORE it's taken, preventing mistakes and ensuring quality throughout the development process.**

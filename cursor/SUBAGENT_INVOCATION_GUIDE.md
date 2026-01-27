# Subagent Invocation Guide - Actual Implementation

**Date:** 2026-01-27  
**Purpose:** Guide for actually invoking subagents, not simulating them

---

## 🚨 Critical Understanding

**Subagents are REAL entities in Cursor that run independently.**

**DO NOT:**
- ❌ Role-play as the subagent
- ❌ Simulate subagent responses
- ❌ Pretend to be the subagent
- ❌ Provide fake "subagent review" responses

**DO:**
- ✅ Actually invoke subagents using proper syntax
- ✅ Wait for real subagent responses
- ✅ Use subagent results, not simulated ones
- ✅ Acknowledge if you cannot actually invoke subagents

---

## ✅ How to Actually Invoke Subagents

### Method 1: `/name` Syntax (Recommended)

**Format:** `/subagent-name [task]`

**Examples:**
```
/critique review this code
/reasoning-validator validate this approach
/prompt-refiner review this refined prompt
/security review this plan
/documentation update docs for this change
```

**How it works:**
- Cursor recognizes `/name` syntax
- Spawns the subagent with its own context
- Subagent runs independently
- Returns real results

---

### Method 2: Natural Language Mention

**Format:** Mention subagent naturally in conversation

**Examples:**
```
"Let me use the critique subagent to review this code"
"I'll use the reasoning-validator subagent to validate this approach"
"Use the security subagent to review this plan"
```

**How it works:**
- Cursor recognizes subagent mentions
- Matches to subagent descriptions
- Auto-invokes when appropriate

---

### Method 3: Automatic Invocation

**How it works:**
- Cursor automatically invokes subagents when:
  - Task matches subagent description
  - Context suggests subagent is needed
  - Built-in subagents (Explore, Bash, Browser) are appropriate

**To optimize:**
- Make subagent descriptions specific
- Include trigger phrases like "use proactively"
- Match descriptions to common task patterns

---

## 🔍 How to Verify Actual Invocation

### Signs of ACTUAL Invocation ✅

1. **Subagent runs independently:**
   - Has its own context window
   - Uses its configured model
   - Runs in parallel (if multiple)

2. **Real response format:**
   - Matches subagent's exact prompt format
   - Uses subagent's output template
   - Shows subagent's specific style

3. **Execution visible:**
   - Cursor may show subagent activity
   - Subagent can be resumed (if supported)
   - Response comes from subagent, not main agent

### Signs of SIMULATION ❌

1. **Immediate response:**
   - Agent says "Invoking..." then responds immediately
   - No actual subagent execution time

2. **Wrong format:**
   - Response doesn't match subagent's exact prompt
   - Uses main agent's style, not subagent's

3. **No actual execution:**
   - Agent role-plays as subagent
   - Provides simulated response
   - No real subagent activity

---

## 📋 Updated Workflow Instructions

### For Each Phase:

**Phase 0: After Refined Prompt**
```
DO: Use /prompt-refiner review [refined prompt]
OR: Mention "use the prompt-refiner subagent"
DON'T: Simulate prompt-refiner response
```

**Phase 1-6: After Deliverables**
```
DO: Use /critique review [deliverable]
OR: Mention "use the critique subagent"
DON'T: Simulate critique response
```

**Phase 4: Before Code Edit**
```
DO: Use /reasoning-validator validate [approach]
OR: Mention "use the reasoning-validator subagent"
DON'T: Simulate validation response
```

**Phase 3-4: Security Review**
```
DO: Use /security review [code/plan]
OR: Mention "use the security subagent"
DON'T: Simulate security review
```

---

## ⚠️ If You Cannot Actually Invoke

**If you don't have access to subagent invocation:**

1. **Acknowledge it:**
   ```
   "I don't have direct access to invoke subagents. 
   I'll perform a self-review instead."
   ```

2. **Use self-review:**
   - Follow the subagent's prompt yourself
   - Use the subagent's output format
   - Be honest it's self-review, not subagent

3. **Document limitation:**
   - Note that subagents should be invoked
   - Suggest user manually invoke if needed
   - Update workflow if needed

---

## 🎯 Testing Checklist

**To verify subagents work:**

1. ✅ Try `/critique review [something]` in a real session
2. ✅ Check if Cursor actually spawns the subagent
3. ✅ Verify response comes from subagent, not main agent
4. ✅ Test if subagent uses its configured model
5. ✅ Check if subagent has its own context

**If `/name` syntax doesn't work:**
- Try natural language mentions
- Check if auto-invocation works
- Document which method works

---

## ✅ Updated Instructions

**All workflow rules now specify:**
- ✅ Use `/name` syntax for actual invocation
- ✅ Or mention subagent naturally
- ✅ DO NOT simulate subagent responses
- ✅ Wait for real subagent results
- ✅ Acknowledge if you cannot actually invoke

---

**Status:** ✅ **UPDATED - Workflow now requires actual invocation, not simulation**

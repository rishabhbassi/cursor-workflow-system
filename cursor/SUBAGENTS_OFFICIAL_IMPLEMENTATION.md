# Subagents - Official Implementation Guide

**Date:** 2026-01-27  
**Source:** https://cursor.com/docs/context/subagents  
**Status:** ✅ VERIFIED WITH OFFICIAL DOCS

---

## 🎯 Key Findings from Official Documentation

### How Subagents Actually Work

**According to official Cursor docs:**

1. **Automatic Delegation:**
   - Agent proactively delegates tasks based on:
     - Task complexity and scope
     - Custom subagent descriptions in your project
     - Current context and available tools
   - Include phrases like "use proactively" or "always use for" in descriptions

2. **Explicit Invocation:**
   - Use `/name` syntax: `/critique review this code`
   - Or mention naturally: "Use the critique subagent to review this"
   - Agent sends Task tool calls to spawn subagents

3. **Parallel Execution:**
   - Launch multiple subagents concurrently
   - Agent sends multiple Task tool calls in a single message
   - Subagents run simultaneously

---

## ✅ What We Got Right

1. ✅ File format (markdown with YAML frontmatter)
2. ✅ File location (`.cursor/agents/`)
3. ✅ Required fields (`name`, `description`)
4. ✅ Optional fields (`model`, `readonly`, `is_background`)
5. ✅ Descriptions with "use proactively" phrases
6. ✅ Focused subagents (single responsibility)

---

## 🔧 What Needs Fixing

### Issue 1: Invocation Method
**Current:** Agent tries to "invoke" subagents (may not work)
**Official:** Agent mentions subagents naturally or uses `/name`, Cursor handles the rest

**Fix:** Update workflow to use natural language mentions that Cursor recognizes

### Issue 2: Description Optimization
**Current:** Descriptions are good but could be more specific
**Official:** Descriptions should be very specific for auto-delegation

**Fix:** Optimize descriptions to match task patterns Cursor recognizes

### Issue 3: Parallel Execution
**Current:** Instructions say "invoke in parallel"
**Official:** Agent sends multiple Task tool calls in one message

**Fix:** Update instructions to match official pattern

---

## 📋 Official Invocation Methods

### Method 1: Automatic Delegation (Preferred)
**How it works:**
- Agent mentions task that matches subagent description
- Cursor automatically delegates
- No explicit invocation needed

**Example:**
```
Agent: "I need to review this code for quality issues"
→ Cursor sees this matches critique subagent description
→ Cursor automatically spawns critique subagent
```

### Method 2: Explicit Invocation with `/name`
**How it works:**
- Use `/name` syntax in prompt
- Cursor recognizes and spawns subagent

**Example:**
```
/critique review this code
/reasoning-validator validate this approach
/security review this plan
```

### Method 3: Natural Language Mention
**How it works:**
- Mention subagent naturally in conversation
- Cursor recognizes and spawns

**Example:**
```
"Use the critique subagent to review this code"
"Let me use the reasoning-validator subagent to validate this"
```

---

## 🔄 Updated Workflow Instructions

### For Agent (Main Agent)

**When to mention subagents:**

1. **After completing a deliverable:**
   ```
   "I've completed the requirements document. Let me use the critique subagent to review it."
   ```

2. **Before making changes:**
   ```
   "Before implementing, let me use the reasoning-validator subagent to validate this approach."
   ```

3. **For parallel reviews:**
   ```
   "I'll use the critique and security subagents to review this code."
   ```

**Key:** Agent mentions subagents naturally, Cursor handles the actual spawning.

---

## ✅ Verification

**To verify subagents are actually being invoked:**

1. **Check for actual subagent execution:**
   - Subagent should run in its own context
   - Should use its configured model
   - Response should match subagent's prompt format

2. **Signs of actual invocation:**
   - ✅ Subagent uses its own model (e.g., claude-4-sonnet for critique)
   - ✅ Response format matches subagent's exact prompt
   - ✅ Takes time to execute (not immediate)
   - ✅ Can be resumed with agent ID (if supported)

3. **Signs of simulation (WRONG):**
   - ❌ Immediate response after "invoking..."
   - ❌ Response doesn't match subagent's format
   - ❌ Uses main agent's style

---

## 🎯 Next Steps

1. **Update `.cursorrules`** to use official invocation patterns
2. **Optimize descriptions** for better auto-delegation
3. **Test in real session** to verify actual invocation
4. **Document** which method works best

---

**Status:** ✅ **UPDATED BASED ON OFFICIAL DOCS**

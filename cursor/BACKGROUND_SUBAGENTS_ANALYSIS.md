# Background vs Foreground Subagents Analysis

**Date:** 2026-01-27  
**Question:** Which subagents can run in background without blocking workflow?

---

## 🔍 Analysis: When Do We Actually Need to Wait?

### Current Configuration:
- **Foreground (blocking):** critique, reasoning-validator, prompt-refiner, security
- **Background (non-blocking):** documentation

### Question: Do we actually need to wait for all of them?

---

## 📊 Subagent Analysis

### 1. reasoning-validator
**Current:** Foreground  
**Can be Background?** ❌ **NO - MUST BE FOREGROUND**

**Why:**
- Pre-action validation - we CANNOT proceed without validation
- Blocks invalid actions before they happen
- Must wait for approval before acting

**Decision:** ✅ Keep as foreground

---

### 2. critique
**Current:** Foreground  
**Can be Background?** ✅ **YES - CAN BE BACKGROUND**

**Why:**
- Post-delivery review - we can continue working while it reviews
- Can check results later and fix if needed
- Doesn't block next steps - we can work on next phase while it reviews
- Quality threshold can be checked when we need it

**Workflow with Background:**
```
Deliverable created
    ↓
Spawn critique in background (non-blocking)
    ↓
Continue to next phase (or work on fixes)
    ↓
Check critique results when needed
    ↓
Fix issues if found
```

**Decision:** ✅ Change to background

---

### 3. prompt-refiner
**Current:** Foreground  
**Can be Background?** ✅ **YES - CAN BE BACKGROUND**

**Why:**
- Phase 0 review - we can continue refining while it reviews
- Can check results and refine if needed
- Doesn't block - we can work on improvements while it reviews

**Workflow with Background:**
```
Refined prompt created
    ↓
Spawn prompt-refiner in background
    ↓
Continue refining or wait for results
    ↓
Check results and improve if needed
```

**Decision:** ✅ Change to background

---

### 4. security
**Current:** Foreground  
**Can be Background?** ✅ **YES - CAN BE BACKGROUND**

**Why:**
- Security review can run in parallel
- We can continue working while it reviews
- Can check results and fix critical issues when found
- Non-critical issues can be addressed later

**Workflow with Background:**
```
Code/plan created
    ↓
Spawn security in background (parallel with critique)
    ↓
Continue working
    ↓
Check security results
    ↓
Fix critical issues immediately, others later
```

**Decision:** ✅ Change to background

---

### 5. documentation
**Current:** Background  
**Can be Background?** ✅ **YES - ALREADY CORRECT**

**Why:**
- Documentation doesn't block workflow
- Can generate while working on other things

**Decision:** ✅ Keep as background

---

## 🎯 Recommended Configuration

| Subagent | Current | Recommended | Reason |
|----------|---------|-------------|--------|
| **reasoning-validator** | Foreground | ✅ **Foreground** | MUST block - pre-action validation |
| **critique** | Foreground | ✅ **Background** | Can continue while it reviews |
| **prompt-refiner** | Foreground | ✅ **Background** | Can refine while it reviews |
| **security** | Foreground | ✅ **Background** | Can continue while it reviews |
| **documentation** | Background | ✅ **Background** | Already correct |

---

## ✅ Benefits of Background Execution

1. **Faster Workflow:**
   - Don't wait for reviews to complete
   - Continue working on next steps
   - Check results when needed

2. **True Parallelism:**
   - Multiple subagents can run simultaneously
   - No sequential blocking
   - Maximum throughput

3. **Flexibility:**
   - Check results when convenient
   - Fix issues as needed
   - Don't block on non-critical reviews

---

## ⚠️ Considerations

### Quality Gates Still Enforced:
- We still check critique results (just not blocking)
- We still fix issues found
- Quality threshold still applies
- We just don't block workflow waiting

### When to Check Results:
- Before finalizing phase
- Before user approval
- When convenient to review
- Before proceeding to critical next step

---

## 🔄 Updated Workflow Pattern

**Before (Sequential):**
```
Deliverable → Wait for critique → Get results → Fix → Proceed
```

**After (Parallel):**
```
Deliverable → Spawn critique (background) → Continue working → Check results when needed → Fix if needed
```

---

**Recommendation:** Change critique, prompt-refiner, and security to background. Only reasoning-validator must remain foreground (pre-action validation).

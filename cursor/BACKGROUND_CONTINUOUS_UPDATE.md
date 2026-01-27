# Background Continuous Analysis Update

**Date:** 2026-01-27  
**Status:** ✅ UPDATED

---

## 🎯 Change

Background subagents (critique, prompt-refiner, security) now run **continuously during each phase**, analyzing and refining work as it progresses, not just at the end.

---

## ✅ Updates Applied

### 1. Updated `.cursorrules` ✅
- Added "CONTINUOUS BACKGROUND ANALYSIS" section
- Updated Phase 4 STEP 2 to include background analysis
- Updated Phase 4 STEP 3 to check background results (not call fresh)

### 2. Updated Subagent Descriptions ✅
- **critique:** Now emphasizes "continuously during each phase"
- **prompt-refiner:** Now emphasizes "continuously during Phase 0"
- **security:** Now emphasizes "continuously during Phase 3 and Phase 4"

### 3. Created Documentation ✅
- `CONTINUOUS_BACKGROUND_ANALYSIS.md` - Complete guide to continuous background pattern

---

## 🔄 New Workflow Pattern

### Before (Sequential):
```
Create deliverable → Wait → Call critique → Get results → Fix → Proceed
```

### After (Continuous Background):
```
Start phase → Spawn background agents → Work on deliverable → 
Background agents analyze continuously → Check results periodically → 
Incorporate feedback → Continue → Final check → Proceed
```

---

## 📊 Phase-Specific Pattern

### All Phases:
1. **Start:** Spawn relevant background subagents early
2. **During:** Background subagents continuously analyze work
3. **Periodic:** Main agent checks background results
4. **Incorporate:** Main agent applies improvements
5. **Final:** Check background results before phase completion

### Phase 0:
- Background: `prompt-refiner`
- Continuously refines prompt as it's developed

### Phase 1-2:
- Background: `critique`
- Continuously reviews documents as they're written

### Phase 3:
- Background: `critique` + `security`
- Continuously reviews plan for quality and security

### Phase 4:
- Background: `critique` + `security`
- Continuously reviews code for quality and security

### Phase 5-6:
- Background: `critique`
- Continuously reviews reports/docs as they're written

---

## ✅ Benefits

1. **Continuous Quality Monitoring**
   - Issues caught early
   - Iterative improvement
   - Better final quality

2. **Parallel Execution**
   - No blocking
   - True parallelism
   - Maximum efficiency

3. **Early Issue Detection**
   - Problems found as work progresses
   - Easier to fix early
   - Less rework

4. **Iterative Refinement**
   - Work improves continuously
   - Multiple refinement cycles
   - Better final output

---

## 🎯 Expected Behavior

### Phase 4 Example:

**Start:**
```
"Starting Phase 4: Implementation
Spawning background subagents for continuous analysis:
- /critique (continuous quality review)
- /security (continuous security review)"
```

**During:**
```
"Implementing health endpoint..."
[Background agents analyzing...]

"Checking background analysis results..."
critique: "Score 92% - Missing error handling"
security: "No issues found"
"Incorporating feedback: Adding error handling..."

"Updated code. Checking background results again..."
critique: "Score 96% - Approved"
security: "No issues found"
"Quality threshold met, proceeding to next feature"
```

**Final:**
```
"Final check of background analysis results..."
[All checks complete]
"Proceeding to Phase 5"
```

---

**Status:** ✅ **UPDATED - Background agents now work continuously during each phase**

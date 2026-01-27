# Continuous Background Analysis Pattern

**Date:** 2026-01-27  
**Status:** ✅ IMPLEMENTED

---

## 🎯 Concept

Background subagents (critique, prompt-refiner, security) run **continuously in parallel** during each phase, analyzing and refining work as it progresses, not just at the end.

---

## 🔄 How It Works

### Traditional Pattern (Sequential):
```
Main agent creates deliverable
    ↓
Wait for deliverable to complete
    ↓
Spawn critique subagent
    ↓
Wait for critique results
    ↓
Fix issues
    ↓
Proceed
```

### Continuous Background Pattern (Parallel):
```
Phase starts
    ↓
Spawn background subagents early (non-blocking)
    ↓
Main agent works on deliverable
    ↓
Background subagents continuously analyze in parallel
    ↓
Main agent checks background results periodically
    ↓
Main agent incorporates improvements
    ↓
Continue working + checking background results
    ↓
Final check before phase completion
    ↓
Proceed to next phase
```

---

## 📊 Phase-by-Phase Pattern

### Phase 0: Prompt Refinement
**Background Agent:** `prompt-refiner`

**Pattern:**
1. Start Phase 0
2. Spawn `/prompt-refiner` early (background)
3. Main agent creates refined prompt
4. `prompt-refiner` continuously analyzes and suggests improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue refining with continuous feedback
7. Final check before proceeding to Phase 1

**Benefits:**
- Prompt improves iteratively
- Issues caught early
- Better final quality

---

### Phase 1: Requirements Gathering
**Background Agent:** `critique`

**Pattern:**
1. Start Phase 1
2. Spawn `/critique` early (background)
3. Main agent writes requirements doc
4. `critique` continuously analyzes and suggests improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue writing with continuous feedback
7. Final check before proceeding to Phase 2

**Benefits:**
- Requirements improve iteratively
- Quality issues caught early
- Better final document

---

### Phase 2: Research
**Background Agent:** `critique`

**Pattern:**
1. Start Phase 2
2. Spawn `/critique` early (background)
3. Main agent writes research report
4. `critique` continuously analyzes and suggests improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue researching with continuous feedback
7. Final check before proceeding to Phase 3

**Benefits:**
- Research report improves iteratively
- Quality issues caught early
- Better final report

---

### Phase 3: Planning
**Background Agents:** `critique` + `security`

**Pattern:**
1. Start Phase 3
2. Spawn `/critique` and `/security` early (background, parallel)
3. Main agent writes implementation plan
4. Both subagents continuously analyze and suggest improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue planning with continuous feedback
7. Final check before proceeding to Phase 4

**Benefits:**
- Plan improves iteratively
- Quality and security issues caught early
- Better final plan

---

### Phase 4: Implementation
**Background Agents:** `critique` + `security`

**Pattern:**
1. Start Phase 4
2. Spawn `/critique` and `/security` early (background, parallel)
3. Main agent writes code
4. Both subagents continuously analyze code as it's written
5. Main agent checks results periodically, incorporates feedback
6. Continue coding with continuous feedback
7. Final check before proceeding to Phase 5

**Benefits:**
- Code improves iteratively
- Quality and security issues caught early
- Better final code

---

### Phase 5: Testing & Validation
**Background Agent:** `critique`

**Pattern:**
1. Start Phase 5
2. Spawn `/critique` early (background)
3. Main agent writes validation report
4. `critique` continuously analyzes and suggests improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue validating with continuous feedback
7. Final check before proceeding to Phase 6

**Benefits:**
- Validation report improves iteratively
- Quality issues caught early
- Better final report

---

### Phase 6: Documentation & Release
**Background Agent:** `critique`

**Pattern:**
1. Start Phase 6
2. Spawn `/critique` early (background)
3. Main agent writes release docs
4. `critique` continuously analyzes and suggests improvements
5. Main agent checks results periodically, incorporates feedback
6. Continue documenting with continuous feedback
7. Final check before release

**Benefits:**
- Release docs improve iteratively
- Quality issues caught early
- Better final documentation

---

## ✅ Benefits

### 1. Continuous Quality Monitoring
- Issues caught early, not at the end
- Iterative improvement throughout phase
- Better final quality

### 2. Parallel Execution
- Background agents don't block main agent
- Main agent can continue working
- True parallelism

### 3. Early Issue Detection
- Problems found as work progresses
- Easier to fix early
- Less rework

### 4. Iterative Refinement
- Work improves continuously
- Multiple refinement cycles
- Better final output

### 5. Better Resource Utilization
- Background agents work while main agent works
- No idle time waiting
- Maximum efficiency

---

## 🔧 Implementation

### How to Spawn Background Agents

**At Start of Phase:**
```
"Starting Phase [X]. Spawning background subagents for continuous analysis:
- /critique (continuous quality review)
- /security (continuous security review) [if applicable]"
```

**During Phase:**
```
"Checking background analysis results..."
[Review results from background subagents]
"Incorporating feedback from background analysis..."
[Apply improvements]
```

**Before Phase Completion:**
```
"Final check of background analysis results..."
[Review final results]
"All background checks complete. Proceeding to next phase."
```

---

## ⚠️ Important Notes

### Background Agents Are Non-Blocking
- Main agent can continue working
- Don't wait for background results
- Check results periodically, not continuously

### Quality Gates Still Apply
- Final check must show ≥95% quality
- Must address critical issues before proceeding
- Background analysis helps reach quality threshold

### Periodic Checks
- Check background results every few iterations
- Don't check too frequently (wasteful)
- Don't check too rarely (miss improvements)

---

## 📋 Example Workflow

### Phase 4: Implementation Example

```
1. Start Phase 4
   → Spawn /critique and /security (background)

2. Main agent: "I'll implement the health endpoint"
   → Background agents: Analyzing approach...

3. Main agent: "Adding /health route"
   → Background agents: Reviewing code...

4. Main agent: "Checking background results..."
   → critique: "Score 92% - Missing error handling"
   → security: "No issues found"
   → Main agent: "Adding error handling"

5. Main agent: "Testing endpoint"
   → Background agents: Reviewing updated code...

6. Main agent: "Checking background results again..."
   → critique: "Score 96% - Approved"
   → security: "No issues found"
   → Main agent: "Quality threshold met, proceeding"

7. Final check before Phase 5
   → All background checks complete
   → Proceed to Phase 5
```

---

**Status:** ✅ **IMPLEMENTED - Background agents now work continuously during each phase**

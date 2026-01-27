# Subagents Model Selection - Rationale

**VERSION:** 2.3.0  
**LAST UPDATED:** 2026-01-22

---

## 🎯 Model Selection Strategy

Each subagent uses the optimal model for its specific task, balancing quality, speed, and cost.

---

## 📊 Model Selection by Subagent (Latest & Best)

| Subagent | Model | Rationale | Task Type |
|----------|-------|-----------|-----------|
| **critique** | `gemini-2.5-pro` | **Latest & Best:** 74% benchmark (highest for code review). Best instruction-following, self-correction, minimal bugs. 1M context window. Latest model with best performance. | Quality review (latest best model) |
| **security** | `o3` | **Latest & Best:** Designed for hardest problems. Security requires deepest reasoning for attack vectors, edge cases. Most critical task - worth using the most powerful model. | Security review (complex, ambiguous) |
| **prompt-refiner** | `gemini-2.5-pro` | **Latest & Best:** 74% benchmark. Thinking model - takes initiative, plans ahead, understands intent. Best for planning/problem-solving. Latest model with best performance. | Prompt refinement (planning, understanding) |
| **documentation** | `fast` | **Optimal:** Simple task, doesn't need latest models. Follows templates precisely. Cost-efficient for frequent use. Fast model is sufficient. | Documentation generation (simple, directed) |

---

## 🧠 Model Characteristics (Based on Cursor Official Docs)

### Thinking Models (Take Initiative, Plan Ahead)
**Examples:** `claude-4-opus`, `gemini-2.5-pro`, `o3`

**Best for:**
- Exploring ideas
- Refactoring broadly
- Planning and problem-solving
- Complex reasoning
- Tasks where model should act independently

**Used by:**
- `prompt-refiner` (gemini-2.5-pro) - Needs to infer intent and synthesize improvements
- `security` (o3) - Needs deep reasoning for complex vulnerabilities

### Non-Thinking Models (Follow Instructions Closely)
**Examples:** `claude-4-sonnet`, `gpt-4.1`

**Best for:**
- Precise, controlled changes
- Predictable behavior
- Following checklists
- Directed tasks
- When you want tight control

**Used by:**
- `critique` (claude-4-sonnet) - Needs predictable, consistent scoring following strict checklist

### Fast Models
**Best for:**
- Simple, straightforward tasks
- Cost-sensitive operations
- Template-based generation

**Used by:**
- `documentation` (fast) - Simple template-based generation

---

## 💰 Cost vs Quality Trade-offs

| Subagent | Model Cost | Frequency | Total Impact |
|----------|------------|-----------|--------------|
| **critique** | High (gemini-2.5-pro) | High (after every deliverable) | **Worth it** - Latest & best (74% benchmark), catches issues early, fewer iterations |
| **security** | Very High (o3) | Medium (auth/payments/sensitive) | **Critical** - Latest & best for complex reasoning, security is worth the cost |
| **prompt-refiner** | High (gemini-2.5-pro) | Low (Phase 0 only) | **Worth it** - Latest & best (74% benchmark), prevents downstream issues |
| **documentation** | Low (fast) | Medium (on request/releases) | **Optimal** - Simple task, fast model sufficient, low cost |

---

## ✅ Why These Models? (Latest & Best Selection)

### critique → gemini-2.5-pro
**Task Characteristics:**
- Follows strict checklist (workflow adherence, quality thresholds)
- Needs accurate, consistent scoring (0-100%)
- Should catch all issues and provide thorough reviews
- Runs frequently (after every deliverable)

**Why gemini-2.5-pro (Latest & Best):**
- ✅ **Latest model** - Most recent and advanced
- ✅ **Best performance** - 74% benchmark (highest for code review)
- ✅ **Superior instruction-following** - Better at following complex review criteria
- ✅ **Self-correction** - Catches and fixes its own mistakes
- ✅ **Minimal bugs** - Fewer iterations needed, faster fixes
- ✅ **1M context window** - Can review large codebases
- ✅ **Worth the cost** - Best quality for critical quality gate

### security → o3
**Task Characteristics:**
- Deep reasoning to find subtle vulnerabilities
- Complex problem-solving (attack vectors, edge cases)
- Needs to think through system interactions
- Most critical task (security breaches are expensive)

**Why o3 (Latest & Best):**
- ✅ **Latest model** - Most advanced reasoning model available
- ✅ **Designed for hardest problems** - Security is complex and ambiguous
- ✅ **Deepest reasoning** - Thinks through attack vectors more thoroughly than any other model
- ✅ **Catches subtle vulnerabilities** - Finds issues others miss
- ✅ **Worth the cost** - Security is critical, expensive to fix later
- ✅ **Perfect fit** - Matches "complex bugs or deep reasoning" from Cursor docs

### prompt-refiner → gemini-2.5-pro
**Task Characteristics:**
- Understands intent and synthesizes improvements
- Plans and explores options
- Needs to infer what's missing
- Should take initiative to improve prompts

**Why gemini-2.5-pro (Latest & Best):**
- ✅ **Latest model** - Most recent and advanced
- ✅ **Best performance** - 74% benchmark (highest)
- ✅ **Thinking model** - Takes initiative, plans ahead
- ✅ **Planning/problem-solving** - Best for exploring options
- ✅ **Understanding** - Infers user intent from ambiguous prompts
- ✅ **Assertive** - Makes decisions with minimal prompting
- ✅ **1M context window** - Can analyze large prompts
- ✅ **Perfect fit** - Matches "planning or problem-solving" from Cursor docs

### documentation → fast
**Task Characteristics:**
- Follows templates precisely
- Predictable output
- Simple, straightforward task
- Can run frequently

**Why fast:**
- ✅ **Simple task** - Template-based generation doesn't need complex reasoning
- ✅ **Cost-efficient** - Low cost allows frequent use
- ✅ **Sufficient quality** - Fast models are adequate for documentation
- ✅ **Perfect fit** - Matches "simple tasks" from Cursor docs

---

## 🔄 Alternative Options

If cost is a concern, you can switch to:

**Cost-Optimized (if needed):**
- `critique`: `fast` (cheaper, but less predictable - not recommended)
- `security`: `gemini-2.5-pro` (still excellent, cheaper than o3)
- `prompt-refiner`: `claude-4-sonnet` (non-thinking, cheaper, but less initiative)
- `documentation`: `fast` (already optimal)

**Latest & Best (current):**
- `critique`: `gemini-2.5-pro` (latest, 74% benchmark - BEST performer for code review)
- `security`: `o3` (latest, designed for hardest problems - BEST for complex security reasoning)
- `prompt-refiner`: `gemini-2.5-pro` (latest, 74% benchmark - BEST for planning/problem-solving)
- `documentation`: `fast` (optimal for simple task - latest models not needed)

**Current Selection:** Latest & best models - Using most recent and highest-performing models for all critical tasks.

---

## 📚 Official Model Recommendations (From Cursor Docs)

Based on Cursor's official model selection guide:

| Task Type | Recommended Models | Our Selection | Match |
|-----------|-------------------|---------------|-------|
| **Directed changes** | `claude-4-sonnet`, `gemini-2.5-pro` | `critique`: `claude-4-sonnet` | ✅ Perfect |
| **Codebase navigation/search** | `gemini-2.5-pro`, `claude-4-opus`, `o3` | N/A | - |
| **Planning/problem-solving** | `claude-4-opus`, `gemini-2.5-pro` | `prompt-refiner`: `gemini-2.5-pro` | ✅ Perfect |
| **Complex bugs/deep reasoning** | `o3` | `security`: `o3` | ✅ Perfect |
| **Simple tasks** | `fast` | `documentation`: `fast` | ✅ Perfect |

**All selections match Cursor's official recommendations! ✅**

---

**Model selection optimized for each subagent's specific needs! ✅**

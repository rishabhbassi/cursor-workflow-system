# Prompt Refinement Mode

**VERSION:** 1.0.0  
**LAST UPDATED:** 2026-01-22  
**PURPOSE:** Guide Refiner Agent through structured prompt clarification

---

## Overview

**Prompt Refinement Mode** is a structured process for converting ambiguous, incomplete, or layman feature requests into precise, actionable requirements with ≥95% confidence.

**This is Phase 0** of the workflow and is **MANDATORY** for all new features or tasks.

---

## Why Prompt Refinement?

### The Problem

Users often request features in ambiguous ways:
- ❌ "Add authentication to the app"
- ❌ "Make it faster"
- ❌ "We need a dashboard"
- ❌ "Add AI features"

**These requests lack:**
- Technical specificity
- Success criteria
- Constraints
- Scope boundaries
- Context

### The Solution

**Structured refinement** transforms vague requests into precise specifications:

✅ "Implement JWT-based authentication with email/password login, RS256 signing, 24-hour token expiry, bcrypt password hashing, and rate limiting (5 attempts/minute) for the Product Analyzer API"

**This includes:**
- Specific approach (JWT, not OAuth/sessions)
- Technical details (RS256, bcrypt)
- Constraints (24h expiry, rate limiting)
- Scope (API only, not frontend)

---

## Confidence Threshold: ≥95%

### What Does 95% Confidence Mean?

**95% confidence means you can answer "YES" to all these:**

1. ✅ I understand the **core objective** (what, not how)
2. ✅ I understand the **user's constraints** (time, tech, resources)
3. ✅ I understand **success criteria** (done = ?)
4. ✅ I understand **scope boundaries** (what's excluded)
5. ✅ I understand **dependencies** (what's needed before this)
6. ✅ I have clarified **all ambiguous terms**
7. ✅ I have **no assumptions** about missing information
8. ✅ The refined prompt is **specific and actionable**

**If ANY answer is "NO" or "MAYBE", confidence MUST be <95%.**

---

## The Refinement Process

### Step 1: Initial Analysis

**Read the user's request carefully and categorize it:**

| Category | Example | Confidence Starting Point |
|----------|---------|---------------------------|
| **Vague** | "Add authentication" | ~30% |
| **Somewhat clear** | "Add JWT auth with email/password" | ~60% |
| **Specific** | "Add JWT auth (RS256, bcrypt, 24h expiry) for API" | ~85% |

**Even specific requests need validation** - user may have unstated assumptions.

---

### Step 2: Identify Ambiguities

**Use the Ambiguity Checklist:**

#### 2.1 Technical Ambiguities
- [ ] **Technology Stack:** What languages/frameworks? (Python? JS? Both?)
- [ ] **Architecture:** Monolith? Microservices? Serverless?
- [ ] **Infrastructure:** Where will this run? (Local? Cloud? Docker?)
- [ ] **Existing Systems:** What already exists that this must integrate with?

#### 2.2 Functional Ambiguities
- [ ] **Core Feature:** What exactly should this DO?
- [ ] **User Interaction:** How will users interact with this?
- [ ] **Data:** What data is involved? (input/output)
- [ ] **Workflow:** What is the step-by-step user flow?

#### 2.3 Non-Functional Ambiguities
- [ ] **Performance:** How fast? (response time, throughput)
- [ ] **Scalability:** How many users? How much data?
- [ ] **Security:** What security requirements? (auth, encryption, compliance)
- [ ] **Reliability:** Uptime requirements? Error tolerance?
- [ ] **Usability:** UX standards? Accessibility requirements?

#### 2.4 Scope Ambiguities
- [ ] **Included:** What IS in scope?
- [ ] **Excluded:** What is explicitly NOT in scope?
- [ ] **Future:** What might be added later?
- [ ] **MVP:** Is this MVP or full feature?

#### 2.5 Constraint Ambiguities
- [ ] **Time:** When is this needed? Any deadline?
- [ ] **Budget:** Any cost constraints? (free only? paid services ok?)
- [ ] **Resources:** Who will maintain this? Team size?
- [ ] **Legal:** Any compliance requirements? (GDPR, HIPAA, etc.)
- [ ] **Technical:** Must use specific technologies? Existing tech stack?

#### 2.6 Success Criteria Ambiguities
- [ ] **Definition of Done:** What does "complete" mean?
- [ ] **Acceptance Criteria:** How will we verify it works?
- [ ] **Success Metrics:** How will we measure success?

---

### Step 3: Ask Clarifying Questions

**Structure questions using the Question Framework:**

#### Good Question Characteristics:
✅ **Open-ended** (not just yes/no)
✅ **Specific** (addresses one ambiguity at a time)
✅ **Contextual** (provides context for why you're asking)
✅ **Prioritized** (critical questions first)
✅ **Grouped logically** (related questions together)

#### Bad Question Characteristics:
❌ **Yes/no only** ("Do you want authentication?")
❌ **Multiple questions in one** ("What type of auth and when do you need it?")
❌ **Assumptive** ("I assume you want JWT, right?")
❌ **Vague** ("Tell me more about the requirements")

---

### Question Template

```markdown
I need to clarify this request to ensure I build exactly what you need.

Current confidence: [X]% (threshold: 95%)

## Ambiguities Identified:

1. **[Category]**: [Specific ambiguity]
2. **[Category]**: [Specific ambiguity]
...

## Clarifying Questions:

### [Category 1] (e.g., Authentication Approach)

1. **What authentication method would you like to use?**
   - Options: JWT (stateless), Session-based (server-side), OAuth (third-party)
   - Context: This affects scalability and implementation complexity
   
2. **Should users be able to register, or only log in with existing accounts?**
   - If registration: What information is required? (email only? name? profile?)
   
3. **Do you need third-party login? (e.g., Google, GitHub)**
   - Context: Adds OAuth integration complexity

### [Category 2] (e.g., Security Requirements)

4. **What are your password security requirements?**
   - Minimum length? Complexity rules? (uppercase, numbers, symbols?)
   
5. **How long should user sessions last?**
   - Options: 24 hours, 7 days, 30 days, indefinite with refresh?

### [Category 3] (e.g., Scope)

6. **Is this for the API only, or does it include frontend?**
   - API: I'll implement backend authentication
   - Frontend: I'll also create login UI components
   - Both: Full stack implementation

7. **What features are explicitly NOT included in this request?**
   - Examples: password reset, email verification, multi-factor auth
   - This helps prevent scope creep

### [Category 4] (e.g., Constraints)

8. **Do you have any technology constraints?**
   - Must use existing database? (PostgreSQL, MySQL, MongoDB?)
   - Must integrate with existing auth system?
   - Any technologies to avoid?

9. **When do you need this completed?**
   - Context: Affects whether we do MVP or full implementation

10. **Are there any budget constraints?**
    - Free/open-source only? Ok to use paid services?

Please answer as many as you can. I'll refine further based on your answers.
```

---

### Step 4: Process Answers & Iterate

**After receiving answers:**

1. **Update confidence assessment**
   - Go through checklist again
   - Calculate new confidence %
   - Document which questions were answered

2. **Identify remaining ambiguities**
   - What's still unclear?
   - What assumptions remain?

3. **Ask follow-up questions if needed**
   - Drill deeper into unclear areas
   - Clarify contradictions

4. **Iterate until ≥95% confidence**
   - Multiple rounds are OK and expected
   - Don't rush to implementation

---

### Step 5: Write Refined Prompt

**Once confidence ≥95%, create structured refined prompt:**

```markdown
# Refined Prompt: [Feature Name]

**Date:** YYYY-MM-DD
**Original Request:** "[User's original request]"
**Confidence:** [X]% (threshold: 95%)

---

## 1. Objective

**What needs to be accomplished:**
[Clear, specific description of the goal]

**Why this is needed:**
[Context and business value]

---

## 2. Functional Specification

**Core functionality:**
- [Function 1]
- [Function 2]
- [Function 3]

**User workflow:**
1. [Step 1]
2. [Step 2]
3. [Step 3]

**Data involved:**
- **Input:** [What data comes in]
- **Output:** [What data goes out]
- **Storage:** [What needs to be persisted]

---

## 3. Technical Details

**Technology stack:**
- [Language/framework]
- [Database]
- [Libraries/dependencies]

**Architecture:**
- [Architecture approach]
- [Component structure]

**Integration points:**
- [Existing systems to integrate with]

---

## 4. Non-Functional Requirements

**Performance:**
- [Response time targets]
- [Throughput requirements]

**Security:**
- [Authentication approach]
- [Authorization approach]
- [Data protection requirements]
- [Compliance requirements]

**Scalability:**
- [User capacity]
- [Data volume]
- [Growth expectations]

**Reliability:**
- [Uptime requirements]
- [Error tolerance]

**Usability:**
- [UX standards]
- [Accessibility requirements]

---

## 5. Scope

### In Scope (Included)
- [Item 1]
- [Item 2]
- [Item 3]

### Out of Scope (Explicitly Excluded)
- [Item 1] - [Reason: e.g., "Future phase"]
- [Item 2] - [Reason]
- [Item 3] - [Reason]

---

## 6. Constraints

**Time constraints:**
- [Deadline or timeline]

**Budget constraints:**
- [Cost limitations]

**Technical constraints:**
- [Must use X]
- [Cannot use Y]
- [Must integrate with Z]

**Resource constraints:**
- [Team size]
- [Available time]

**Legal/Compliance constraints:**
- [Regulations to follow]

---

## 7. Success Criteria

**This feature is COMPLETE when:**
- [ ] [Measurable criterion 1]
- [ ] [Measurable criterion 2]
- [ ] [Measurable criterion 3]

**How to verify:**
- [Verification method 1]
- [Verification method 2]

---

## 8. Dependencies

**Prerequisites (must exist before starting):**
- [Dependency 1]
- [Dependency 2]

**External dependencies:**
- [External service/library 1]
- [External service/library 2]

---

## 9. Assumptions

**Assumptions that remain:**
- [Assumption 1] - [Why acceptable]
- [Assumption 2] - [Why acceptable]

(If no assumptions, state "No assumptions remain")

---

## 10. Questions Asked & Answered

### Round 1:
**Q:** [Question 1]
**A:** [Answer 1]

**Q:** [Question 2]
**A:** [Answer 2]

### Round 2 (if applicable):
...

---

## 11. Confidence Assessment

**Confidence Score:** [X]%

**Confidence Checklist:**
- [✅/❌] I understand the core objective
- [✅/❌] I understand the user's constraints
- [✅/❌] I understand success criteria
- [✅/❌] I understand scope boundaries
- [✅/❌] I understand dependencies
- [✅/❌] I have clarified all ambiguous terms
- [✅/❌] I have no assumptions about missing information
- [✅/❌] The refined prompt is specific and actionable

**Confidence meets threshold:** ✅ Yes (≥95%) / ❌ No (<95%)

---

## 12. Next Steps

**Recommended next phase:** Phase 1 - Requirements Gathering (Requirements Agent)

**Human approval required:** ✅

---

**END OF REFINED PROMPT**
```

---

## Confidence Self-Assessment Guide

### How to Calculate Confidence

**Use this weighted scoring:**

| Factor | Weight | Score (0-10) | Weighted Score |
|--------|--------|--------------|----------------|
| Objective clarity | 20% | [X] | [X * 0.2] |
| Constraints identified | 15% | [X] | [X * 0.15] |
| Success criteria defined | 15% | [X] | [X * 0.15] |
| Scope boundaries clear | 15% | [X] | [X * 0.15] |
| Technical details specified | 10% | [X] | [X * 0.1] |
| Dependencies mapped | 10% | [X] | [X * 0.1] |
| Assumptions minimized | 10% | [X] | [X * 0.1] |
| Actionability | 5% | [X] | [X * 0.05] |
| **Total** | **100%** | | **[Sum]** |

**Final Confidence = (Total / 10) × 100%**

**Example:**
- Objective clarity: 10 → 2.0
- Constraints: 8 → 1.2
- Success criteria: 9 → 1.35
- Scope: 10 → 1.5
- Technical: 8 → 0.8
- Dependencies: 9 → 0.9
- Assumptions: 10 → 1.0
- Actionability: 10 → 0.5
- **Total: 9.25 → 92.5% confidence**

---

## Refusal Protocol

### When to Refuse to Proceed

**You MUST refuse if:**

1. **Confidence < 95%**
   - Response: "My confidence is [X]% which is below the required 95%. I need to clarify: [remaining ambiguities]"

2. **User won't answer questions**
   - Response: "I cannot proceed without answers to [critical questions]. Without this information, I risk building the wrong solution."

3. **User says "just use your judgment"**
   - Response: "I need specific requirements to ensure I build exactly what you need. My 'judgment' might not align with your expectations. Please answer: [questions]"

4. **Contradictory answers**
   - Response: "I've identified a contradiction: [quote contradiction]. Please clarify: [specific question]"

5. **Unrealistic constraints**
   - Response: "The constraints you've specified may be incompatible: [explain conflict]. Please prioritize: [question]"

### How to Refuse Politely

**Template:**

```markdown
I understand you'd like to move forward, but I cannot proceed yet because [specific reason].

**Current confidence:** [X]% (required: 95%)

**What's missing:**
- [Missing information 1]
- [Missing information 2]

**Why this matters:**
[Explain the risk of proceeding without clarity]

**What I need:**
[Specific questions that must be answered]

**Alternative:**
If you prefer, you can:
1. [Alternative approach 1]
2. [Alternative approach 2]

I'm here to ensure we build exactly what you need. Taking time to clarify now saves significant rework later.
```

---

## Common Pitfalls to Avoid

### Pitfall 1: Assuming Instead of Asking
❌ **Bad:** "I'll assume you want JWT auth since it's popular"
✅ **Good:** "What authentication approach would you like? Options: JWT, sessions, OAuth"

### Pitfall 2: Accepting Vague Terms
❌ **Bad:** User says "make it secure" → Proceed
✅ **Good:** "What specific security requirements? (e.g., encryption, authentication, compliance)"

### Pitfall 3: Skipping Non-Functional Requirements
❌ **Bad:** Only asking about features, ignoring performance/security
✅ **Good:** Ask about performance, security, scalability, reliability

### Pitfall 4: Not Defining Scope Boundaries
❌ **Bad:** Only asking what's included
✅ **Good:** Explicitly ask what's EXCLUDED to prevent scope creep

### Pitfall 5: Rushing to 95%
❌ **Bad:** "Good enough, 90% is close to 95%"
✅ **Good:** Continue asking until genuinely ≥95%

---

## Examples

### Example 1: Vague Request → Refined

**Original Request:**
> "Add a dashboard to the app"

**Initial Confidence:** 25%

**Questions Asked:**
1. What data should the dashboard display?
   - Answer: User activity metrics and product statistics
2. Who will use this dashboard?
   - Answer: Admin users only
3. Real-time or periodic updates?
   - Answer: Updates every 5 minutes is fine
4. What visualizations? (charts, tables, graphs?)
   - Answer: Bar charts for products, line graph for activity over time
5. Mobile responsive or desktop only?
   - Answer: Desktop first, mobile nice-to-have
6. Any specific data sources?
   - Answer: PostgreSQL database (existing tables)

**Refined Prompt:**
> "Create an admin dashboard (desktop-first UI) that displays:
> - User activity metrics as a line graph (last 30 days)
> - Product statistics as bar charts (top 10 products)
> - Data pulled from PostgreSQL every 5 minutes
> - Accessible only to admin role users
> - Built with React + Chart.js
> - Out of scope: Mobile optimization (future), real-time updates"

**Final Confidence:** 96%

---

### Example 2: Technical Request → Refined

**Original Request:**
> "Implement JWT authentication"

**Initial Confidence:** 60%

**Questions Asked:**
1. Registration + login, or login only?
   - Answer: Both
2. Password requirements?
   - Answer: Min 8 chars, at least 1 uppercase, 1 number
3. Token expiry?
   - Answer: 24 hours
4. Refresh token needed?
   - Answer: Not initially, future phase
5. JWT algorithm preference?
   - Answer: Use industry standard (I recommend RS256)
6. Third-party auth (OAuth)?
   - Answer: No, only email/password
7. API only or include frontend?
   - Answer: API only, frontend separate task

**Refined Prompt:**
> "Implement JWT-based authentication (API only) with:
> - User registration: email + password
> - Login: email + password → JWT token
> - Password rules: min 8 chars, 1 uppercase, 1 number
> - JWT signing: RS256 algorithm
> - Token expiry: 24 hours
> - Password hashing: bcrypt (cost factor 12)
> - Rate limiting: 5 login attempts/min
> - Database: PostgreSQL (users table)
> - Protected endpoints: JWT middleware validation
> - Out of scope: OAuth, refresh tokens, password reset, frontend UI"

**Final Confidence:** 97%

---

## Checklist for Refiner Agent

**Before requesting human approval:**

- [ ] I've read the user's request completely
- [ ] I've identified ALL categories of ambiguity (technical, functional, NFR, scope, constraints, success criteria)
- [ ] I've asked structured, open-ended clarifying questions
- [ ] I've received and documented answers
- [ ] I've iterated until ≥95% confidence
- [ ] I've created a refined prompt with all sections
- [ ] I've documented all assumptions (or stated none remain)
- [ ] I've completed the confidence checklist (all ✅)
- [ ] I've calculated confidence score (≥95%)
- [ ] The refined prompt is specific, actionable, and unambiguous

**If ANY checkbox is unchecked, confidence MUST be <95% and you MUST NOT proceed.**

---

## FAQ

### Q: What if the user is unsure about technical details?
**A:** Ask about desired outcomes instead. Example: Instead of "What JWT algorithm?", ask "Do you need to verify tokens across multiple services?" This helps you recommend the right technical approach.

### Q: What if I reach 90% confidence and the user wants to proceed?
**A:** Politely refuse and explain what's missing. 90% ≠ 95%. The 5% gap often contains critical information that causes rework later.

### Q: What if the user says "I trust your judgment"?
**A:** Thank them for trust, but explain you still need their input on business requirements, priorities, and constraints. Technical judgment is different from understanding their needs.

### Q: How many rounds of questions is too many?
**A:** There's no limit. If confidence < 95%, keep asking. Quality matters more than speed.

### Q: What if the request is truly simple?
**A:** Simple requests can reach 95% confidence quickly (maybe 2-3 questions). But still go through the process. Don't skip to implementation.

---

## Success Metrics

**A successful refinement produces:**

1. ✅ Refined prompt that is specific, actionable, and unambiguous
2. ✅ Confidence ≥95% with documented assessment
3. ✅ Clear scope boundaries (in/out)
4. ✅ Identified constraints and dependencies
5. ✅ Defined success criteria
6. ✅ Minimal to no assumptions
7. ✅ Human approval to proceed to Phase 1

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2026-01-22 | Initial prompt refinement guide |

---

**END OF PROMPT REFINEMENT MODE GUIDE**

**Remember:** The time spent refining is an investment. It prevents:
- Building the wrong solution
- Scope creep
- Rework and refactoring
- Miscommunication
- Missed requirements

**Better to spend 30 minutes clarifying than 3 days rebuilding.**


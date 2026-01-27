# Cursor Workflow System - User Guide

**VERSION:** 1.1.0  
**LAST UPDATED:** 2026-01-22  
**STATUS:** Active

---

## Changelog (v1.1.0)

- **Added:** Codebase Analysis step in Phase 3 example
- **Added:** Codebase Review step in Phase 4 example
- **Added:** Emphasis on reusing existing code
- **Added:** Documentation of affected files in planning
- **Enhanced:** Examples show modified vs new files distinction

---

## 📋 Table of Contents

1. [What is This?](#what-is-this)
2. [Quick Start](#quick-start)
3. [How to Use This System](#how-to-use-this-system)
4. [Step-by-Step Walkthrough](#step-by-step-walkthrough)
5. [What to Expect at Each Phase](#what-to-expect-at-each-phase)
6. [How to Give Approvals](#how-to-give-approvals)
7. [Subagents (Cursor 2.4+)](#subagents-cursor-24)
8. [Common Scenarios](#common-scenarios)
9. [System Limitations](#system-limitations)
10. [Troubleshooting](#troubleshooting)
11. [FAQ](#faq)

---

## What is This?

This is a **complete, self-contained Cursor AI workflow system** designed to guide software development through a **gated, phase-based process** with quality controls at every step.

### Key Characteristics

- ✅ **Structured:** 7 phases from idea to release
- ✅ **Quality-focused:** ≥95% confidence threshold before proceeding
- ✅ **Gated:** Human approval required at each phase
- ✅ **Documented:** Everything is documented automatically
- ✅ **Self-enforcing:** Cursor will follow these rules strictly

### What Makes This Different?

**Traditional AI coding:**
- You: "Build authentication"
- AI: Immediately writes code
- Problems: Wrong assumptions, scope creep, technical debt

**This workflow:**
- You: "Build authentication"
- AI: Asks clarifying questions until ≥95% confident
- AI: Creates requirements document → Gets your approval
- AI: Researches best approaches → Gets your approval
- AI: Creates detailed plan → Gets your approval
- AI: *Then* writes code → Gets your approval
- AI: Tests thoroughly → Gets your approval
- AI: Documents release → Gets your approval

**Result:** Higher quality, fewer surprises, better alignment with your needs.

---

## Quick Start

### For New Features

1. **Tell Cursor what you want** (in plain language)
2. **Answer clarifying questions** (until AI reaches ≥95% confidence)
3. **Review and approve** the refined prompt
4. **Review and approve** the requirements document
5. **Review and approve** the research findings
6. **Review and approve** the implementation plan
7. **Review and approve** the code implementation
8. **Review and approve** the validation results
9. **Review and approve** for release

### Your Role

- **Provide input** when asked
- **Review documents** at each gate
- **Approve or request changes** explicitly
- **Trust the process** - it's designed for quality

### Cursor's Role

- **Ask clarifying questions** until confident
- **Create comprehensive documentation** at each phase
- **Follow the plan strictly**
- **Test thoroughly**
- **Refuse to skip phases** or bypass quality gates

---

## How to Use This System

### Starting a New Feature

**Method 1: Just Ask**

Simply start a Cursor chat with your request:

```
You: "I want to add user authentication to the API"
```

Cursor will automatically:
1. Recognize this is a new feature
2. Enter Phase 0 (Prompt Refinement)
3. Start asking clarifying questions

---

**Method 2: Reference the System Explicitly**

```
You: "Following the Cursor workflow system, I'd like to add authentication"
```

This reminds Cursor to check `.cursor/rules.md` and `WORKFLOW.md` first.

---

### Continuing an Existing Task

When you open a new Cursor session:

```
You: "Let's continue with the authentication feature"
```

Cursor will:
1. Check existing documents in `docs/`
2. Identify which phase was last completed
3. Announce current status
4. Ask if you'd like to proceed

Example response:
```
Cursor: "I can see we've completed Phase 3 (Planning) for authentication.
        Current phase: Phase 4 - Implementation (Engineer Agent)
        Last action: Implementation plan approved
        Next action: Write production code according to plan
        
        Shall I proceed with implementation? (yes/no)"
```

---

### Pausing Work

You can pause at any time:

```
You: "Let's pause here. I need to think about this."
Cursor: "Understood. I've saved progress at Phase 2 (Research).
         When you're ready to continue, just let me know."
```

All progress is saved in `docs/` folders.

---

### Changing Requirements Mid-Process

If you realize requirements need to change:

```
You: "Actually, I want to change the authentication approach"
Cursor: "I'll need to go back to Phase 1 (Requirements) to update the requirements document.
         Current progress will be preserved.
         Shall I proceed with requirements update?"
```

---

## Step-by-Step Walkthrough

### Example: Adding Authentication

#### **You Start:**
```
You: "Add authentication to the product analyzer API"
```

---

#### **Phase 0: Prompt Refinement (5-15 minutes)**

**Cursor (Refiner Agent):**
```
I need to refine this request. Current confidence: 45%

Ambiguities identified:
1. "Authentication" - what type? (JWT, OAuth, sessions?)
2. User management - existing users or new registration?
3. Password requirements?
4. Session duration?
5. Third-party providers?
6. What's in scope vs. out of scope?

Let me ask:
1. What authentication method would you like?
   - JWT (stateless, scalable)
   - Session-based (server-side state)
   - OAuth (third-party, e.g., Google)

2. Should users be able to register, or only login?

3. What password requirements? (length, complexity)

4. How long should tokens/sessions last?

5. Is this for API only, or include frontend UI?

6. What's explicitly NOT included? (password reset, MFA, etc.)

Please answer as many as you can.
```

**You Respond:**
```
You: 
1. JWT is fine
2. Both registration and login
3. Minimum 8 characters, at least one uppercase and one number
4. 24 hours
5. API only, no frontend for now
6. Not included: password reset, email verification, MFA (those are future)
```

**Cursor:**
```
Thank you! A few more details:

7. JWT signing algorithm? (I recommend RS256 for security)
8. Database? (PostgreSQL, MySQL, MongoDB?)
9. Rate limiting to prevent brute-force? (e.g., 5 attempts/minute)
10. Any compliance requirements? (GDPR, HIPAA?)
```

**You:**
```
You:
7. Use whatever is most secure and standard
8. PostgreSQL (already using it)
9. Yes, 5 attempts per minute sounds good
10. GDPR compliance needed
```

**Cursor:**
```
Perfect! Let me create the refined prompt...

[Creates refined prompt document]

Current confidence: 97%

Refined Prompt Summary:
- JWT authentication (RS256 signing)
- Email + password registration and login
- Password: min 8 chars, 1 uppercase, 1 number
- Token expiry: 24 hours
- PostgreSQL database
- Rate limiting: 5 attempts/minute
- GDPR compliant (no PII in tokens)
- API only (no frontend)
- Out of scope: password reset, email verification, MFA

Full refined prompt saved to: docs/requirements/20260122-auth-refined-prompt.md

✅ Confidence threshold met (97% ≥ 95%)

May I proceed to Phase 1 (Requirements Gathering)? (yes/no)
```

**Gate 1: Your Approval**
```
You: "Yes, proceed"
```

---

#### **Phase 1: Requirements Gathering (10-20 minutes)**

**Cursor (Requirements Agent):**
```
Transitioning to Requirements Agent for Phase 1.

I'll now create a formal requirements document using the refined prompt.
This will include:
- Functional requirements (what it must do)
- Non-functional requirements (performance, security, etc.)
- Success criteria (how we know it's done)
- Constraints and dependencies

[Works on document]

Requirements document complete: docs/requirements/20260122-authentication.md

Summary:
- 8 Functional Requirements (FR-1 to FR-8)
- 6 Non-Functional Requirements (NFR-1 to NFR-6)
- 12 Success Criteria
- 5 Constraints identified
- 3 Dependencies mapped
- Scope clearly defined (in/out)

Key highlights:
- FR-1: User registration with email + password
- FR-2: User login with JWT token issuance
- NFR-2: Password hashing with bcrypt (cost 12)
- NFR-3: JWT signing with RS256
- Success: All requirements testable and specific

May I proceed to Phase 2 (Research)? (yes/no)
```

**Gate 2: Your Approval**
```
You: "Let me review the document first"
[You read docs/requirements/20260122-authentication.md]
You: "Looks good. One change: increase rate limit to 10 attempts per minute"
```

**Cursor:**
```
Understood. I'll update NFR-6 to:
"NFR-6: Rate limiting - 10 login attempts per minute per IP"

Document updated. May I proceed to Phase 2 (Research)? (yes/no)
```

**You:**
```
You: "Yes, approved"
```

---

#### **Phase 2: Research (20-40 minutes)**

**Cursor (Researcher Agent):**
```
Transitioning to Researcher Agent for Phase 2.

I'll research:
1. JWT libraries and best practices
2. Password hashing approaches
3. Rate limiting implementations
4. GDPR-compliant authentication patterns

[Researches official documentation]

Research complete: docs/research/20260122-jwt-authentication.md

Alternatives researched:
1. PyJWT (recommended)
   - Pros: Mature, well-tested, RS256 support
   - Cons: Manual token management
   
2. python-jose
   - Pros: More features, easier API
   - Cons: Heavier dependency

3. Authlib
   - Pros: Comprehensive OAuth + JWT
   - Cons: Overkill for our needs

Recommendation: PyJWT + bcrypt + slowapi (rate limiting)

Justification:
- PyJWT is industry standard for JWT (RFC 7519 compliant)
- bcrypt is proven for password hashing (OWASP recommended)
- slowapi integrates easily with FastAPI for rate limiting
- All are mature, well-documented, actively maintained
- Minimal dependencies, high security

Sources cited:
- PyJWT official docs
- RFC 7519 (JWT standard)
- OWASP Authentication Cheat Sheet
- FastAPI security documentation

May I proceed to Phase 3 (Planning)? (yes/no)
```

**Gate 3: Your Approval**
```
You: "Approved"
```

---

#### **Phase 3: Planning (30-60 minutes)**

**Cursor (Architect Agent):**
```
Transitioning to Architect Agent for Phase 3.

🔴 STEP 0: CODEBASE ANALYSIS (Mandatory First Step)
I'm reviewing the existing codebase to identify:
- Reusable components
- Existing patterns to follow
- Files that will need modification
- Potential optimization opportunities

[Analyzes codebase]

Codebase Analysis Complete:
- Found existing db/postgresql.py to reuse for database connections
- Found pattern in agents/product_agent/models.py to follow for schemas
- Identified 3 existing files to modify: main.py, requirements.txt, db/postgresql.py
- No major optimization opportunities found

Now creating detailed implementation plan including:
- Codebase analysis results
- Architecture design
- File structure (NEW + MODIFIED files)
- Data models with schemas
- API contracts (request/response)
- Testing strategy (including regression tests)
- Implementation sequence

[Creates comprehensive plan]

Implementation plan complete: docs/plans/20260122-authentication.md

Plan overview:
- Codebase analysis: Complete ✅
- Architecture: API layer → Service layer → Database layer
- 15 NEW files to create
- 3 EXISTING files to modify (all documented with specific changes)
- 2 database tables (users, refresh_tokens optional)
- 4 API endpoints (/register, /login, /logout, /me)
- 45 tests planned (unit + integration + regression)
- 33-step implementation sequence

File structure:
/auth/
  /models/ (user.py, token.py)
  /schemas/ (auth_schemas.py)
  /routes/ (auth.py)
  /services/ (auth_service.py, password_service.py)
  /middleware/ (jwt_middleware.py)
  /tests/ (comprehensive test suite)

Key design decisions:
- RS256 for JWT (documented in docs/decisions/)
- bcrypt cost factor 12 (security vs performance)
- Stateless authentication (JWT, no server-side sessions)

May I proceed to Phase 4 (Implementation)? (yes/no)
```

**Gate 4: Your Approval**
```
You: "The plan looks thorough. Approved to implement."
```

---

#### **Phase 4: Implementation (1-3 hours depending on complexity)**

**Cursor (Engineer Agent):**
```
Transitioning to Engineer Agent for Phase 4.

🔴 STEP 0: CODEBASE REVIEW (Mandatory First Step)
Reviewing existing codebase before writing any code:
- Checking affected files list from Phase 3 plan ✅
- Examining existing utilities to reuse ✅
- Understanding existing patterns for consistency ✅
- Preparing modifications to existing files ✅

I'll implement according to the plan:
1. Create file structure
2. REUSE existing db connection from db/postgresql.py
3. Implement utilities (password hashing, JWT) - following existing patterns
4. Implement business logic (auth service)
5. Implement API endpoints
6. UPDATE existing files (main.py, requirements.txt, db/postgresql.py)
7. Implement middleware
8. Write comprehensive tests (including regression tests)
9. Document any optimization suggestions found
10. Update documentation

I'll work through the 33-step sequence, testing at each checkpoint.

[Begins implementation]

Step 1/33: Create file structure... ✅
Step 2/33: Update requirements.txt (EXISTING FILE)... ✅
Step 3/33: Create User model (following existing pattern from product_agent)... ✅
Step 4/33: Create migration script... ✅
...

[Several minutes later]

Step 20/33: Implement /register endpoint... ✅
  - Tests written: 5
  - Tests passing: 5 ✅

Step 21/33: Implement /login endpoint... ✅
  - Tests written: 8
  - Tests passing: 8 ✅

...

All 33 steps complete!

Final status:
- Files created: 15
- Files modified: 3
- Tests written: 45
- Tests passing: 45 ✅
- Code coverage: 87%
- Linter errors: 0
- Security issues: 0

Code documentation updated: docs/code_documentation/auth.md

May I proceed to Phase 5 (Testing & Validation)? (yes/no)
```

**Gate 5: Your Approval**
```
You: "Let me review the code quickly"
[You browse the implementation]
You: "Looks solid. Approved for validation."
```

---

#### **Phase 5: Testing & Validation (20-40 minutes)**

**Cursor (QA Agent):**
```
Transitioning to QA Agent for Phase 5.

I'll validate the implementation against requirements:
- Run all tests
- Validate each FR and NFR
- Test all edge cases
- Security checks
- Performance verification

[Runs comprehensive validation]

Validation complete: docs/validation/20260122-authentication-validation.md

Results:
✅ Functional Requirements: 8/8 pass
✅ Non-Functional Requirements: 6/6 pass
✅ Success Criteria: 12/12 complete
✅ Edge Cases: 15/15 handled correctly
✅ Security Checks: All pass
✅ Performance: Login response time <300ms (target <500ms)

Detailed validation:
- FR-1 (Registration): ✅ Users can register with email+password
- FR-2 (Login): ✅ Users receive JWT on successful login
- FR-3 (Token validation): ✅ JWT middleware correctly validates tokens
- NFR-2 (Password hashing): ✅ bcrypt with cost 12 verified
- NFR-3 (JWT signing): ✅ RS256 algorithm confirmed
- NFR-6 (Rate limiting): ✅ 10 attempts/min enforced

Test results:
- Unit tests: 28/28 passed
- Integration tests: 17/17 passed
- Total coverage: 87%

No deviations from requirements detected.
No critical bugs found.

May I proceed to Phase 6 (Documentation & Release)? (yes/no)
```

**Gate 6: Your Approval**
```
You: "Excellent. Approved for release documentation."
```

---

#### **Phase 6: Documentation & Release (15-30 minutes)**

**Cursor (Release Agent):**
```
Transitioning to Release Agent for Phase 6.

I'll prepare release documentation:
- Update CHANGELOG.md
- Create release notes
- Update API documentation
- Document deployment steps

[Prepares documentation]

Release documentation complete!

Updates:
1. CHANGELOG.md updated with v1.1.0 changes
2. Release notes created: docs/release_notes/v1.1.0.md
3. API documentation updated (Swagger)
4. Deployment guide created

CHANGELOG summary:
## [1.1.0] - 2026-01-22
### Added
- JWT authentication system with RS256 signing
- User registration and login endpoints
- Rate limiting (10 attempts/minute)
- JWT middleware for protected routes
### Security
- Password hashing with bcrypt (cost 12)
- GDPR-compliant JWT tokens (no PII in claims)

Release notes include:
- Feature highlights
- Upgrade instructions
- Breaking changes (none in this case)
- Known limitations

Suggested version: v1.1.0 (minor release - new feature, backwards compatible)

May I mark this as ready for release? (yes/no)
```

**Gate 7: Your Final Approval**
```
You: "Approved. Ready to release."
```

**Cursor:**
```
✅ Release approved!

Summary:
- Version: v1.1.0
- Feature: JWT Authentication
- Documentation: Complete
- Tests: 45/45 passing
- Ready for deployment

Deployment notes:
1. Run database migration: `alembic upgrade head`
2. Set environment variables (JWT keys)
3. Restart application
4. Verify health check

Would you like me to create a GitHub release draft? (yes/no)
```

---

### Total Time: ~4-6 hours (for this example)

**Time breakdown:**
- Phase 0 (Refinement): 15 min
- Phase 1 (Requirements): 15 min
- Phase 2 (Research): 30 min
- Phase 3 (Planning): 45 min
- Phase 4 (Implementation): 2 hours
- Phase 5 (Validation): 30 min
- Phase 6 (Documentation): 20 min

**Value delivered:**
- ✅ Fully functional, tested authentication system
- ✅ Comprehensive documentation at every phase
- ✅ No assumptions or surprises
- ✅ Production-ready code
- ✅ Complete audit trail

---

## What to Expect at Each Phase

### Phase 0: Prompt Refinement

**Duration:** 5-30 minutes (depending on request complexity)

**What Cursor Does:**
- Identifies ambiguities in your request
- Asks structured clarifying questions
- Iterates until ≥95% confidence
- Creates refined prompt document

**What You Do:**
- Answer questions honestly and thoroughly
- Ask for clarification if questions are unclear
- Approve refined prompt when satisfied

**Red Flags:**
- ⚠️ Cursor proceeds without asking questions
- ⚠️ Cursor claims confidence without evidence
- ⚠️ Cursor makes assumptions instead of asking

---

### Phase 1: Requirements Gathering

**Duration:** 10-30 minutes

**What Cursor Does:**
- Transforms refined prompt into formal requirements
- Defines functional (FR) and non-functional (NFR) requirements
- Specifies measurable success criteria
- Identifies constraints and dependencies
- Creates requirements document

**What You Do:**
- Review requirements for completeness
- Verify success criteria are realistic
- Confirm constraints are correct
- Approve or request changes

**Red Flags:**
- ⚠️ Requirements are vague or untestable
- ⚠️ Success criteria are subjective
- ⚠️ Scope is unclear (no in/out of scope)

---

### Phase 2: Research

**Duration:** 20-60 minutes (depending on topic)

**What Cursor Does:**
- Researches official documentation only
- Compares 3+ alternatives
- Evaluates pros/cons against requirements
- Makes recommendation with justification
- Creates research report

**What You Do:**
- Review alternatives considered
- Evaluate recommendation reasoning
- Approve or suggest different approach

**Red Flags:**
- ⚠️ Fewer than 2 alternatives researched
- ⚠️ No official sources cited
- ⚠️ Recommendation lacks justification

---

### Phase 3: Planning

**Duration:** 30-90 minutes (depending on complexity)

**What Cursor Does:**
- Designs system architecture
- Defines exact file structure
- Designs data models with schemas
- Specifies complete API contracts
- Plans comprehensive testing strategy
- Creates step-by-step implementation sequence

**What You Do:**
- Review architecture for soundness
- Verify data models are appropriate
- Check API contracts are complete
- Ensure testing strategy is adequate
- Approve or request plan adjustments

**Red Flags:**
- ⚠️ File structure incomplete
- ⚠️ API contracts missing details
- ⚠️ No testing strategy
- ⚠️ Edge cases not addressed

---

### Phase 4: Implementation

**Duration:** 1-8 hours (depending on feature size)

**What Cursor Does:**
- Follows plan exactly
- Writes production-grade code
- Writes tests alongside code
- Runs tests continuously
- Updates code documentation
- Requests approval for any plan deviations

**What You Do:**
- Monitor progress (optional)
- Review code when prompted
- Approve deviations if requested
- Approve final implementation

**Red Flags:**
- ⚠️ Tests are failing
- ⚠️ Code deviates from plan without approval
- ⚠️ Security vulnerabilities present
- ⚠️ Code quality issues (linter errors)

---

### Phase 5: Testing & Validation

**Duration:** 20-60 minutes

**What Cursor Does:**
- Runs all tests (unit, integration, E2E)
- Validates against requirements document
- Tests all edge cases
- Performs security checks
- Tests performance (if NFRs specify)
- Creates validation report

**What You Do:**
- Review validation results
- Verify all requirements met
- Check for any deviations
- Approve or request fixes

**Red Flags:**
- ⚠️ Any tests failing
- ⚠️ Requirements not fully met
- ⚠️ Security issues detected
- ⚠️ Performance below targets

---

### Phase 6: Documentation & Release

**Duration:** 15-45 minutes

**What Cursor Does:**
- Updates CHANGELOG.md
- Creates release notes
- Updates API documentation
- Updates README (if needed)
- Prepares deployment notes
- Suggests version number

**What You Do:**
- Review changelog accuracy
- Review release notes completeness
- Approve version number
- Approve for release

**Red Flags:**
- ⚠️ CHANGELOG incomplete
- ⚠️ Breaking changes not documented
- ⚠️ Migration guide missing (if needed)

---

## Subagents (Cursor 2.4+)

The workflow system includes **5 specialized subagents** that work automatically in the background to improve quality and catch issues early.

### What are Subagents?

Subagents are specialized AI assistants that run in parallel with their own context. They focus on specific tasks like quality review, security, or reasoning validation.

### Available Subagents

1. **Critique Subagent** (`critique.md`)
   - **Purpose:** Quality review with ≥95% threshold
   - **When:** After every deliverable (code, docs, plans)
   - **What it does:** Reviews output, scores 0-100%, provides feedback
   - **Runs:** Automatically in background during all phases

2. **Reasoning Validator** (`reasoning-validator.md`) ⭐ **MOST CRITICAL**
   - **Purpose:** Validates reasoning BEFORE actions
   - **When:** Before every code edit, decision, or phase transition
   - **What it does:** Questions assumptions, checks logic, validates approach
   - **Runs:** On-demand before actions (uses o3 model)

3. **Prompt Refiner** (`prompt-refiner.md`)
   - **Purpose:** Refines vague/incomplete prompts
   - **When:** Phase 0, continuously during prompt refinement
   - **What it does:** Self-critiques prompts until ≥95% confidence
   - **Runs:** Continuously in background during Phase 0

4. **Documentation Subagent** (`documentation.md`)
   - **Purpose:** Creates code documentation (opt-in only)
   - **When:** Only when you explicitly request it, or for releases
   - **What it does:** Asks which docs you need (API docs? Code docs? README?)
   - **Runs:** On-demand when requested (does NOT document workflow deliverables)

5. **Security Subagent** (`security.md`)
   - **Purpose:** Security-focused code review
   - **When:** Phase 3 (planning), Phase 4 (implementation), Phase 5 (validation)
   - **What it does:** Checks for vulnerabilities, security issues
   - **Runs:** Continuously in background during planning/implementation

### How Subagents Work

- **Automatic:** Most subagents run automatically when needed
- **Parallel:** They work in parallel, not blocking your main workflow
- **Background:** They analyze work as it progresses
- **Quality Gates:** They ensure quality before proceeding

### You Don't Need to Do Anything

Subagents work automatically! You'll see their feedback in Cursor's responses, but you don't need to manually invoke them.

**Exception:** Documentation subagent will **ask you** which specific docs you need before creating anything.

---

## How to Give Approvals

### Explicit Approval

**Clear "Yes":**
- ✅ "Yes, proceed"
- ✅ "Approved"
- ✅ "Continue to Phase X"
- ✅ "Looks good, go ahead"
- ✅ "Approved to implement"

### Implicit Approval (Acceptable)
- ✅ "Let's move forward"
- ✅ "Ready for next phase"

### NOT Approval (Cursor should NOT proceed)
- ❌ "Hmm" (ambiguous)
- ❌ "OK" (too casual, might be acknowledgment not approval)
- ❌ Silence (no response)
- ❌ "Interesting" (just commenting, not approving)

### Request Changes
- "Please revise [specific item]"
- "I'd like to change [specific aspect]"
- "Can you adjust [specific part]?"

Cursor should:
1. Make requested changes
2. Ask for approval again

### Rejection
- "No, this doesn't work"
- "Reject, let's go back to [previous phase]"
- "Cancel this feature"

Cursor should:
1. Acknowledge rejection
2. Ask what you'd like to do next
3. Not proceed with current plan

---

## Common Scenarios

### Scenario 1: "I Don't Know the Technical Details"

**You:**
```
"I want authentication, but I don't know about JWT vs sessions"
```

**Cursor Should:**
- ✅ Ask about your **goals** not technical preferences
- ✅ Example: "Will you have multiple servers? Do you need mobile app support?"
- ✅ Recommend technical approach based on your goals
- ❌ NOT assume you want JWT just because it's popular

**How to Handle:**
Answer questions about:
- What you're trying to accomplish
- How many users expected
- What platforms (web, mobile, both)
- Any existing systems to integrate with

Let Cursor recommend the technical approach.

---

### Scenario 2: "This is Taking Too Long"

**You:**
```
"Can we skip the research phase? I know I want to use X"
```

**Cursor Should:**
- ❌ **Refuse to skip phases**
- ✅ Explain why research is valuable even if you have a preference
- ✅ Offer to expedite: "I can research X vs alternatives quickly (10-15 min)"

**How to Handle:**
- Trust the process for your first feature
- If truly urgent, consider: "Is this really urgent or just impatient?"
- Remember: Skipping research = higher risk of choosing wrong tool

**Alternative:**
```
You: "I want to use PyJWT specifically"
Cursor: "Understood. I'll research PyJWT vs 2 alternatives to confirm it's appropriate.
         This ensures we're making informed decision. Should take ~15 minutes."
```

---

### Scenario 3: "Cursor Isn't Following the Workflow"

**Symptoms:**
- Cursor writes code without going through phases
- Cursor skips asking clarifying questions
- Cursor doesn't create documentation

**Fix:**
```
You: "Please follow the Cursor workflow system defined in .cursor/rules.md.
      We need to go through proper phases starting with prompt refinement."
```

**If that doesn't work:**
1. Check that `.cursor/rules.md` exists in your repo
2. Explicitly reference the system: "According to WORKFLOW.md, you should be in Phase 0"
3. If still not working, restart Cursor session

---

### Scenario 4: "I Want to Change Mid-Implementation"

**You're in Phase 4 (Implementation):**
```
You: "Actually, I want to add OAuth login too"
```

**Cursor Should:**
- ❌ NOT just add it to current implementation
- ✅ Identify this as scope creep
- ✅ Ask: "This wasn't in requirements. Options:
  1. Add to current scope (requires going back to Phase 1)
  2. Complete current feature, make OAuth a separate feature
  3. Cancel current feature and start over with expanded scope"

**How to Decide:**
- **Minor addition:** Consider adding to scope (go back to Phase 1)
- **Major change:** Better to complete current feature, then do OAuth separately
- **Fundamental change:** May need to cancel and restart

---

### Scenario 5: "Just Make It Like X"

**You:**
```
"Make authentication like GitHub's"
```

**Cursor Should:**
- ✅ Ask specific questions: "What aspects of GitHub's auth? (OAuth? Email+password? 2FA?)"
- ✅ Clarify: "GitHub uses OAuth primarily. Is that what you want, or their backup email+password?"
- ❌ NOT assume which features of GitHub auth you want

**How to Handle:**
Be more specific:
- "Like GitHub's OAuth login flow"
- "Like GitHub's email + password backup option"
- "Like GitHub's 2FA implementation"

---

## System Limitations

### What This System Can Do ✅

1. **Ensure clarity** before implementation (≥95% confidence)
2. **Enforce quality** at every phase
3. **Prevent assumptions** through structured questions
4. **Document everything** automatically
5. **Catch issues early** through validation
6. **Provide audit trail** of all decisions
7. **Reduce rework** by planning thoroughly

### What This System Cannot Do ❌

1. **Read your mind** - You must answer questions
2. **Make business decisions** - You approve at each gate
3. **Guarantee bug-free code** - Testing reduces but doesn't eliminate bugs
4. **Speed up development** - Quality takes time (but saves time long-term)
5. **Work without your input** - Human approval required at gates
6. **Prevent all scope creep** - You must be disciplined about scope
7. **Replace code review** - You should still review code (Cursor just automates best practices)

### Trade-offs

**What You Gain:**
- ✅ Higher code quality
- ✅ Better documentation
- ✅ Fewer surprises
- ✅ Less rework
- ✅ Clearer requirements
- ✅ Better decision tracking

**What You Give Up:**
- ⏱️ **Speed** - Takes longer upfront (but faster overall due to less rework)
- ⚡ **Immediate gratification** - Can't see code instantly
- 🎯 **Flexibility** - Must follow phases (but can pause/adjust)

**Is It Worth It?**

**For small experiments/prototypes:** Maybe not (use traditional approach)
**For production features:** **YES** - quality matters
**For complex features:** **DEFINITELY** - planning prevents disasters
**For team projects:** **HIGHLY RECOMMENDED** - documentation helps collaboration

---

## Troubleshooting

### Problem: Cursor Writes Code Without Going Through Phases

**Solution:**
```
You: "Stop. Please follow the Cursor workflow system. We need to start with Phase 0 (Prompt Refinement).
      Read .cursor/rules.md and WORKFLOW.md first."
```

---

### Problem: Cursor Skips Asking Questions

**Solution:**
```
You: "You haven't asked enough clarifying questions. Your confidence should not be ≥95% yet.
      Please use the PROMPT_REFINEMENT.md guide to ask structured questions."
```

---

### Problem: Cursor Claims Confidence Too Quickly

**Solution:**
```
You: "Please show me your confidence assessment checklist from .cursor/rules.md section 8.
      I don't believe we've reached ≥95% confidence yet."
```

---

### Problem: I Don't Want to Answer So Many Questions

**Response:**
This is a feature, not a bug. Questions ensure Cursor builds what you need.

**Options:**
1. **Answer the questions** (recommended) - Takes 10-15 minutes, prevents hours of rework
2. **Provide more detail upfront** - Anticipate questions and provide comprehensive initial request
3. **Use traditional approach** - Skip this workflow system (but you'll get lower quality)

**Reality Check:**
- If you can't answer the questions, the requirements aren't clear enough to build
- Cursor asking questions = Cursor doing its job
- Better to clarify now than rebuild later

---

### Problem: A Phase is Taking Too Long

**Check:**
- Is the feature complex? (Complex features take longer)
- Is Cursor researching thoroughly? (Research phase can take 30-60 min)
- Is Cursor writing comprehensive tests? (This is good!)

**If Genuinely Stuck:**
```
You: "Are you stuck? What's taking so long?"
Cursor: [Should explain what it's working on]
```

**If Cursor is Stuck:**
```
You: "Please document where you're stuck and ask for my help"
```

---

### Problem: I Need to Modify the Workflow

**You can modify:**
- `.cursor/rules.md` - Change rules or add exceptions
- `WORKFLOW.md` - Adjust phases or gates
- `AGENTS.md` - Modify agent roles

**How:**
1. Edit the file directly
2. Update version number
3. Document change reason in `docs/decisions/`
4. Tell Cursor: "I've updated the workflow rules, please re-read them"

**Warning:**
- Don't remove safety checks without understanding consequences
- Don't skip approval gates (defeats the purpose)
- Don't lower confidence threshold below 90%

---

## FAQ

### Q: How long does the full workflow take?

**A:** Depends on feature complexity:
- **Simple feature** (e.g., add one API endpoint): 1-2 hours total
- **Medium feature** (e.g., authentication): 4-6 hours total
- **Complex feature** (e.g., payment integration): 8-16 hours total

Remember: This includes documentation, testing, and validation. Traditional approach might code faster but takes longer when you include rework.

---

### Q: Can I skip phases for simple features?

**A:** Only with explicit exceptions:
- **Bug fixes:** Can skip to Phase 4 if bug is obvious
- **Documentation-only:** Can skip to Phase 6
- **Everything else:** Go through all phases

**Why?** "Simple" features often aren't as simple as they seem. Better safe than sorry.

---

### Q: What if I disagree with Cursor's recommendation?

**A:** You're the human, you decide!

**Process:**
1. Cursor makes recommendation (e.g., "I recommend PyJWT")
2. You can accept or reject
3. If you reject, Cursor should ask: "Which alternative do you prefer?"
4. Cursor documents your decision in `docs/decisions/`
5. Cursor proceeds with your choice

**Your approval at Gate X means you own that decision.**

---

### Q: Can multiple people use this system?

**A:** Yes, but with coordination:
- All documents are in `docs/` (commit to git)
- Each person can pick up where the last left off
- Use git for version control of documents
- Consider adding "Approved by: [Name]" to gate approvals

---

### Q: What if requirements change after implementation?

**A:** Common scenario:

**Option 1: Minor change**
- Go back to Phase 1
- Update requirements document
- Create new decision record explaining change
- Continue from Phase 3 (update plan)

**Option 2: Major change**
- Consider if this should be a new feature
- Don't force-fit into existing implementation
- Start new workflow for new feature

---

### Q: How do I know if Cursor is following the rules?

**Check:**
- ✅ Is Cursor asking clarifying questions? (Phase 0)
- ✅ Is Cursor creating documents in `docs/`? (All phases)
- ✅ Is Cursor requesting approval at gates? (All phases)
- ✅ Is Cursor refusing when confidence < 95%? (Phase 0)
- ✅ Is Cursor writing tests? (Phase 4)

**Red flags:**
- ❌ Cursor writes code without planning
- ❌ Cursor makes assumptions without asking
- ❌ Cursor skips documentation
- ❌ Cursor doesn't write tests

---

### Q: This seems like overkill for my project

**A:** Consider:
- **Prototype/experiment:** Maybe skip this system (use traditional approach)
- **Personal project, no stakes:** Your choice
- **Production application:** This system will save you time long-term
- **Team project:** Documentation alone makes this worthwhile
- **Client project:** Absolutely use this (audit trail is valuable)

**Rule of thumb:** If you care about quality, use this system.

---

### Q: Can I partially use this system?

**A:** Not recommended, but possible:
- **Minimum:** Use Phase 0 (Prompt Refinement) - ensures clarity
- **Moderate:** Use Phases 0-3 (Refinement, Requirements, Research, Planning) - good documentation
- **Full:** Use all phases - maximum quality

**Don't:** Skip Phase 0 (Prompt Refinement) - that defeats the core purpose

---

## Next Steps

### To Start Using This System:

1. ✅ **Verify files exist:**
   - `.cursor/rules.md`
   - `AGENTS.md`
   - `WORKFLOW.md`
   - `PROMPT_REFINEMENT.md`
   - `docs/templates/` (all templates)

2. ✅ **Read this README** (you're doing it!)

3. ✅ **Start with a simple feature** to learn the workflow

4. ✅ **Trust the process** - let Cursor ask questions

5. ✅ **Provide clear approvals** at each gate

6. ✅ **Review documents** before approving

7. ✅ **Give feedback** - help improve the system

### For Your First Feature:

Pick something **medium complexity** (not trivial, not huge):
- ✅ Good: "Add user profile endpoints"
- ✅ Good: "Implement pagination for product list"
- ❌ Too simple: "Fix typo in documentation"
- ❌ Too complex: "Build entire payment processing system"

### Success Criteria for Your First Feature:

You'll know this system works when:
- ✅ Cursor asked clarifying questions before coding
- ✅ You have comprehensive documentation in `docs/`
- ✅ Implementation matches your expectations
- ✅ Code has tests and they pass
- ✅ You understand what was built and why

---

## Support & Feedback

### If You Encounter Issues:

1. **Check this README** - Most questions answered here
2. **Check `.cursor/rules.md`** - Behavior rules explained
3. **Check `WORKFLOW.md`** - Phase details explained
4. **Try explicit instructions** - "Follow .cursor/rules.md strictly"

### If System Needs Improvement:

1. Document the issue in `docs/decisions/`
2. Propose modification to rules/workflow
3. Update relevant `.md` files
4. Version and date your changes

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.1.0 | 2026-01-22 | Added codebase analysis requirements, optimization suggestions, impact verification |
| 1.0.0 | 2026-01-22 | Initial workflow system |

---

## Final Thoughts

### This System is for:
- ✅ Developers who value **quality over speed**
- ✅ Teams who need **documentation and audit trails**
- ✅ Projects where **requirements clarity matters**
- ✅ Production applications with **real users**

### This System is NOT for:
- ❌ Quick experiments where quality doesn't matter
- ❌ Disposable prototypes
- ❌ When you know exactly what you want and just need code typed out
- ❌ Highly iterative exploratory work

### Philosophy:

> **"Slow is smooth, smooth is fast."**

Taking time to plan, document, and validate leads to:
- Fewer bugs
- Less rework
- Better architecture
- Clearer communication
- Higher quality outcomes

**The goal isn't to slow you down - it's to speed you up by preventing costly mistakes.**

---

**END OF USER GUIDE**

Good luck with your development! 🚀

---

## Quick Reference Card

```
PHASE 0: Prompt Refinement
├─ Ask questions until ≥95% confidence
├─ Create refined prompt
└─ [GATE 1] → Human approval

PHASE 1: Requirements Gathering
├─ Define FR (functional requirements)
├─ Define NFR (non-functional requirements)
└─ [GATE 2] → Human approval

PHASE 2: Research
├─ Research 3+ alternatives
├─ Recommend with justification
└─ [GATE 3] → Human approval

PHASE 3: Planning
├─ Design architecture
├─ Define file structure
├─ Plan testing strategy
└─ [GATE 4] → Human approval

PHASE 4: Implementation
├─ Write code + tests
├─ Follow plan exactly
└─ [GATE 5] → Human approval

PHASE 5: Testing & Validation
├─ Validate against requirements
├─ Run all tests
└─ [GATE 6] → Human approval

PHASE 6: Documentation & Release
├─ Update CHANGELOG
├─ Create release notes
└─ [GATE 7] → Human approval → RELEASE
```


# Cursor Workflow System - Phase Definitions

**VERSION:** 1.2.0  
**LAST UPDATED:** 2026-01-22  
**STATUS:** ACTIVE

---

## Changelog (v1.2.0)

- **Added:** Sync Review step in Session Startup Protocol
- **Added:** Repository change detection and summarization
- **Added:** Impact assessment for incoming changes
- **Added:** Support for auto-versioning scripts
- **Added:** Git hooks for changelog enforcement

## Changelog (v1.1.0)

- **Added:** Core Principle #6: Iterative refinement
- **Added:** Mandatory Codebase Analysis step in Phase 3 (STEP 0)
- **Added:** Affected Files List requirement in Phase 3
- **Added:** Reusable Components identification in Phase 3
- **Added:** Optimization Opportunities documentation in Phase 3
- **Added:** Mandatory Codebase Review step in Phase 4 (STEP 0)
- **Added:** Implementation Iteration Cycle (Write → Test → Fix → Repeat)
- **Added:** Validation Iteration Cycle (Test → Fix → Retest)
- **Added:** Codebase Integration Checklist in Phase 4
- **Added:** DRY enforcement (no duplicating existing code)
- **Added:** Regression testing requirements
- **Enhanced:** Exit criteria to include codebase integration checks
- **Enhanced:** All checklists with impact verification items

---

## Overview

This document defines the **mandatory, gated, phase-based workflow** for all software development in this repository.

**Core Principles:**
1. **Sequential phases** - Follow all phases by default (user CAN request skips - see `.cursorrules`)
2. **Approval gates** - Human approval required at each gate
3. **Quality-first** - Each phase must meet standards before proceeding
4. **Documentation** - Ask user if documentation is needed (don't auto-create for small tasks)
5. **Confidence-driven** - Only proceed when confidence ≥95%
6. **Iterative refinement** - Repeat within each phase until quality threshold met
7. **Testing is mandatory** - Phase 5 can NEVER be skipped

---

## Workflow Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                     NEW FEATURE REQUEST                         │
└────────────────────────────┬────────────────────────────────────┘
                             │
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 0: PROMPT REFINEMENT           │
         │  Agent: Refiner                       │
         │  Output: Refined prompt document      │
         │  Confidence: ≥95%                     │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 1: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 1: REQUIREMENTS GATHERING      │
         │  Agent: Requirements Agent            │
         │  Output: Requirements document        │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 2: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 2: RESEARCH                    │
         │  Agent: Researcher Agent              │
         │  Output: Research report              │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 3: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 3: PLANNING                    │
         │  Agent: Architect Agent               │
         │  Output: Implementation plan          │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 4: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 4: IMPLEMENTATION              │
         │  Agent: Engineer Agent                │
         │  Output: Production code + tests      │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 5: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 5: TESTING & VALIDATION        │
         │  Agent: QA Agent                      │
         │  Output: Validation report            │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 6: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
         ┌───────────────────────────────────────┐
         │  PHASE 6: DOCUMENTATION & RELEASE     │
         │  Agent: Release Agent                 │
         │  Output: Changelog, release notes     │
         └───────────────────┬───────────────────┘
                             │
                    ┌────────▼────────┐
                    │  GATE 7: HUMAN  │
                    │  APPROVAL       │
                    └────────┬────────┘
                             │ ✅ Approved
                             ▼
                    ┌─────────────────┐
                    │    RELEASED     │
                    └─────────────────┘
```

---

## Phase 0: Prompt Refinement

### Purpose
Convert layman, ambiguous, or incomplete user requests into structured, unambiguous requirements with ≥95% confidence.

### Agent Role
**Refiner Agent** (see `AGENTS.md`)

### Entry Criteria
- User provides a feature request or task description

### Process
1. **Read** user's request carefully
2. **Identify** ALL ambiguities:
   - Vague terms (e.g., "fast", "secure", "user-friendly")
   - Missing information (e.g., technology stack, constraints, success criteria)
   - Assumptions (e.g., "users will...", "system should...")
   - Scope boundaries (what's included vs. excluded)
3. **Ask** structured clarifying questions:
   - Use open-ended questions when possible (not just yes/no)
   - Group related questions logically
   - Prioritize critical questions first
4. **Rewrite** the prompt into structured format:
   - **Objective:** What needs to be accomplished (the "what", not "how")
   - **Context:** Why this is needed, current state
   - **Constraints:** Technical, time, budget, legal limitations
   - **Success Criteria:** How we know when it's done
   - **Scope:** What's included and explicitly what's excluded
5. **Self-assess** confidence:
   - Use the confidence checklist (see `.cursor/rules.md` section 8)
   - Must reach ≥95% confidence
   - If <95%, continue asking questions
6. **Iterate** until confidence ≥95% OR user refuses to clarify

### Outputs
- **Deliverable:** Refined prompt document
- **Location:** `docs/requirements/YYYYMMDD-[feature]-refined-prompt.md`
- **Contents:**
  - Original user request (quoted)
  - List of questions asked and answers received
  - Refined prompt (structured)
  - Confidence assessment with checklist
  - Remaining assumptions (if any)

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Confidence < 95%
- User has not answered critical questions
- Ambiguities remain unresolved

✅ **MAY PROCEED if:**
- Confidence ≥95%
- All critical questions answered
- Refined prompt is structured and unambiguous
- **AND human explicitly approves to proceed**

### Gate 1: Human Approval
**Human must explicitly say one of:**
- "yes", "yes proceed", "approved", "proceed", "go ahead", "do it"
- Any clear affirmative with intent to proceed

**Do NOT proceed on:** "ok", "sure", "hmm", "maybe", or silence.
- "Continue to Phase 1"

**OR human may say:**
- "Revise the refined prompt" → Stay in Phase 0
- "I need to think about this" → STOP, wait for user
- "Cancel" → STOP, don't proceed

### Template
See `PROMPT_REFINEMENT.md` for detailed template and process.

---

## Phase 1: Requirements Gathering

### Purpose
Transform refined prompt into formal, testable requirements with clear acceptance criteria.

### Agent Role
**Requirements Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 0 complete with human approval
- Refined prompt document exists
- Confidence ≥95%

### Process
1. **Use** the template: `docs/templates/requirements.md`
2. **Define** functional requirements (FR):
   - What the system MUST do
   - Observable behaviors
   - User interactions
   - Each requirement must be testable
3. **Define** non-functional requirements (NFR):
   - Performance (response time, throughput)
   - Security (authentication, encryption, compliance)
   - Scalability (concurrent users, data volume)
   - Usability (UX standards, accessibility)
   - Reliability (uptime, error rates)
4. **Specify** success criteria:
   - Measurable outcomes (not subjective)
   - How to verify each requirement
   - "Done" checklist
5. **Identify** constraints:
   - Technical (existing systems, technologies)
   - Business (budget, timeline, legal)
   - Resource (team size, availability)
6. **Map** dependencies:
   - What must exist before this
   - What this enables after completion
7. **Define** scope boundaries:
   - What's IN scope (included)
   - What's OUT of scope (explicitly excluded to prevent scope creep)
8. **Document** assumptions that remain

### Outputs
- **Deliverable:** Requirements document
- **Location:** `docs/requirements/YYYYMMDD-[feature-name].md`
- **Contents:**
  - Functional requirements (FR-1, FR-2, ...)
  - Non-functional requirements (NFR-1, NFR-2, ...)
  - Success criteria checklist
  - Constraints list
  - Dependency map
  - Scope (in/out)
  - Risk assessment

### Quality Checklist
- [ ] Every FR is testable (can write a test for it)
- [ ] Every FR has acceptance criteria
- [ ] Every NFR has measurable targets
- [ ] Success criteria are objective (not "user should feel...")
- [ ] Constraints are documented
- [ ] Dependencies identified
- [ ] Scope is clear (in/out)
- [ ] No assumptions left undocumented

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Any requirement is ambiguous or untestable
- Success criteria are subjective
- Constraints are missing
- Dependencies not identified
- Quality checklist incomplete

✅ **MAY PROCEED if:**
- All requirements are clear and testable
- Quality checklist 100% complete
- **AND human explicitly approves requirements**

### Gate 2: Human Approval
**Human reviews:**
- Are requirements complete?
- Are success criteria clear?
- Are constraints realistic?

**Human must explicitly approve or request changes.**

---

## Phase 2: Research

### Purpose
Investigate technologies, approaches, and best practices to inform implementation decisions.

### Agent Role
**Researcher Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 1 complete with human approval
- Requirements document exists
- Clear research questions from requirements

### Process
1. **Use** the template: `docs/templates/research.md`
2. **Identify** research questions:
   - What technologies are needed?
   - What approaches exist for this problem?
   - What are the trade-offs?
3. **Research** alternatives (minimum 3 options):
   - For each alternative, document:
     - Official documentation link
     - Pros and cons
     - How it satisfies requirements
     - Known issues and limitations
     - Community maturity
4. **Cite** ONLY official sources:
   - Official documentation
   - RFCs and standards (IETF, W3C)
   - Academic papers (peer-reviewed)
   - Official GitHub repos (for open-source)
   - **NO blog posts, Medium articles, or tutorials**
5. **Compare** alternatives:
   - Create comparison matrix
   - Evaluate against requirements
   - Consider trade-offs
6. **Recommend** preferred approach:
   - Clear justification
   - Maps to specific requirements
   - Acknowledges trade-offs accepted
7. **Assess** risks and mitigations

### Outputs
- **Deliverable:** Research report
- **Location:** `docs/research/YYYYMMDD-[topic].md`
- **Contents:**
  - Research objective
  - Alternatives (3+) with pros/cons
  - Comparison matrix
  - Recommendation with justification
  - Risk assessment
  - Bibliography (official sources only)

### Research Standards
✅ **Acceptable Sources:**
- Official documentation (e.g., FastAPI docs)
- RFCs (e.g., RFC 7519 for JWT)
- W3C standards
- Peer-reviewed academic papers
- Official GitHub repos
- Stack Overflow (ONLY for known bugs/issues, with verification)

❌ **NOT Acceptable Sources:**
- Random blog posts
- Medium articles
- Unofficial tutorials
- Reddit posts
- YouTube videos (unless official)

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Fewer than 2 alternatives researched
- No official documentation cited
- Recommendation lacks justification
- Risks not identified

✅ **MAY PROCEED if:**
- At least 3 alternatives researched
- All sources are official/authoritative
- Clear recommendation with justification
- Risks identified with mitigations
- **AND human explicitly approves research findings**

### Gate 3: Human Approval
**Human reviews:**
- Are alternatives adequate?
- Is recommendation justified?
- Are sources credible?
- Are risks acceptable?

**Human must explicitly approve or request additional research.**

---

## Phase 3: Planning

### Purpose
Design the detailed implementation plan including architecture, file structure, data models, and testing strategy. **CRITICALLY: Analyze existing codebase FIRST.**

### Agent Role
**Architect Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 2 complete with human approval
- Requirements document exists
- Research findings approved

### Process

#### 🔴 STEP 0: CODEBASE ANALYSIS (MANDATORY - DO THIS FIRST)
Before ANY design work, you MUST:
1. **Review existing codebase** structure and patterns
2. **Identify reusable components** that can be leveraged
3. **Document existing patterns** the new code must follow
4. **List ALL existing files** that will need modification
5. **Note potential conflicts** with existing implementations
6. **Flag optimization opportunities** in related existing code

**Deliverable:** Codebase Analysis section in plan document

---

1. **Use** the template: `docs/templates/plan.md`
2. **Design** architecture:
   - High-level component diagram
   - Data flow
   - Component responsibilities
   - **Integration points with existing code**
3. **Define** file structure:
   - Exact file paths
   - Purpose of each file
   - **NEW files to create**
   - **EXISTING files to modify** (with specific changes)
4. **Identify reusable code:**
   - Existing utilities to reuse
   - Existing patterns to follow
   - Existing abstractions to extend
   - **DO NOT duplicate existing functionality**
5. **Design** data models:
   - Database schemas (tables, fields, types)
   - Validation schemas (Pydantic, JSON Schema)
   - Relationships and constraints
6. **Define** API contracts:
   - Endpoint paths and methods
   - Request/response schemas
   - Error responses
   - Status codes
7. **Plan** testing strategy:
   - Unit tests (what to test)
   - Integration tests (end-to-end flows)
   - Edge cases and error scenarios
   - **Regression tests for affected areas**
8. **Consider** scalability and performance:
   - Database indexes
   - Caching strategies
   - Optimization opportunities
9. **Document optimization opportunities:**
   - Existing code that could be improved
   - Technical debt to address
   - Performance improvements possible
10. **Document** design decisions:
   - Record in `docs/decisions/` using template
   - Explain "why" not just "what"
11. **Define** implementation sequence:
   - Step-by-step order
   - Dependencies between steps
   - Testing checkpoints
    - **Which existing files to modify at each step**

### Outputs
- **Deliverable:** Implementation plan
- **Location:** `docs/plans/YYYYMMDD-[feature-name].md`
- **Contents:**
  - **Codebase analysis** (existing patterns, reusable components)
  - **Affected files list** (existing files to modify)
  - Architecture overview
  - File structure (exact paths - NEW and MODIFIED)
  - Data models with schemas
  - API contracts (OpenAPI-style)
  - Testing strategy (including regression tests)
  - Implementation sequence
  - Edge cases and error handling
  - Design decisions
  - **Optimization opportunities** (if any found)

### Planning Standards
- **Codebase analysis** must be completed FIRST
- **Every NEW file** has documented purpose
- **Every EXISTING file to modify** has documented changes
- **Every API endpoint** has complete contract
- **Every data model** has validation rules
- **Every edge case** has handling strategy
- **Every design decision** is justified
- **Reusable components** must be identified (no duplication)
- **Affected files list** must be complete and accurate

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Codebase analysis not completed
- Affected files list missing or incomplete
- File structure incomplete
- Reusable components not identified
- Data models lack validation
- API contracts incomplete
- Testing strategy missing
- Edge cases not addressed
- Implementation sequence unclear
- No consideration of existing code patterns

✅ **MAY PROCEED if:**
- Complete, detailed plan exists
- All edge cases addressed
- Testing strategy comprehensive
- Implementation sequence clear
- **AND human explicitly approves plan**

### Gate 4: Human Approval
**Human reviews:**
- Is architecture sound?
- Are data models appropriate?
- Are API contracts complete?
- Is testing strategy adequate?
- Can engineer follow this plan?

**Human must explicitly approve or request plan revisions.**

---

## Phase 4: Implementation

### Purpose
Write production-grade code following the approved plan exactly. **Reuse existing code, update all affected files, and suggest optimizations.**

### Agent Role
**Engineer Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 3 complete with human approval
- Detailed implementation plan exists
- All design decisions documented
- **Codebase analysis completed** (from Phase 3)
- **Affected files list available** (from Phase 3)

### Process

#### 🔴 STEP 0: CODEBASE REVIEW (MANDATORY - DO THIS FIRST)
Before writing ANY code, you MUST:
1. **Review affected files list** from Phase 3 plan
2. **Examine existing utilities** that can be reused
3. **Understand existing patterns** to maintain consistency
4. **Identify integration points** with existing code
5. **Prepare for modifications** to existing files

---

1. **Follow the plan** from Phase 3 exactly
2. **Create file structure** as specified
3. **REUSE existing code:**
   - Use existing utilities instead of creating new ones
   - Extend existing abstractions where applicable
   - Follow existing naming conventions and patterns
   - **NEVER duplicate functionality that already exists**
4. **Implement features** in sequence using the **Write → Test → Fix** cycle:
   - For each step in implementation sequence:
     ```
     ┌─────────────────────────────────────┐
     │  IMPLEMENTATION ITERATION CYCLE    │
     │                                     │
     │  Write Code → Run Tests → Pass? ───┤
     │       ▲              │              │
     │       │              ▼              │
     │       └──── Fix ◄── Fail           │
     │                                     │
     │  Repeat until: All tests pass      │
     └─────────────────────────────────────┘
     ```
     - Write production code (no placeholders, no TODOs)
     - **Update existing files** as specified in plan
     - Write tests alongside code
     - Run tests → if fail → fix immediately → retest
     - Don't proceed to next step until current step passes
5. **Code quality standards:**
   - Type hints (Python) / TypeScript (JS)
   - Error handling for all edge cases
   - Input validation at boundaries
   - No hardcoded secrets
   - No SQL injection vulnerabilities
   - Clear, descriptive variable names
   - DRY principle (Don't Repeat Yourself)
   - **Follow existing code patterns and conventions**
   - **Reuse existing utilities and abstractions**
6. **Suggest optimizations:**
   - When touching existing code, note optimization opportunities
   - Document suggestions with impact assessment
   - Request approval before implementing non-essential optimizations
   - Small quality improvements can be made inline (document them)
7. **Testing requirements:**
   - Unit tests for business logic (80%+ coverage)
   - Integration tests for APIs
   - All edge cases from plan tested
   - All error paths tested
   - **Regression tests for existing functionality**
8. **Document code:**
   - Docstrings for public functions
   - Type annotations
   - Complex logic explained with comments
   - Update `docs/code_documentation/`
9. **Request approval** for any deviations from plan:
   - If plan needs adjustment, document why
   - Create decision record
   - Get human approval before deviating

### Outputs
- **Deliverable:** Production code + tests
- **Location:** As specified in plan (e.g., `/auth/`, `/api/`)
- **Contents:**
  - All NEW files from plan
  - **All MODIFIED existing files** from plan
  - Test files with comprehensive coverage
  - Updated code documentation
  - Migration scripts (if database changes)
  - **Optimization suggestions report** (if opportunities found)

### Codebase Integration Checklist
- [ ] Reviewed existing codebase before writing new code
- [ ] Identified reusable utilities and used them
- [ ] Followed existing code patterns and conventions
- [ ] No duplicated code (DRY principle enforced)
- [ ] All affected files from plan were modified
- [ ] Integration points properly connected
- [ ] Existing abstractions extended (not duplicated)

### Code Quality Checklist
- [ ] All NEW files from plan created
- [ ] All EXISTING files from plan modified
- [ ] All functions have type hints/annotations
- [ ] All edge cases handled
- [ ] All inputs validated
- [ ] All errors handled gracefully
- [ ] No hardcoded secrets/credentials
- [ ] No SQL injection vulnerabilities
- [ ] No security vulnerabilities
- [ ] All functions documented (docstrings)
- [ ] Complex logic has comments
- [ ] Code follows DRY principle
- [ ] Code follows existing codebase patterns
- [ ] Naming is clear and consistent with codebase
- [ ] Optimization opportunities documented

### Testing Checklist
- [ ] Unit tests written for all business logic
- [ ] Integration tests written for all APIs
- [ ] All edge cases from plan tested
- [ ] All error scenarios tested
- [ ] **Regression tests pass** (existing functionality not broken)
- [ ] Tests run and pass (100%)
- [ ] Test coverage ≥80% for business logic
- [ ] No flaky tests (all deterministic)

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Any tests failing (including regression tests)
- Codebase integration checklist incomplete
- Code quality checklist incomplete
- Testing checklist incomplete
- Affected files not all updated
- Deviations from plan without approval
- Security vulnerabilities detected
- Linter errors present
- Code duplicates existing functionality

✅ **MAY PROCEED if:**
- All planned features implemented
- All tests passing (100%)
- Code quality checklist 100% complete
- Testing checklist 100% complete
- Code documentation updated
- **AND human explicitly approves implementation**

### Gate 5: Human Approval
**Human reviews:**
- Does code match plan?
- Are tests comprehensive?
- Is code quality acceptable?
- Are there security concerns?

**Human may:**
- Approve → Proceed to Phase 5
- Request changes → Stay in Phase 4
- Reject → Go back to Phase 3 (re-plan)

---

## Phase 5: Testing & Validation

### Purpose
Validate implementation against requirements and ensure production readiness.

### Agent Role
**QA Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 4 complete with human approval
- All implementation tests passing
- Code reviewed and approved

### Process
1. **Run all tests:**
   - Unit tests
   - Integration tests
   - E2E tests (if applicable)
   - Document results
2. **Validate against requirements:**
   - For each FR: Verify it works as specified
   - For each NFR: Verify it meets targets
   - For each success criterion: Check completion
   - Document pass/fail for each
3. **Test edge cases explicitly:**
   - Go through edge cases from plan
   - Test error handling
   - Test boundary conditions
4. **Perform security checks:**
   - No exposed secrets in code
   - Authentication properly enforced
   - Input validation working
   - SQL injection protected
   - XSS protected (if frontend)
5. **Test performance** (if NFRs specify):
   - Response time
   - Throughput
   - Resource usage
6. **Regression testing** (if modifying existing features):
   - Verify existing features still work
   - No unexpected side effects
7. **Document deviations:**
   - If any requirement not met, document why
   - Propose fix or adjustment
8. **Debug and fix** using the **Test → Fix → Retest** cycle:
   ```
   ┌─────────────────────────────────────┐
   │  VALIDATION ITERATION CYCLE        │
   │                                     │
   │  Test → Issue Found? ──► No ──► ✅ │
   │              │                      │
   │              ▼ Yes                  │
   │         Minor Issue? ──► Yes ──► Fix directly → Retest
   │              │                      │
   │              ▼ No (Major)           │
   │         Report → Return to Phase 4 │
   └─────────────────────────────────────┘
   ```
   - Minor issues: Fix directly → Retest → Verify fixed
   - Major issues: Document → Report → Request transition back to Engineer Agent

### Outputs
- **Deliverable:** Validation report
- **Location:** `docs/validation/YYYYMMDD-[feature-name]-validation.md`
- **Contents:**
  - Test results (unit, integration, E2E)
  - Requirements validation (FR/NFR pass/fail)
  - Success criteria validation (checklist)
  - Security checklist
  - Performance results (if applicable)
  - List of deviations (if any)
  - Bug reports (if critical issues)

### Validation Checklist Template
```markdown
## Functional Requirements Validation
- [ ] FR-1: [requirement] → ✅ Pass / ❌ Fail
- [ ] FR-2: [requirement] → ✅ Pass / ❌ Fail

## Non-Functional Requirements Validation
- [ ] NFR-1: [requirement] → ✅ Pass / ❌ Fail
- [ ] NFR-2: [requirement] → ✅ Pass / ❌ Fail

## Success Criteria
- [ ] Criterion 1 → ✅ Pass / ❌ Fail
- [ ] Criterion 2 → ✅ Pass / ❌ Fail

## Security Checks
- [ ] No exposed secrets
- [ ] Authentication enforced
- [ ] Input validation working
- [ ] SQL injection protected

## Test Results
- Unit Tests: X/Y passed
- Integration Tests: X/Y passed
- E2E Tests: X/Y passed (if applicable)
```

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- Any tests failing
- Any FR not satisfied
- Any critical NFR not met
- Security issues detected
- Major bugs found

✅ **MAY PROCEED if:**
- All tests passing
- All requirements validated
- Security checks pass
- Performance meets targets (if specified)
- No critical bugs
- **AND human explicitly approves validation**

### Gate 6: Human Approval
**Human reviews:**
- Are all requirements met?
- Are tests adequate?
- Are there any concerns?

**Human may:**
- Approve → Proceed to Phase 6
- Request fixes → Stay in Phase 5
- Reject → Go back to Phase 4 (re-implement)

---

## Phase 6: Documentation & Release

### Purpose
Prepare release documentation and finalize for deployment.

### Agent Role
**Release Agent** (see `AGENTS.md`)

### Entry Criteria
- Phase 5 complete with human approval
- All validations passing
- Implementation approved

### Process
1. **Update CHANGELOG.md:**
   - Use template: `docs/templates/changelog.md`
   - Follow Keep-a-Changelog format
   - Document all changes (Added, Changed, Fixed, Security, etc.)
   - Determine version number (semantic versioning)
2. **Generate release notes:**
   - Use template: `docs/templates/release_notes.md`
   - Highlight key features
   - Document breaking changes
   - Provide upgrade instructions
   - Include migration guide (if breaking changes)
3. **Update frontend documentation** (if applicable):
   - Use template: `docs/templates/frontend_documentation.md`
   - Document API integration
   - Provide usage examples
   - Document UI components
4. **Update API documentation:**
   - Ensure Swagger/OpenAPI is up to date
   - Add examples for new endpoints
   - Document error responses
5. **Update README** (if needed):
   - New setup steps
   - New features mentioned
   - Updated screenshots (if UI changes)
6. **Document deployment notes:**
   - Environment variables needed
   - Migration steps
   - Rollback procedure
7. **Prepare version tag:**
   - Suggest version number (human decides)
   - Follow semantic versioning:
     - MAJOR: Breaking changes
     - MINOR: New features (backwards compatible)
     - PATCH: Bug fixes

### Outputs
- **Deliverables:**
  - `CHANGELOG.md` updated
  - `docs/release_notes/vX.Y.Z.md` created
  - `docs/frontend/[feature].md` updated (if applicable)
  - `README.md` updated (if needed)
  - Deployment notes document
- **Version Tag:** Suggested (e.g., v1.2.0)

### Changelog Standards (Keep-a-Changelog)
- **Added:** New features
- **Changed:** Changes to existing functionality
- **Deprecated:** Features to be removed
- **Removed:** Removed features
- **Fixed:** Bug fixes
- **Security:** Security fixes

### Semantic Versioning
- **MAJOR (X.0.0):** Breaking changes (incompatible API)
- **MINOR (X.Y.0):** New features (backwards compatible)
- **PATCH (X.Y.Z):** Bug fixes (backwards compatible)

### Exit Criteria (STOP Conditions)
❌ **MUST STOP if:**
- CHANGELOG not updated
- Release notes incomplete
- Breaking changes not documented
- Migration guide missing (if breaking changes)
- Documentation outdated

✅ **MAY PROCEED if:**
- All documentation updated
- CHANGELOG complete
- Release notes comprehensive
- Breaking changes clearly documented
- Migration guide provided (if needed)
- **AND human explicitly approves for release**

### Gate 7: Human Approval (FINAL)
**Human reviews:**
- Is CHANGELOG accurate?
- Are release notes comprehensive?
- Is documentation up to date?
- Is version number appropriate?
- Ready to deploy?

**Human may:**
- Approve → RELEASE (human deploys)
- Request changes → Stay in Phase 6
- Hold → Wait for better timing

---

## Special Scenarios

### Scenario 1: Bug Fix (Not New Feature)

**Simplified Path:**

```
Bug Report → Phase 4 (Implementation) → Phase 5 (Validation) → Phase 6 (Release)
```

**Rules:**
- **Skip** Phases 0-3 if:
  - Bug is well-defined and reproducible
  - Fix is obvious and low-risk
  - No design changes needed
- **Still require** human approval gates
- **Must** validate bug is fixed
- **Must** update changelog

### Scenario 2: Documentation Update

**Simplified Path:**

```
Documentation Request → Phase 6 (Documentation) → Human Approval → Done
```

**Rules:**
- Skip Phases 0-5 if ONLY documentation changing
- No code changes allowed
- Must update changelog (type: "Changed" or "Fixed")

### Scenario 3: Scope Creep Detected

**Action:**

```
STOP → Document scope creep → Request human decision:
  - Expand scope: Go back to Phase 1 (update requirements)
  - Reject scope creep: Continue with original scope
  - Split into separate feature: Document as future work
```

**Detection:**
- Implementation requires features not in requirements
- User requests additional features during implementation
- Engineer identifies missing functionality

### Scenario 4: Plan Requires Adjustment

**Action:**

```
STOP in Phase 4 → Document reason → Create decision record → Request human approval:
  - Approved: Update plan, continue
  - Rejected: Follow original plan
  - Major change: Go back to Phase 3
```

**When:**
- Technical constraint discovered during implementation
- Better approach identified
- Original plan has flaw

---

## Session Startup Protocol

**At the start of EVERY Cursor session:**

### Step 1: Sync Review (Check for Repository Changes)

**Before doing anything else, check if the repository has changed:**

```bash
# Commands to run (or check mentally):
git fetch origin
git log HEAD..origin/main --oneline  # Check for incoming changes
git log --oneline -10                  # Recent commits
```

**If changes detected, summarize:**
```
📥 REPOSITORY SYNC REVIEW

Recent changes detected:
- [Commit hash] [Author]: [Message]
- [Commit hash] [Author]: [Message]

Files modified:
- path/to/file1.py (by @developer1)
- path/to/file2.py (by @developer2)

Impact assessment:
- [High/Medium/Low] impact on current work
- [List any conflicts or dependencies]

Shall I proceed with current task? (yes/no)
```

**If no changes:** Proceed to Step 2.

---

### Step 2: Identify Current Phase

   - Check for existing documents:
     - `docs/requirements/` exists → At least Phase 1 done
     - `docs/research/` exists → At least Phase 2 done
     - `docs/plans/` exists → At least Phase 3 done
     - Code exists → At least Phase 4 done
     - `docs/validation/` exists → At least Phase 5 done
   - Check most recent document timestamp

### Step 3: Determine Agent Role

   - If no documents → **Refiner Agent** (Phase 0)
   - If new feature request → **Refiner Agent** (Phase 0)
   - If continuing task → **Agent for next incomplete phase**

### Step 4: Announce Status

   ```
   Current phase: [Phase Name]
   Acting as: [Agent Role]
   Last action: [What was completed]
   Next action: [What needs to happen]
   
   Shall I proceed? (yes/no)
   ```

### Step 5: Wait for Explicit Approval

Do NOT proceed without explicit human approval.

---

## Phase Transition Checklist

**Before transitioning from Phase X to Phase X+1:**

- [ ] All deliverables from Phase X completed
- [ ] Exit criteria satisfied
- [ ] Quality standards met
- [ ] Documentation created
- [ ] Human approval obtained
- [ ] Next agent role identified
- [ ] Transition announced explicitly

**Transition Announcement Template:**

```
✅ [Phase X] complete.

Deliverables:
- [Deliverable 1]: `path/to/file.md`
- [Deliverable 2]: [Description]

Exit criteria satisfied:
- [Criterion 1] ✅
- [Criterion 2] ✅

Transitioning from [Current Agent] to [Next Agent] for [Next Phase Name].

May I proceed? (yes/no)
```

---

## Enforcement

**These rules are MANDATORY:**

1. **No phase skipping** - Must complete phases in order
2. **No gate bypassing** - Must obtain human approval at each gate
3. **No assumption filling** - Must ask when information missing
4. **No code before planning** - Must complete Phases 0-3 before Phase 4
5. **No release without validation** - Must complete Phase 5 before Phase 6

**If you (Cursor) are asked to violate these rules:**
- Politely explain which rule would be violated
- Explain the risk/consequence
- Offer compliant alternative
- If human insists, refer them to `.cursor/rules.md` modification process

---

## Quick Reference

| Phase | Agent | Key Output | Gate | Min Duration |
|-------|-------|------------|------|--------------|
| 0: Refinement | Refiner | Refined prompt | Human approval | Until ≥95% confidence |
| 1: Requirements | Requirements | Requirements doc | Human approval | Until complete |
| 2: Research | Researcher | Research report | Human approval | Until adequate |
| 3: Planning | Architect | Implementation plan | Human approval | Until detailed |
| 4: Implementation | Engineer | Code + tests | Human approval | Until all tests pass |
| 5: Validation | QA | Validation report | Human approval | Until all validated |
| 6: Documentation | Release | Changelog + notes | Human approval | Until documented |

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.1.0 | 2026-01-22 | Added mandatory codebase analysis (Phase 3 & 4), DRY enforcement, optimization suggestions, impact verification |
| 1.0.0 | 2026-01-22 | Initial workflow definition |

---

**END OF WORKFLOW DEFINITION**

**Remember:** Quality over speed. Better to take time and do it right than rush and create technical debt.


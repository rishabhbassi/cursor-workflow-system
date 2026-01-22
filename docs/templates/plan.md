# Implementation Plan: [Feature Name]

**Version:** 1.1.0  
**Date:** YYYY-MM-DD  
**Phase:** Phase 3 - Planning  
**Agent:** Architect Agent  
**Status:** 🔄 Draft / ✅ Approved / ❌ Rejected

---

## 1. Plan Overview

**Feature:** [Feature name]

**Related Documents:**
- Requirements: `docs/requirements/YYYYMMDD-[feature].md`
- Research: `docs/research/YYYYMMDD-[topic].md`

**Objective:** [One-sentence summary of what we're building]

**Estimated Complexity:** 🔴 High / 🟡 Medium / 🟢 Low

**Estimated Duration:** [X days/weeks]

---

## 2. Codebase Analysis (MANDATORY - COMPLETE FIRST)

> ⚠️ **This section MUST be completed before any design work begins.**

### 2.1 Existing Codebase Review

**Files Reviewed:**
```
[List all files examined during codebase analysis]

Example:
/main.py                    # Main application entry point
/db/postgresql.py           # Database connection utilities
/auth/__init__.py           # Existing auth module (if any)
/agents/product_agent/      # Existing agent patterns
```

### 2.2 Reusable Components Identified

**Utilities to Reuse:**
| Component | Location | How It Will Be Used |
|-----------|----------|---------------------|
| [Database connection] | `/db/postgresql.py` | [Reuse for user queries] |
| [Model patterns] | `/agents/product_agent/models.py` | [Follow same pattern for User model] |
| [Error handling] | `/path/to/file.py` | [Reuse error response format] |

**Patterns to Follow:**
| Pattern | Location | Apply To |
|---------|----------|----------|
| [Pydantic model style] | `/agents/product_agent/models.py` | [New auth schemas] |
| [API route structure] | `/main.py` | [New auth routes] |
| [Naming conventions] | [Throughout codebase] | [All new files] |

**Abstractions to Extend:**
| Abstraction | Location | Extension Plan |
|-------------|----------|----------------|
| [Base model class] | `/path/to/file.py` | [Extend for User model] |

### 2.3 Affected Files (Existing Files to Modify)

> **CRITICAL:** All files listed here MUST be updated during implementation.

| File | Modification Required | Impact |
|------|----------------------|--------|
| `/main.py` | Add auth router | 🟢 Low - additive change |
| `/requirements.txt` | Add new dependencies | 🟢 Low - additive change |
| `/db/postgresql.py` | Add user table functions | 🟡 Medium - extends existing |
| [Add all affected files] | [Description] | [Low/Medium/High] |

### 2.4 Potential Conflicts

| Potential Conflict | Resolution |
|-------------------|------------|
| [Existing auth module?] | [Check if one exists first] |
| [Database table naming] | [Follow existing naming pattern] |
| [None identified] | [N/A] |

### 2.5 Optimization Opportunities

> Flag any optimization opportunities discovered during codebase review.

| File | Current Issue | Suggested Optimization | Priority |
|------|--------------|----------------------|----------|
| `/path/to/file.py` | [Issue description] | [Improvement suggestion] | 🟢 Low / 🟡 Medium / 🔴 High |
| [None identified] | [N/A] | [N/A] | [N/A] |

**Note:** Optimizations will be documented but require human approval before implementation.

---

## 3. Architecture Overview

### 3.1 Integration with Existing Code

**Existing Components to Integrate With:**
- [List existing components this feature will connect to]
- [Database: /db/postgresql.py]
- [Main app: /main.py]

**Integration Points:**
| New Component | Existing Component | Integration Method |
|---------------|-------------------|-------------------|
| [Auth routes] | [FastAPI app] | [Router include] |
| [User queries] | [PostgreSQL connection] | [Use existing pool] |

### 3.2 High-Level Architecture

```
[ASCII diagram or description of system architecture]

Example:
┌─────────────────┐
│   Frontend/UI   │
│   (Optional)    │
└────────┬────────┘
         │ HTTP/REST
         ▼
┌─────────────────┐      ┌──────────────┐
│   API Layer     │─────▶│  PostgreSQL  │
│  (FastAPI/etc)  │      │   Database   │
└────────┬────────┘      └──────────────┘
         │
         ▼
┌─────────────────┐
│  Business Logic │
│    (Services)   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│   External      │
│   Services      │
│  (Redis/etc)    │
└─────────────────┘
```

### 3.3 Component Responsibilities

| Component | Responsibility | Technology |
|-----------|----------------|------------|
| [Component 1] | [What it does] | [Tech/library] |
| [Component 2] | [What it does] | [Tech/library] |
| [Component 3] | [What it does] | [Tech/library] |

### 3.4 Data Flow

```
[Describe how data moves through the system]

Example:
1. Client sends login request → API endpoint
2. API validates request schema → Auth service
3. Auth service queries database → User record
4. Auth service verifies password → bcrypt
5. Auth service generates JWT → JWT library
6. API returns JWT → Client
7. Client stores JWT → Local storage
8. Client includes JWT in subsequent requests → Authorization header
```

---

## 4. File Structure

### 4.1 New Files to Create

```
[List exact file paths and their purposes]

Example:
/auth/
  __init__.py                # Package initialization
  /models/
    __init__.py              # Models package
    user.py                  # User database model
    token.py                 # Token utilities (generate, validate, refresh)
  /schemas/
    __init__.py              # Schemas package  
    auth_schemas.py          # Pydantic validation schemas
  /routes/
    __init__.py              # Routes package
    auth.py                  # Authentication endpoints (register, login, logout)
  /services/
    __init__.py              # Services package
    auth_service.py          # Business logic for authentication
    password_service.py      # Password hashing/verification utilities
  /middleware/
    __init__.py              # Middleware package
    jwt_middleware.py        # JWT validation middleware for protected routes
  /tests/
    __init__.py              # Tests package
    test_auth_routes.py      # API endpoint tests
    test_auth_service.py     # Service layer tests
    test_password_service.py # Password utility tests
    test_jwt_middleware.py   # Middleware tests
    conftest.py              # Pytest fixtures
```

### 4.2 Files to Modify (SYNC WITH SECTION 2.3)

```
[List existing files that need updates]

Example:
/main.py                     # Add auth router to app
/requirements.txt            # Add PyJWT, bcrypt, python-jose
/db/postgresql.py            # Add user table if not exists
/.env.example                # Add JWT secret key variables
```

### 4.3 Configuration Files

```
[New or modified config files]

Example:
/.env                        # Add JWT_SECRET_KEY, JWT_ALGORITHM, JWT_EXPIRY_HOURS
/config.py                   # Add auth configuration class
```

---

## 5. Data Models

### 5.1 Database Models

#### Model: User

```python
class User:
    """
    User account model for authentication
    
    Table: users
    """
    id: UUID                 # Primary key, auto-generated
    email: str               # Unique, indexed, not null
    password_hash: str       # bcrypt hash, not null
    is_active: bool          # Default: True
    is_verified: bool        # Email verification status, default: False
    created_at: datetime     # Timestamp, auto-set
    updated_at: datetime     # Timestamp, auto-update
    last_login_at: datetime  # Nullable, updated on login

# Indexes:
# - UNIQUE idx_users_email ON users(email)
# - INDEX idx_users_active ON users(is_active)

# Constraints:
# - email must be valid email format (checked at app level)
# - password_hash must be bcrypt format
```

#### Model: RefreshToken (Optional, if implementing refresh tokens)

```python
class RefreshToken:
    """
    Refresh token for JWT authentication
    
    Table: refresh_tokens
    """
    id: UUID                 # Primary key
    user_id: UUID            # Foreign key to users.id
    token_hash: str          # SHA-256 hash of refresh token
    expires_at: datetime     # Expiration timestamp
    created_at: datetime     # Creation timestamp
    is_revoked: bool         # Revocation status, default: False

# Indexes:
# - INDEX idx_refresh_tokens_user ON refresh_tokens(user_id)
# - INDEX idx_refresh_tokens_hash ON refresh_tokens(token_hash)
# - INDEX idx_refresh_tokens_expiry ON refresh_tokens(expires_at)

# Constraints:
# - Foreign key: user_id references users(id) ON DELETE CASCADE
```

### 5.2 Validation Schemas (Pydantic)

#### Schema: RegisterRequest

```python
class RegisterRequest(BaseModel):
    """
    Request schema for user registration
    """
    email: EmailStr          # Pydantic email validation
    password: str            # Min 8, max 72 chars
    
    @validator('password')
    def validate_password(cls, v):
        # Must contain: 1 uppercase, 1 lowercase, 1 digit
        # No spaces allowed
        if len(v) < 8:
            raise ValueError('Password must be at least 8 characters')
        if len(v) > 72:  # bcrypt limit
            raise ValueError('Password must be at most 72 characters')
        # Add more complexity rules as needed
        return v
```

#### Schema: LoginRequest

```python
class LoginRequest(BaseModel):
    """
    Request schema for login
    """
    email: EmailStr
    password: str
```

#### Schema: AuthResponse

```python
class AuthResponse(BaseModel):
    """
    Response schema for successful authentication
    """
    access_token: str        # JWT token
    token_type: str          # Always "bearer"
    expires_in: int          # Seconds until expiration
    refresh_token: str       # Optional, if implementing refresh
```

#### Schema: UserResponse

```python
class UserResponse(BaseModel):
    """
    Public user information (never return password_hash!)
    """
    id: UUID
    email: str
    is_active: bool
    created_at: datetime
    
    class Config:
        from_attributes = True  # Pydantic v2
```

---

## 6. API Contracts

### 6.1 Endpoints

#### POST /auth/register

**Description:** Register a new user account

**Request:**
```http
POST /auth/register
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

**Response (201 Created):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "user@example.com",
  "is_active": true,
  "created_at": "2026-01-22T10:00:00Z"
}
```

**Errors:**
- `400 Bad Request` - Validation error (weak password, invalid email)
- `409 Conflict` - Email already registered
- `500 Internal Server Error` - Server error

---

#### POST /auth/login

**Description:** Authenticate user and receive JWT token

**Request:**
```http
POST /auth/login
Content-Type: application/json

{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

**Response (200 OK):**
```json
{
  "access_token": "eyJhbGciOiJSUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer",
  "expires_in": 86400
}
```

**Errors:**
- `401 Unauthorized` - Invalid credentials
- `400 Bad Request` - Validation error
- `429 Too Many Requests` - Rate limit exceeded
- `500 Internal Server Error` - Server error

---

#### POST /auth/logout (Optional, if using token blacklist)

**Description:** Logout user and blacklist token

**Request:**
```http
POST /auth/logout
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "message": "Successfully logged out"
}
```

**Errors:**
- `401 Unauthorized` - Invalid/expired token
- `500 Internal Server Error` - Server error

---

#### GET /auth/me (Protected endpoint example)

**Description:** Get current user information

**Request:**
```http
GET /auth/me
Authorization: Bearer <token>
```

**Response (200 OK):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "user@example.com",
  "is_active": true,
  "created_at": "2026-01-22T10:00:00Z"
}
```

**Errors:**
- `401 Unauthorized` - Invalid/expired/missing token
- `500 Internal Server Error` - Server error

---

## 7. Business Logic

### 7.1 Service Layer Functions

#### AuthService.register_user()

```python
async def register_user(email: str, password: str) -> User:
    """
    Register a new user
    
    Steps:
    1. Check if email already exists (raise 409 if yes)
    2. Hash password using bcrypt (cost factor 12)
    3. Create user record in database
    4. Return user object (without password_hash)
    
    Raises:
        EmailAlreadyExistsError: If email is already registered
        DatabaseError: If database operation fails
    """
```

#### AuthService.authenticate_user()

```python
async def authenticate_user(email: str, password: str) -> User:
    """
    Authenticate user credentials
    
    Steps:
    1. Query user by email
    2. If not found, raise 401 (don't reveal if email exists)
    3. Verify password using bcrypt
    4. If invalid, raise 401
    5. Update last_login_at timestamp
    6. Return user object
    
    Raises:
        InvalidCredentialsError: If email doesn't exist or password wrong
        DatabaseError: If database operation fails
    """
```

#### AuthService.generate_tokens()

```python
def generate_tokens(user: User) -> dict:
    """
    Generate JWT access token (and refresh token if applicable)
    
    Steps:
    1. Create JWT payload (claims: user_id, email, exp, iat)
    2. Sign JWT using RS256 algorithm with private key
    3. Optionally create refresh token
    4. Return tokens dict
    
    Returns:
        {
            "access_token": "...",
            "token_type": "bearer",
            "expires_in": 86400
        }
    """
```

#### AuthService.validate_token()

```python
def validate_token(token: str) -> dict:
    """
    Validate and decode JWT token
    
    Steps:
    1. Verify token signature using public key
    2. Check expiration
    3. Check if token is blacklisted (if using blacklist)
    4. Return decoded payload
    
    Raises:
        InvalidTokenError: If signature invalid
        ExpiredTokenError: If token expired
        RevokedTokenError: If token blacklisted
    """
```

### 7.2 Password Service Functions

#### PasswordService.hash_password()

```python
def hash_password(password: str) -> str:
    """
    Hash password using bcrypt
    
    Args:
        password: Plain text password (max 72 chars)
        
    Returns:
        bcrypt hash string
        
    Configuration:
        - Algorithm: bcrypt
        - Cost factor: 12
    """
```

#### PasswordService.verify_password()

```python
def verify_password(plain_password: str, password_hash: str) -> bool:
    """
    Verify password against hash
    
    Args:
        plain_password: Password to verify
        password_hash: bcrypt hash from database
        
    Returns:
        True if password matches, False otherwise
    """
```

---

## 8. Security Considerations

### 8.1 Authentication Security
- ✅ Passwords hashed with bcrypt (cost factor 12)
- ✅ JWT signed with RS256 (asymmetric encryption)
- ✅ Tokens expire after 24 hours
- ✅ Generic error messages (don't reveal if email exists)
- ✅ Rate limiting on login endpoint (max 5 attempts per minute per IP)
- ✅ HTTPS required in production (enforced at deployment)

### 8.2 Data Security
- ✅ Never return password_hash in API responses
- ✅ Never log passwords (even in errors)
- ✅ Environment variables for secrets (JWT keys)
- ✅ Database connection over SSL
- ✅ Input validation for all fields

### 8.3 Token Security
- ✅ Short-lived access tokens (24h)
- ✅ Secure token storage (HttpOnly cookies for web, secure storage for mobile)
- ✅ Token blacklist for logout (optional, using Redis)
- ✅ No sensitive data in JWT claims (only user_id, email)

---

## 9. Testing Strategy

### 9.1 Unit Tests

**Coverage Target:** 80%+ for business logic

**Test Files:**
- `test_password_service.py` - Password hashing/verification
- `test_auth_service.py` - Business logic functions
- `test_jwt_middleware.py` - JWT validation logic

**Test Cases:**
```python
# test_password_service.py
def test_hash_password_returns_different_hash_each_time()
def test_verify_password_returns_true_for_correct_password()
def test_verify_password_returns_false_for_incorrect_password()
def test_hash_password_rejects_password_over_72_chars()

# test_auth_service.py
def test_register_user_creates_user_successfully()
def test_register_user_raises_error_for_duplicate_email()
def test_authenticate_user_returns_user_for_valid_credentials()
def test_authenticate_user_raises_error_for_invalid_credentials()
def test_generate_tokens_returns_valid_jwt()
def test_validate_token_decodes_valid_token()
def test_validate_token_raises_error_for_expired_token()
```

### 9.2 Integration Tests

**Test Files:**
- `test_auth_routes.py` - API endpoints end-to-end

**Test Cases:**
```python
# test_auth_routes.py
def test_register_endpoint_creates_user_and_returns_201()
def test_register_endpoint_returns_409_for_duplicate_email()
def test_register_endpoint_returns_400_for_invalid_email()
def test_register_endpoint_returns_400_for_weak_password()
def test_login_endpoint_returns_token_for_valid_credentials()
def test_login_endpoint_returns_401_for_invalid_credentials()
def test_login_endpoint_returns_429_after_rate_limit_exceeded()
def test_protected_endpoint_returns_200_with_valid_token()
def test_protected_endpoint_returns_401_with_invalid_token()
def test_protected_endpoint_returns_401_with_expired_token()
def test_logout_endpoint_blacklists_token_successfully()
```

### 9.3 Edge Cases & Error Scenarios

| Scenario | Expected Behavior | Test Function |
|----------|-------------------|---------------|
| Empty email | 400 Bad Request | `test_register_rejects_empty_email` |
| Empty password | 400 Bad Request | `test_register_rejects_empty_password` |
| Password <8 chars | 400 Bad Request | `test_register_rejects_short_password` |
| Password >72 chars | 400 Bad Request | `test_register_rejects_long_password` |
| Invalid email format | 400 Bad Request | `test_register_rejects_invalid_email` |
| Database connection fails | 500 Server Error | `test_register_handles_db_error` |
| JWT signing key missing | 500 Server Error | `test_token_generation_handles_missing_key` |
| Malformed token | 401 Unauthorized | `test_validate_token_rejects_malformed_token` |
| Expired token | 401 Unauthorized | `test_validate_token_rejects_expired_token` |
| Blacklisted token | 401 Unauthorized | `test_validate_token_rejects_blacklisted_token` |

### 9.4 Regression Tests (MANDATORY)

> Tests to ensure existing functionality is not broken.

**Existing Tests to Run:**
```
[List existing test files/suites that must pass after changes]
/tests/test_existing_feature.py
/tests/test_database.py
```

**Regression Test Cases:**
| Feature Area | Test | Why Affected |
|--------------|------|--------------|
| [Database connection] | [test_db_connection] | [Changes to db module] |
| [Existing API] | [test_api_endpoints] | [Adding new routes to main.py] |

### 9.5 Performance Tests (if applicable)

- Login endpoint response time <500ms (95th percentile)
- Password hashing time <1s
- Token validation time <50ms

### 9.6 Test Fixtures (conftest.py)

```python
# Common fixtures for tests
@pytest.fixture
def test_user():
    """Create test user in database"""
    
@pytest.fixture
def valid_token():
    """Generate valid JWT for testing"""
    
@pytest.fixture
def expired_token():
    """Generate expired JWT for testing"""
    
@pytest.fixture
def test_client():
    """FastAPI test client"""
```

---

## 10. Implementation Sequence

> Order of implementation. Each step should be completed and tested before moving to next.

### Phase 1: Foundation
1. ✅ Create file structure (all directories and empty files)
2. ✅ Update requirements.txt with dependencies
3. ✅ Create database models (User, RefreshToken)
4. ✅ Create database migration script
5. ✅ Run migration, verify database schema

### Phase 2: Core Utilities
6. ✅ Implement PasswordService (hash + verify)
7. ✅ Write unit tests for PasswordService
8. ✅ Implement JWT utilities (generate + validate)
9. ✅ Write unit tests for JWT utilities

### Phase 3: Business Logic
10. ✅ Implement AuthService.register_user()
11. ✅ Write unit tests for register_user()
12. ✅ Implement AuthService.authenticate_user()
13. ✅ Write unit tests for authenticate_user()
14. ✅ Implement AuthService.generate_tokens()
15. ✅ Write unit tests for generate_tokens()

### Phase 4: API Layer
16. ✅ Create Pydantic schemas (validation)
17. ✅ Implement POST /auth/register endpoint
18. ✅ Write integration tests for /auth/register
19. ✅ Implement POST /auth/login endpoint
20. ✅ Write integration tests for /auth/login

### Phase 5: Middleware & Protection
21. ✅ Implement JWT middleware (jwt_required decorator)
22. ✅ Write tests for JWT middleware
23. ✅ Implement GET /auth/me endpoint (protected)
24. ✅ Write integration tests for protected endpoints

### Phase 6: Optional Features
25. ✅ Implement POST /auth/logout (token blacklist)
26. ✅ Implement rate limiting
27. ✅ Write tests for rate limiting

### Phase 7: Integration & Cleanup
28. ✅ Run all tests, verify 100% pass rate
29. ✅ Check code coverage (target: 80%+)
30. ✅ Update code documentation
31. ✅ Manual testing via Postman/curl
32. ✅ Fix any bugs found during manual testing
33. ✅ Final code review and cleanup

---

## 11. Dependencies & Prerequisites

### 11.1 External Libraries

**Add to requirements.txt:**
```
# Authentication
PyJWT==2.8.0              # JWT token generation/validation
python-jose[cryptography]==3.3.0  # Alternative: cryptography support
bcrypt==4.1.2             # Password hashing
passlib==1.7.4            # Password hashing utilities

# Validation
pydantic[email]==2.5.0    # Schema validation with email support
email-validator==2.1.0    # Email validation

# API (if not already present)
fastapi==0.109.0
uvicorn==0.27.0

# Database (if not already present)
sqlalchemy==2.0.25
psycopg2-binary==2.9.9    # PostgreSQL driver

# Rate limiting
slowapi==0.1.9            # Rate limiting for FastAPI

# Testing
pytest==7.4.4
pytest-asyncio==0.23.3
httpx==0.26.0             # For testing FastAPI
```

### 11.2 Environment Variables

**Add to .env.example:**
```bash
# JWT Configuration
JWT_SECRET_KEY=your-secret-key-here-change-in-production
JWT_ALGORITHM=RS256
JWT_ACCESS_TOKEN_EXPIRE_HOURS=24
JWT_REFRESH_TOKEN_EXPIRE_DAYS=30  # Optional

# Rate Limiting
RATE_LIMIT_LOGIN=5/minute
RATE_LIMIT_REGISTER=3/minute

# Database (if not already present)
DATABASE_URL=postgresql://user:password@localhost:5432/dbname

# Redis (optional, for token blacklist)
REDIS_URL=redis://localhost:6379/0
```

### 11.3 Infrastructure Prerequisites

- [ ] PostgreSQL database running (version 12+)
- [ ] Redis running (optional, for token blacklist)
- [ ] HTTPS configured (production only)
- [ ] Environment variables set

---

## 12. Edge Cases & Error Handling

### 12.1 Edge Cases Matrix

| Edge Case | Handler | Response | Test |
|-----------|---------|----------|------|
| Email already exists | AuthService.register_user | 409 Conflict | ✅ |
| Invalid email format | Pydantic validator | 400 Bad Request | ✅ |
| Password too short | Pydantic validator | 400 Bad Request | ✅ |
| Password too long (>72) | Pydantic validator | 400 Bad Request | ✅ |
| Missing Authorization header | JWT middleware | 401 Unauthorized | ✅ |
| Malformed token | JWT middleware | 401 Unauthorized | ✅ |
| Expired token | JWT middleware | 401 Unauthorized with error code | ✅ |
| Invalid credentials | AuthService.authenticate | 401 Unauthorized | ✅ |
| Rate limit exceeded | Rate limiter | 429 Too Many Requests | ✅ |
| Database connection fails | Exception handler | 500 Internal Server Error | ✅ |
| JWT key missing | App startup | Raise ConfigurationError, prevent startup | ✅ |

### 12.2 Error Response Format

**Standard Error Response:**
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {
      "field": "Specific validation error" 
    }
  }
}
```

**Error Codes:**
- `VALIDATION_ERROR` - Input validation failed
- `EMAIL_EXISTS` - Email already registered
- `INVALID_CREDENTIALS` - Login failed
- `TOKEN_INVALID` - Token malformed or invalid signature
- `TOKEN_EXPIRED` - Token has expired
- `TOKEN_REVOKED` - Token has been blacklisted
- `RATE_LIMIT_EXCEEDED` - Too many requests
- `SERVER_ERROR` - Internal server error

---

## 13. Scalability Considerations

### 13.1 Performance Optimization
- Use connection pooling for database (already in SQLAlchemy)
- Cache JWT public keys (if using RS256)
- Use Redis for token blacklist (faster than database)
- Index database columns (email, user_id, token_hash)

### 13.2 Horizontal Scaling
- Stateless authentication (JWT allows multiple servers)
- Shared Redis instance for token blacklist
- Load balancer can distribute requests across instances

### 13.3 Database Optimization
- Add indexes as noted in data models
- Use database migrations for schema changes
- Regular cleanup of expired tokens (cron job)

### 13.4 Monitoring & Alerts
- Log failed login attempts (security monitoring)
- Monitor token generation rate (detect unusual activity)
- Alert on high error rates (500 errors)

---

## 14. Migration & Rollback

### 14.1 Database Migration Script

```sql
-- migrations/001_create_auth_tables.sql
CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);

CREATE UNIQUE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_active ON users(is_active);

-- Trigger to update updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();
```

### 14.2 Rollback Plan

**If implementation fails:**
1. Revert database migration
2. Remove auth module files
3. Remove dependencies from requirements.txt
4. Restart application

**SQL Rollback:**
```sql
DROP TRIGGER IF EXISTS update_users_updated_at ON users;
DROP FUNCTION IF EXISTS update_updated_at_column();
DROP TABLE IF EXISTS users CASCADE;
```

---

## 15. Documentation Requirements

### 15.1 Code Documentation
- Docstrings for all public functions
- Type hints for all function parameters
- Inline comments for complex logic only

### 15.2 API Documentation
- OpenAPI/Swagger auto-generated from FastAPI
- Examples for each endpoint
- Error response examples

### 15.3 Frontend Documentation (if UI exists)
- Update `docs/frontend/authentication.md`
- Document how to use auth tokens
- Example code for login/register flows

---

## 16. Open Questions & Decisions

### 16.1 Decisions Made

| Decision | Options Considered | Choice | Reasoning |
|----------|-------------------|--------|-----------|
| JWT Algorithm | HS256 vs RS256 | RS256 | Better for distributed systems, public key verification |
| Password Hashing | bcrypt vs argon2 | bcrypt | Industry standard, well-tested, sufficient for most use cases |
| Token Storage | JWT only vs JWT + Refresh | JWT only | Simpler for initial implementation, add refresh later if needed |
| Rate Limiting | IP-based vs user-based | IP-based | Simpler, prevents brute force before auth |

### 16.2 Open Questions

- [ ] **Question:** Should we implement email verification?
  - **Impact:** Affects registration flow, requires email service
  - **Decision:** To be made by human before implementation
  
- [ ] **Question:** Should we implement "forgot password" flow?
  - **Impact:** Requires email service, password reset tokens
  - **Decision:** Out of scope for initial implementation (separate feature)

---

## 17. Risks & Mitigations

| Risk | Probability | Impact | Mitigation | Status |
|------|-------------|--------|------------|--------|
| JWT secret key leakage | 🟢 Low | 🔴 Critical | Use RS256, rotate keys, never commit to git | ✅ Mitigated |
| Password database leakage | 🟡 Medium | 🔴 Critical | Use bcrypt, enforce complexity, monitor access | ✅ Mitigated |
| Brute force attacks | 🔴 High | 🟡 Medium | Rate limiting, account lockout, monitoring | ✅ Mitigated |
| Token replay attacks | 🟡 Medium | 🟡 Medium | Short expiry, HTTPS only, consider nonce | ⚠️ Partial |
| Database performance | 🟡 Medium | 🟡 Medium | Indexes, connection pooling, monitoring | ✅ Mitigated |

---

## 18. Approval

### Architect Agent Sign-Off
- **Prepared by:** Architect Agent
- **Date:** YYYY-MM-DD
- **Planning Hours:** [X hours]
- **Confidence:** [X]%

**Checklist:**
- [ ] **Codebase analysis completed** (Section 2)
- [ ] **Reusable components identified** (no duplication planned)
- [ ] **All affected files listed** (existing files to modify)
- [ ] **Optimization opportunities documented**
- [ ] All requirements mapped to implementation
- [ ] All research recommendations incorporated
- [ ] File structure complete and logical (NEW + MODIFIED files)
- [ ] Data models designed with validation
- [ ] API contracts fully defined
- [ ] Testing strategy comprehensive (including regression tests)
- [ ] Security considered at every level
- [ ] Edge cases identified and handled
- [ ] Implementation sequence logical
- [ ] Dependencies documented
- [ ] Risks identified with mitigations

### Human Approval
- [ ] **Approved by:** [Name]
- [ ] **Date:** YYYY-MM-DD
- [ ] **Approved for Implementation:** Yes / No / Needs Revision

**Next Step:** Proceed to Phase 4 - Implementation (Engineer Agent)

---

## 19. Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0.0 | YYYY-MM-DD | Architect Agent | Initial implementation plan |

---

**END OF IMPLEMENTATION PLAN**


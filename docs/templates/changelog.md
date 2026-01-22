# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

### Added
- [New features that have been added but not yet released]

### Changed
- [Changes to existing functionality]

### Deprecated
- [Features that will be removed in upcoming releases]

### Removed
- [Features that have been removed]

### Fixed
- [Bug fixes]

### Security
- [Security improvements or vulnerability fixes]

---

## [X.Y.Z] - YYYY-MM-DD

### Added
- [New feature 1]: [Brief description of what was added and why]
- [New feature 2]: [Brief description]
- API: [New endpoint or feature]: [Description]
- Database: [New table/field]: [Purpose]

### Changed
- [Changed feature 1]: [What changed and why]
- [Changed feature 2]: [What changed]
- API: [Endpoint change]: [What's different]
- Performance: [Optimization]: [Impact]

### Deprecated
- [Feature name]: [When it will be removed, what to use instead]

### Removed
- [Feature name]: [Why it was removed, migration path if applicable]

### Fixed
- [Bug fix 1]: [What was broken, how it's fixed]
- [Bug fix 2]: [Description]
- Issue #XX: [Description]

### Security
- [Security fix 1]: [What vulnerability was addressed]
- [Updated dependency]: [Security patch details]

---

## Template Usage Guide

### Version Numbering (Semantic Versioning)

**Format:** MAJOR.MINOR.PATCH

- **MAJOR (X):** Increment for incompatible API changes (breaking changes)
- **MINOR (Y):** Increment for backwards-compatible new features
- **PATCH (Z):** Increment for backwards-compatible bug fixes

**Examples:**
- `1.0.0` → `1.0.1` - Bug fix (patch)
- `1.0.1` → `1.1.0` - New feature (minor)
- `1.1.0` → `2.0.0` - Breaking change (major)

### Change Categories

#### Added
Use for **new features** or **new functionality**:
- New API endpoints
- New UI components
- New configuration options
- New database tables/fields
- New dependencies

**Example:**
```markdown
### Added
- Authentication system: JWT-based user authentication with email/password
- API endpoint `POST /auth/register` for user registration
- API endpoint `POST /auth/login` for user login
- Database table `users` with email and password fields
- Rate limiting on authentication endpoints (5 requests/minute)
```

#### Changed
Use for **modifications to existing features**:
- Updated behavior of existing endpoints
- Modified UI/UX
- Changed default configurations
- Updated dependencies (non-breaking)
- Performance improvements

**Example:**
```markdown
### Changed
- User model: Added `last_login_at` timestamp field
- Login endpoint: Now returns user info along with token
- Password requirements: Increased minimum length from 6 to 8 characters
- Updated `pyjwt` from 2.7.0 to 2.8.0 for security patches
```

#### Deprecated
Use for **features that will be removed soon**:
- API endpoints being phased out
- Configuration options being replaced
- Old methods/functions

**Include:** When it will be removed, what to use instead

**Example:**
```markdown
### Deprecated
- API endpoint `GET /api/v1/users`: Use `GET /api/v2/users` instead (will be removed in v3.0.0)
- Configuration option `USE_OLD_AUTH`: Use `AUTH_VERSION=2` instead (removal planned for Q3 2026)
```

#### Removed
Use for **features that have been deleted**:
- Deleted endpoints
- Removed configuration options
- Removed dependencies
- Deleted deprecated features

**Include:** Why removed, migration path if needed

**Example:**
```markdown
### Removed
- API endpoint `GET /api/v1/auth/token`: Replaced by `POST /auth/login` (deprecated in v1.2.0)
- Configuration option `DEBUG_MODE`: Use standard logging configuration instead
- Dependency `old-jwt-library`: Replaced with `pyjwt`
```

#### Fixed
Use for **bug fixes**:
- Resolved errors
- Fixed incorrect behavior
- Corrected typos in documentation
- Fixed security vulnerabilities (also list in Security)

**Example:**
```markdown
### Fixed
- Fixed issue where expired tokens were not properly rejected
- Fixed password validation allowing passwords shorter than 8 characters
- Fixed database connection leak in authentication service
- Issue #42: Login endpoint returning 500 instead of 401 for invalid credentials
```

#### Security
Use for **security-related changes**:
- Vulnerability fixes
- Security patches
- Updated security configurations
- Improved encryption/hashing

**Example:**
```markdown
### Security
- Fixed JWT token signature bypass vulnerability (CVE-XXXX-XXXX)
- Updated bcrypt password hashing cost factor from 10 to 12
- Enabled HTTPS enforcement in production
- Added rate limiting to prevent brute-force attacks
```

---

## Example Changelog (Complete)

```markdown
# Changelog

All notable changes to this project will be documented in this file.

---

## [Unreleased]

### Added
- Multi-factor authentication (in progress)
- Social login with Google OAuth (planned)

---

## [1.1.0] - 2026-01-22

### Added
- Authentication system: JWT-based authentication with RS256 signing
- API endpoint `POST /auth/register` for new user registration
- API endpoint `POST /auth/login` for user authentication
- API endpoint `POST /auth/logout` for token revocation
- API endpoint `GET /auth/me` for retrieving current user info
- Database table `users` with email, password hash, and activity fields
- JWT token middleware for protecting API endpoints
- Rate limiting: 5 login attempts per minute per IP
- Password requirements: Minimum 8 characters, complexity rules
- Comprehensive test suite: 45 tests covering auth flows and edge cases

### Changed
- Database: Added indexes on `users.email` and `users.is_active` for performance
- Configuration: Added JWT configuration options to environment variables
- Error responses: Standardized error format across all endpoints

### Security
- Password hashing using bcrypt with cost factor 12
- JWT tokens signed with RS256 algorithm (asymmetric encryption)
- Rate limiting to prevent brute-force attacks
- Generic error messages to prevent email enumeration

---

## [1.0.1] - 2026-01-15

### Fixed
- Fixed database connection pool exhaustion issue
- Fixed incorrect CORS headers in API responses
- Issue #12: Fixed product search returning null for valid queries

### Security
- Updated FastAPI from 0.108.0 to 0.109.0 (security patch)

---

## [1.0.0] - 2026-01-10

### Added
- Initial release of Product Analyzer API
- Product search and analysis endpoints
- PostgreSQL database integration
- MongoDB integration for product data
- Redis caching layer
- API documentation via Swagger/OpenAPI
- Docker containerization
- CI/CD pipeline with GitHub Actions

---

## [0.1.0] - 2025-12-20

### Added
- Project setup and initial structure
- Basic FastAPI application scaffold
- Database connection utilities
- Testing framework setup

---

[Unreleased]: https://github.com/username/project/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/username/project/compare/v1.0.1...v1.1.0
[1.0.1]: https://github.com/username/project/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/username/project/compare/v0.1.0...v1.0.0
[0.1.0]: https://github.com/username/project/releases/tag/v0.1.0
```

---

## Best Practices

### 1. Keep Entries Brief But Informative
- ✅ Good: "Added JWT authentication with email/password login"
- ❌ Too brief: "Added auth"
- ❌ Too verbose: "Added a comprehensive authentication system that uses JWT tokens signed with RS256 algorithm and includes email validation, password hashing with bcrypt, and rate limiting functionality to prevent brute force attacks"

### 2. Use Present Tense
- ✅ Good: "Add authentication system"
- ❌ Bad: "Added authentication system" (past tense in entry)

Note: The version header uses past tense: "## [1.1.0] - 2026-01-22" but entries use present tense.

### 3. Link to Issues/PRs When Applicable
- "Issue #42: Fixed login returning wrong error code"
- "PR #43: Added rate limiting to authentication endpoints"

### 4. Group Related Changes
- Don't list every file changed
- Group by feature/area: "Authentication system" not "auth.py, user.py, token.py"

### 5. Mark Breaking Changes Clearly
- Use ⚠️ or **BREAKING:** prefix for breaking changes
- Always increment MAJOR version for breaking changes

**Example:**
```markdown
### Changed
- ⚠️ **BREAKING:** Authentication endpoint changed from `/login` to `/auth/login`
- ⚠️ **BREAKING:** User response format changed: `user_id` renamed to `id`
```

### 6. Update Changelog with Every Release
- Update `[Unreleased]` section as you develop
- Move to versioned section when releasing
- Update version comparison links at bottom

### 7. Include Migration Instructions for Breaking Changes
```markdown
### Changed
- ⚠️ **BREAKING:** Changed authentication token format from HS256 to RS256
  
  **Migration required:**
  1. Generate new RSA key pair: `openssl genrsa -out private.pem 2048`
  2. Update environment variables: `JWT_ALGORITHM=RS256`
  3. All existing tokens will be invalidated
  4. Users must re-authenticate
```

---

## Automation Tips

### Update Changelog During Implementation Phase
Release Agent should:
1. Read `[Unreleased]` section
2. Add new entries for features implemented
3. Move entries from `[Unreleased]` to new version section
4. Update version comparison links
5. Commit changes

### Review Before Release
- Ensure all changes are documented
- Verify version number follows semantic versioning
- Check that breaking changes are marked
- Confirm all links work

---

**END OF CHANGELOG TEMPLATE**


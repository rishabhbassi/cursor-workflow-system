# Cursor Workflow System

**VERSION:** 1.2.0  
**A reusable, gated workflow system for Cursor AI development**

---

## 🎯 What is This?

A structured, phase-based workflow system that ensures high-quality software development with Cursor AI. Features:

- ✅ **7 Phases:** Refinement → Requirements → Research → Planning → Implementation → Validation → Release
- ✅ **Quality Gates:** Human approval required at each phase
- ✅ **Confidence Threshold:** ≥95% confidence before proceeding
- ✅ **Codebase-Aware:** Mandatory analysis before writing code
- ✅ **Iteration Cycles:** Write → Test → Fix → Repeat
- ✅ **Subagents Support:** Specialized AI assistants for quality, security, reasoning validation, and more (Cursor 2.4+)
- ✅ **Sync Review:** Auto-detect and summarize repo changes
- ✅ **Auto-Versioning:** Semantic versioning based on commits
- ✅ **Git Hooks:** Pre-commit changelog enforcement

---

## 📦 Installation

### Option 1: Git Submodule (Recommended for Teams)

Add this workflow system as a submodule to your project:

```bash
# Add the submodule
git submodule add https://github.com/YOUR-ORG/cursor-workflow-system.git cursor

# Copy the .cursorrules to project root
cp cursor/.cursorrules.template .cursorrules

# Copy subagents (Cursor 2.4+)
cp -r cursor/.cursor .cursor

# Commit the changes
git add .gitmodules cursor .cursorrules .cursor
git commit -m "Add Cursor workflow system with subagents"
```

**Note:** The `.cursor/agents/` directory contains 5 subagents that are automatically used by the workflow.

**For team members cloning your project:**
```bash
git clone --recurse-submodules https://github.com/YOUR-ORG/your-project.git

# Or if already cloned:
git submodule update --init --recursive
```

**To update the workflow system:**
```bash
cd cursor
git pull origin main
cd ..
git add cursor
git commit -m "Update Cursor workflow system"
```

---

### Option 2: Direct Copy

```bash
# Clone the workflow system
git clone https://github.com/YOUR-ORG/cursor-workflow-system.git temp-workflow

# Copy to your project
cp -r temp-workflow/cursor your-project/
cp -r temp-workflow/.cursor your-project/  # Subagents (Cursor 2.4+)
cp -r temp-workflow/docs/templates your-project/docs/
cp temp-workflow/.cursorrules.template your-project/.cursorrules

# Clean up
rm -rf temp-workflow
```

**Note:** Don't forget to copy the `.cursor/agents/` directory - it contains the 5 subagents.

---

## 📁 File Structure

```
cursor-workflow-system/
├── .cursor/                     # Subagents (Cursor 2.4+)
│   └── agents/                 # Custom subagent definitions
│       ├── critique.md         # Quality review subagent
│       ├── reasoning-validator.md  # Pre-action validation subagent
│       ├── prompt-refiner.md   # Prompt refinement subagent
│       ├── documentation.md    # Documentation subagent (opt-in)
│       └── security.md         # Security review subagent
├── cursor/                      # Core workflow files
│   ├── AGENTS.md               # Agent roles & responsibilities
│   ├── WORKFLOW.md             # Phase definitions & processes
│   ├── PROMPT_REFINEMENT.md    # Phase 0 detailed guide
│   ├── CURSOR_WORKFLOW_README.md  # User guide with examples
│   └── subagents/              # Subagents organization
│       ├── README.md           # Subagents overview
│       ├── SWITCHING_GUIDE.md  # How to switch approaches
│       ├── .subagents-config.md # Configuration file
│       ├── current/            # Current approach (active)
│       │   └── README.md       # Native subagents docs
│       └── archive/            # Old approaches (reference)
│           └── README.md       # Archive index
├── docs/
│   └── templates/              # Document templates
│       ├── changelog.md
│       ├── code_documentation.md
│       ├── decisions.md
│       ├── frontend_documentation.md
│       ├── plan.md             # Implementation plan template
│       ├── release_notes.md
│       ├── requirements.md
│       └── research.md
├── hooks/                       # Git hooks
│   └── pre-commit              # Changelog enforcement
├── scripts/                     # Utility scripts
│   ├── sync-review.sh          # Show repo changes since last pull
│   ├── auto-version.sh         # Auto-bump version numbers
│   └── install-hooks.sh        # Install git hooks
├── .cursorrules.template       # Template for project root
├── setup.sh                    # Setup script
└── README.md                   # This file
```

---

## 🔄 Sync Review (New in v1.2.0)

Automatically detect and summarize repository changes when starting a session.

### Usage

```bash
# Run sync review manually
./scripts/sync-review.sh

# Or specify a branch
./scripts/sync-review.sh develop
```

### Output Example

```
╔════════════════════════════════════════════════════════════╗
║              📥 REPOSITORY SYNC REVIEW                     ║
╚════════════════════════════════════════════════════════════╝

📥 Incoming Changes (3 commits):

   abc1234 (John): Add user authentication
   def5678 (Jane): Fix login bug
   ghi9012 (John): Update dependencies

📁 Files Modified:
   auth/login.py    | 45 +++++++++++++++
   requirements.txt |  2 ++

👥 Contributors:
   2 John
   1 Jane

⚡ Impact Assessment:
   🟡 MEDIUM IMPACT - Critical files changed:
      - requirements.txt
```

---

## 🔢 Auto-Versioning (New in v1.2.0)

Automatically manage semantic versions based on commit history.

### Usage

```bash
# Auto-detect version bump type from commits
./scripts/auto-version.sh

# Or specify bump type
./scripts/auto-version.sh major  # 1.0.0 → 2.0.0
./scripts/auto-version.sh minor  # 1.0.0 → 1.1.0
./scripts/auto-version.sh patch  # 1.0.0 → 1.0.1
```

### Commit Message Conventions

For auto-detection, use these prefixes:

| Prefix | Bump Type | Example |
|--------|-----------|---------|
| `BREAKING:` or `!:` | Major | `BREAKING: Remove old API` |
| `feat:` or `add:` | Minor | `feat: Add user login` |
| `fix:` or `bug:` | Patch | `fix: Resolve null error` |

---

## 🪝 Git Hooks (New in v1.2.0)

### Install Hooks

```bash
./scripts/install-hooks.sh
```

### Included Hooks

| Hook | Purpose |
|------|---------|
| `pre-commit` | Warns if code changed without updating CHANGELOG.md |
| `post-merge` | Shows files changed after `git pull` |
| `post-checkout` | Reminds about sync review on branch switch |

---

## 🚀 Quick Start

1. **Install** using one of the methods above
2. **Ensure `.cursorrules`** exists in your project root
3. **Create docs structure** if not exists:
   ```bash
   mkdir -p docs/{requirements,research,plans,decisions,validation,release_notes,code_documentation,frontend}
   ```
4. **Subagents are included** - The `.cursor/agents/` directory contains 5 specialized subagents ready to use (Cursor 2.4+)
5. **Start a Cursor chat** with your feature request
6. **Follow the workflow** - Cursor will guide you through phases

---

## 📋 Workflow Phases

| Phase | Agent | Output | Gate |
|-------|-------|--------|------|
| 0: Refinement | Refiner | Refined prompt | ≥95% confidence |
| 1: Requirements | Requirements | Requirements doc | Human approval |
| 2: Research | Researcher | Research report | Human approval |
| 3: Planning | Architect | Implementation plan | Human approval |
| 4: Implementation | Engineer | Code + tests | Human approval |
| 5: Validation | QA | Validation report | Human approval |
| 6: Release | Release | Changelog + notes | Human approval |

---

## 🔧 Customization

### Modifying for Your Team

Edit these files to customize:

- **`cursor/AGENTS.md`** - Modify agent responsibilities
- **`cursor/WORKFLOW.md`** - Adjust phase processes
- **`docs/templates/*.md`** - Customize document templates
- **`.cursorrules.template`** - Change core rules

### Version Control

When making changes:
1. Update version number in each file
2. Add entry to changelog section
3. Commit with descriptive message
4. Push to shared repository (all teams get updates via submodule)

---

## 👥 Team Usage

### For Team Leads

1. Fork this repository to your organization
2. Customize as needed
3. Have team members add as submodule

### For Developers

1. Clone project with `--recurse-submodules`
2. Periodically run `git submodule update --remote` to get updates
3. Follow the workflow phases strictly

### Syncing Updates

When the workflow system is updated:

```bash
# Pull latest changes
git submodule update --remote cursor

# Review changes
git diff cursor

# Commit if satisfied
git add cursor
git commit -m "Update workflow system to v1.x.x"
```

---

## 📝 Contributing

To propose changes to the workflow system:

1. Create a branch in the workflow repository
2. Make changes with version bump
3. Submit PR for team review
4. Once merged, all projects can update via submodule

---

## 🎛️ Personal vs Global Customizations

### Personal Changes (Just for You)

Edit `.cursorrules` directly in your project - it's not tracked by the submodule:

```bash
# Add personal rules at the bottom of .cursorrules
echo "## My Personal Rules" >> .cursorrules
echo "- Skip Phase 2 for hotfixes" >> .cursorrules
```

**For untracked personal changes**, create `.cursorrules.local`:
```bash
touch .cursorrules.local
echo ".cursorrules.local" >> .gitignore
```

### Project-Specific Changes

Edit `.cursorrules` and commit - applies to everyone on this project:

```bash
nano .cursorrules
git add .cursorrules
git commit -m "Add project-specific workflow rules"
```

### Global Changes (All Projects)

Submit changes to the workflow repository via PR:

```bash
# Clone workflow repo
git clone https://github.com/YOUR-ORG/cursor-workflow-system.git
cd cursor-workflow-system

# Create branch, make changes
git checkout -b feature/new-rule
nano cursor/WORKFLOW.md

# Bump version and submit PR
./scripts/auto-version.sh
git push origin feature/new-rule
# Then create PR on GitHub
```

### Governance Model

| Change Type | Where to Edit | Who Approves | Applies To |
|-------------|---------------|--------------|------------|
| Personal tweak | `.cursorrules` (don't commit) | You | Just you |
| Project-specific | `.cursorrules` (commit) | Team lead | This project |
| Global rule | `cursor-workflow-system` repo | Team PR review | All projects |

### Override Priority

Local `.cursorrules` **always overrides** global workflow files. This means:
- Teams can customize without forking
- Developers can experiment safely
- Global updates won't break local overrides

---

## 🔧 Troubleshooting

### SSL Certificate Errors (Git Fetch/Pull Fails)

If you see errors like:
- `error setting certificate verify locations`
- `SSL certificate problem: Couldn't understand the server certificate format`

**Fix (Mac):**
```bash
git config --global http.sslBackend "openssl"
git config --global http.sslCAInfo "/etc/ssl/cert.pem"
```

**Fix (Linux):**
```bash
git config --global http.sslBackend "openssl"
git config --global http.sslCAInfo "/etc/ssl/certs/ca-certificates.crt"
```

**Fix (Windows):**
```bash
git config --global http.sslBackend "schannel"
```

### Hooks Not Running

1. Check if hooks are executable:
   ```bash
   ls -la .git/hooks/
   ```
2. Re-run install script:
   ```bash
   ./cursor/scripts/install-hooks.sh
   ```

### Sync Review Shows No Changes (But Changes Exist)

1. Ensure `git fetch` can connect:
   ```bash
   git fetch origin
   ```
2. If SSL errors, apply fix above
3. Check if hooks are installed

---

## 📄 License

MIT License - Use freely in your projects.

---

## 🤖 Subagents (Cursor 2.4+)

The workflow system includes 5 specialized subagents that work in parallel to improve quality:

1. **Critique Subagent** - Quality review with ≥95% threshold
2. **Reasoning Validator** - Pre-action validation using o3 model
3. **Prompt Refiner** - Refines vague prompts in Phase 0
4. **Documentation Subagent** - Opt-in code documentation (asks which docs needed)
5. **Security Subagent** - Security-focused code review

Subagents are located in `.cursor/agents/` and are automatically used by the workflow. See `.cursorrules.template` for usage instructions.

### 📁 Subagents Organization

The system supports multiple subagent approaches with easy switching:

- **Current Approach:** Native Subagents (`.cursor/agents/` - Active)
- **Old Approaches:** Archived in `cursor/subagents/archive/` (for reference)

**To switch approaches:** See `cursor/subagents/SWITCHING_GUIDE.md`

---

## 🆘 Support

- Read `cursor/CURSOR_WORKFLOW_README.md` for detailed usage guide
- Check `cursor/WORKFLOW.md` for phase-specific instructions
- Review `cursor/AGENTS.md` for agent capabilities
- Subagents are documented in `.cursor/agents/` directory



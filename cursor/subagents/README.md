# Subagents Implementation Guide

**VERSION:** 2.0.0  
**LAST UPDATED:** 2026-01-27

---

## 🎯 Overview

This directory contains different subagent implementation approaches. You can switch between them based on your needs.

---

## 📁 Directory Structure

```
subagents/
├── README.md (this file)
├── current/          # Current recommended approach (Cursor 2.4+ native subagents)
│   └── README.md     # Current approach documentation
├── archive/          # Old/deprecated approaches
│   ├── v1-json-based/    # JSON-based subagent configuration (deprecated)
│   ├── v1-architecture/  # Old architecture docs
│   └── README.md         # Archive index
└── SWITCHING_GUIDE.md    # How to switch between approaches
```

---

## 🔄 Available Approaches

### ✅ Current Approach: Native Subagents (Recommended)

**Location:** `.cursor/agents/` directory  
**Status:** ✅ Active and Recommended  
**Version:** 2.0.0  
**Requires:** Cursor 2.4+

**What it is:**
- Uses Cursor's native subagent feature
- Subagents defined as `.md` files in `.cursor/agents/`
- Automatic invocation based on descriptions
- Parallel execution with own context

**Files:**
- `.cursor/agents/critique.md`
- `.cursor/agents/reasoning-validator.md`
- `.cursor/agents/prompt-refiner.md`
- `.cursor/agents/documentation.md`
- `.cursor/agents/security.md`

**Documentation:** See `current/README.md`

---

### 📦 Archive: Old Approaches

**Location:** `archive/` directory  
**Status:** ⚠️ Deprecated - For reference only

#### v1: JSON-Based Configuration
- Used `subagents.json` file
- Required manual configuration
- **Status:** Deprecated - Use native subagents instead

#### v1: Architecture Documents
- Old architecture documentation
- Iteration notes and analysis
- **Status:** Historical reference only

**See:** `archive/README.md` for details

---

## 🔀 How to Switch Approaches

### Switch to Current Approach (Native Subagents)

**This is the default and recommended approach.**

1. Ensure `.cursor/agents/` directory exists with subagent files
2. Update `.cursorrules` to reference native subagents (already done)
3. No additional configuration needed

**Status:** ✅ Already active

---

### Switch to Old Approach (Not Recommended)

**⚠️ Warning:** Old approaches are deprecated and may not work with Cursor 2.4+

If you need to use old approach for some reason:

1. See `archive/README.md` for old approach details
2. Follow instructions in `SWITCHING_GUIDE.md`
3. Note: Old approaches may require different Cursor versions

---

## 📚 Documentation

- **Current Approach:** `current/README.md`
- **Switching Guide:** `SWITCHING_GUIDE.md`
- **Archive Index:** `archive/README.md`

---

## 🆘 Support

- Current approach is documented in `.cursorrules.template`
- Subagent files are in `.cursor/agents/`
- For issues, check `current/README.md`

---

## 🔄 Migration Notes

**From Old to Current:**
- Old `subagents.json` → Now `.cursor/agents/*.md` files
- Old manual invocation → Now automatic based on descriptions
- Old architecture docs → Moved to `archive/`

**No migration needed if using current approach.**

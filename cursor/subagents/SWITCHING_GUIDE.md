# Switching Between Subagent Approaches

**VERSION:** 1.0.0  
**LAST UPDATED:** 2026-01-27

---

## 🎯 Overview

This guide explains how to switch between different subagent implementation approaches.

---

## ✅ Current Approach: Native Subagents (Default)

**Status:** ✅ Active by default  
**Location:** `.cursor/agents/` directory  
**Requires:** Cursor 2.4+

### How to Use (Already Active)

No action needed - this is the default approach.

### Verify It's Active

1. Check `.cursor/agents/` directory exists
2. Verify subagent `.md` files are present
3. Check `.cursorrules` mentions native subagents

---

## 📦 Old Approaches (Archived)

### v1: JSON-Based Configuration

**Status:** ⚠️ Deprecated  
**Location:** `archive/v1-json-based/`  
**Requires:** Older Cursor versions

**Not recommended** - Use native subagents instead.

---

## 🔀 Switching Steps

### Switch TO Current Approach (Native Subagents)

**If you're using an old approach:**

1. **Backup current setup:**
   ```bash
   cp -r .cursor/agents .cursor/agents.backup
   ```

2. **Ensure native subagents exist:**
   ```bash
   ls -la .cursor/agents/*.md
   ```

3. **Update .cursorrules:**
   - Already includes native subagent instructions
   - No changes needed if using template

4. **Test:**
   - Start a Cursor session
   - Subagents should invoke automatically

**Status:** ✅ This is already the active approach

---

### Switch FROM Current TO Old Approach

**⚠️ Not Recommended** - Old approaches are deprecated.

If you must use old approach:

1. **Check archive:**
   ```bash
   ls -la cursor/subagents/archive/
   ```

2. **Follow old approach documentation:**
   - See `archive/README.md`
   - Follow old setup instructions

3. **Update .cursorrules:**
   - Remove native subagent references
   - Add old approach references

4. **Note:** Old approaches may not work with Cursor 2.4+

---

## 🔍 How to Check Current Approach

### Method 1: Check Files

```bash
# Current approach uses .md files
ls -la .cursor/agents/*.md

# Old approach used JSON
ls -la subagents.json  # Should not exist
```

### Method 2: Check .cursorrules

```bash
# Current approach mentions .cursor/agents/
grep -i "\.cursor/agents" .cursorrules

# Old approach mentioned subagents.json
grep -i "subagents.json" .cursorrules  # Should not find
```

### Method 3: Check Documentation

```bash
# Current approach docs
cat cursor/subagents/current/README.md

# Old approach docs (if exists)
cat cursor/subagents/archive/README.md
```

---

## 📋 Quick Reference

| Approach | Status | Location | Recommended |
|----------|--------|----------|-------------|
| Native Subagents | ✅ Active | `.cursor/agents/` | ✅ Yes |
| JSON-Based (v1) | ⚠️ Deprecated | `archive/v1-json-based/` | ❌ No |

---

## 🆘 Troubleshooting

### "Which approach am I using?"

1. Check if `.cursor/agents/` exists with `.md` files → Native (current)
2. Check if `subagents.json` exists → Old (deprecated)

### "How do I switch back?"

- Native subagents are the default
- Just ensure `.cursor/agents/` files exist
- No additional configuration needed

### "Old approach not working?"

- Old approaches are deprecated
- Upgrade to native subagents (current approach)
- See `current/README.md` for setup

---

## 📚 Related Documentation

- **Current Approach:** `current/README.md`
- **Main README:** `README.md`
- **Archive:** `archive/README.md`

---

## 🔄 Migration Path

**From Old → Current:**
1. Remove old `subagents.json` (if exists)
2. Ensure `.cursor/agents/` directory exists
3. Verify subagent `.md` files are present
4. Update `.cursorrules` (already done in template)
5. Test with Cursor 2.4+

**No migration needed** - Current approach is already active.

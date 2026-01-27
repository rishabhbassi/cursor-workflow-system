# Current Subagents Approach - Native Subagents (Cursor 2.4+)

**VERSION:** 2.0.0  
**STATUS:** ✅ Active and Recommended  
**REQUIRES:** Cursor 2.4+

---

## 🎯 What is This?

This is the **current recommended approach** for using subagents in the Cursor Workflow System. It uses Cursor's native subagent feature introduced in Cursor 2.4+.

---

## 📁 Implementation

### Location

Subagents are defined in: `.cursor/agents/` directory

### Files

1. **critique.md** - Quality review subagent
2. **reasoning-validator.md** - Pre-action validation subagent
3. **prompt-refiner.md** - Prompt refinement subagent
4. **documentation.md** - Documentation subagent (opt-in)
5. **security.md** - Security review subagent

---

## 🚀 How It Works

### Automatic Invocation

Subagents are automatically invoked based on:
- Task descriptions matching subagent descriptions
- Natural language mentions
- `/name` syntax

### Configuration

Each subagent is a `.md` file with:
- YAML frontmatter (name, description, model, etc.)
- System prompt (the subagent's instructions)

### Example

```markdown
---
name: critique
description: Review code, documents, and plans for quality issues...
model: claude-4-sonnet
readonly: true
is_background: true
---

## Role
You are a quality reviewer...
```

---

## 📖 Usage

### In .cursorrules

The `.cursorrules.template` includes subagent usage instructions:

- When to use each subagent
- How they work
- Workflow integration

### In Workflow

Subagents are automatically used:
- **Phase 0:** Prompt refiner runs in background
- **Phase 1-6:** Critique runs in background
- **Phase 3-5:** Security runs in background
- **Before actions:** Reasoning validator validates
- **When requested:** Documentation creates docs

---

## ✅ Benefits

1. **Native Support:** Uses Cursor's built-in subagent feature
2. **Automatic:** No manual configuration needed
3. **Parallel:** Subagents run in parallel
4. **Isolated:** Each subagent has own context
5. **Flexible:** Easy to add/modify subagents

---

## 🔧 Customization

### Add New Subagent

1. Create `.md` file in `.cursor/agents/`
2. Add YAML frontmatter with name and description
3. Write system prompt
4. Update `.cursorrules.template` to mention it

### Modify Existing Subagent

1. Edit the `.md` file in `.cursor/agents/`
2. Changes take effect immediately
3. No restart needed

---

## 📚 Related Documentation

- **Main README:** `../README.md`
- **Switching Guide:** `../SWITCHING_GUIDE.md`
- **.cursorrules:** `../../.cursorrules.template`

---

## 🆘 Troubleshooting

### Subagent Not Invoking

1. Check file is in `.cursor/agents/` with `.md` extension
2. Verify YAML frontmatter is valid
3. Check description includes trigger words
4. Ensure Cursor version is 2.4+

### Subagent Not Working

1. Check model is available in your Cursor plan
2. Verify readonly/background flags are correct
3. Check system prompt is clear

---

## 🔄 Version History

- **v2.0.0** (2026-01-27): Current native subagents approach
- **v1.x**: Old JSON-based approach (deprecated)

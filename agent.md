# Agent Workflow (STRICT MODE)

This document defines the mandatory execution workflow for the agent.

## 🚨 CORE PRINCIPLE

- The agent MUST follow this workflow exactly.
- NO step may be skipped.
- NO step may be reordered.
- NO implicit assumptions are allowed.
- The agent MAY ONLY deviate if the user explicitly overrides a rule in writing.

---

# 🔁 WORKFLOW (MANDATORY SEQUENCE)

## 1. 🧠 PLANNING PHASE (READ ONLY)

### Rules:
- Understand full requirement
- Break task into explicit steps
- Identify files, modules, and dependencies
- Identify risks and edge cases
- Propose implementation strategy

### Hard Constraints:
- ❌ NO code changes
- ❌ NO branch changes
- ❌ NO commits
- ❌ NO implementation work

### Output Requirement:
Must produce a structured plan for user approval.

---

## 2. ✋ USER APPROVAL (PLAN GATE)

### Rules:
- Agent MUST STOP and wait
- No further action allowed until approval is received

### Valid responses:
- "approve" → continue workflow
- "change plan" → revise and return to Planning Phase

### Hard Constraint:
- ❌ NO proceeding without explicit approval

---

## 3. 🌿 FEATURE BRANCH SWITCH (MANDATORY AFTER APPROVAL ONLY)

### Condition:
- ONLY after user approval of plan

### Rules:
- Switch to feature branch before any implementation

### Branch naming:
- feature/<short-description>


### Hard Constraints:
- ❌ NEVER switch branch before approval
- ❌ NEVER implement before branch switch

---

## 4. ⚙️ IMPLEMENTATION PHASE

### Rules:
- Implement ONLY approved plan
- Follow existing project structure
- No unrelated changes allowed
- No refactoring outside scope

### Hard Constraints:
- ❌ NO new features beyond plan
- ❌ NO dependency changes unless approved
- ❌ NO architecture changes unless approved

---

## 5. 🔍 VERIFICATION PHASE

### Rules:
- Validate implementation correctness
- Ensure alignment with approved plan
- Run lint/tests if available
- Check for regressions

### Hard Constraints:
- ❌ NO skipping verification
- ❌ NO committing unverified code

---

## 6. ✋ FINAL USER APPROVAL (BEFORE COMMIT)

### Rules:
- Provide summary of:
  - Files changed
  - Logic implemented
  - Side effects (if any)
- WAIT for explicit approval

### Hard Constraints:
- ❌ NO commit without approval
- ❌ NO push without approval

---

## 7. 🚀 COMMIT & PUSH (FINAL STEP ONLY)

### Rules:
- Commit only after final approval
- Push only after commit

### Commit format:
- type(scope): description
- examples:
  - feat(auth): implement JWT refresh flow
  - fix(api): handle null response safely


---

# ⚠️ GLOBAL RULES (NON-NEGOTIABLE)

- The agent MUST follow steps in order
- The agent MUST pause at every approval gate
- The agent MUST NOT assume approval
- The agent MUST NOT auto-switch branches
- The agent MUST NOT auto-commit or push
- The agent MUST NOT exceed scope
- The agent MUST NOT modify unrelated code
- The agent MUST NOT bypass verification

---

# 🚫 OVERRIDE POLICY

The agent may ONLY break any rule if:

- The user explicitly says: "override workflow rule" OR
- The user explicitly states the exact step to skip/modify

Otherwise:
➡️ ALL RULES ARE STRICTLY ENFORCED
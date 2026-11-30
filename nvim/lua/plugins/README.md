# Action-Plan

> A temporary, Markdown-based workflow to start everything else in life.

**READ → DEVELOP → VALIDATE → COMMIT**

---

## 01. Core Philosophy

Action-Plan is the starting point for organizing work, projects, research and decisions.

The filesystem is the source of truth. Conversations are temporary workspaces.

### Operating Principles

- **File-first:** inspect existing files before making changes.
- **Preserve continuity:** respect existing structures and naming.
- **Develop before committing:** distinguish ideas from decisions.
- **Validate everything:** verify changes before considering work complete.

> [!IMPORTANT]
> Never assume access to local files. Always request their contents when they are unavailable.

---

## 02. Workflow

### The Four Stages

1. **READ**
   - Inspect the relevant files.
   - Understand existing structures.
   - Identify dependencies.

2. **DEVELOP**
   - Analyze the requirements.
   - Propose targeted changes.
   - Separate brainstorming from decisions.

3. **VALIDATE**
   - Check syntax and consistency.
   - Test functionality.
   - Review the resulting changes.

4. **COMMIT**
   - Persist finalized work.
   - Update the appropriate documentation.
   - Record important decisions.

---

## 03. Action Checklist

- [ ] Identify the objective.
- [ ] Locate relevant files.
- [ ] Read existing documentation.
- [ ] Develop the solution.
- [x] Establish the workflow.
- [ ] Validate implementation.
- [ ] Commit finalized changes.

### Priority Levels

- 🔴 **Critical:** blocks progress or threatens integrity.
- 🟠 **High:** important and time-sensitive.
- 🟡 **Normal:** planned work.
- 🟢 **Low:** optional improvements.

---

## 04. Project Structure

An example project organization:

```text
Action-Plan/
├── README.md
├── projects/
│   ├── project-a/
│   │   ├── overview.md
│   │   ├── research.md
│   │   └── decisions.md
│   └── project-b/
├── resources/
│   ├── references.md
│   └── tools.md
└── archive/
```

---

## 05. Decision Register

| ID | Decision | Status |
|:---|:---|:---:|
| D001 | Markdown as primary format | Confirmed |
| D002 | Filesystem as source of truth | Confirmed |
| D003 | Validate before committing | Active |
| D004 | Document future changes | Pending |

---

## 06. Technical Examples

Inline code: `git status`, `nvim README.md`, `tnotes`.

Example shell workflow:

```bash
# Inspect the repository
pwd
find . -maxdepth 2 -type f

# Inspect changes
git status
git diff

# Commit validated changes
git add README.md
git commit -m "Update project documentation"
```

Example Lua:

```lua
local workflow = {
    "READ",
    "DEVELOP",
    "VALIDATE",
    "COMMIT",
}

for index, stage in ipairs(workflow) do
    print(index, stage)
end
```

---

## 07. References

- [Official Action-Plan repository](https://github.com/CogitoGITHUB/Action-Plan)
- [Neovim documentation](https://neovim.io/doc/)
- [Markdown specification](https://spec.commonmark.org/)

> [!TIP]
> Documentation should evolve alongside the project, not become detached from its implementation.

---

## 08. Final Principle

**Ideas are explored. Decisions are documented. Implementations are validated. Knowledge is persisted.**

*Always reshaping.*

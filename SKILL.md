---
name: code-memory-manager
description: Use this skill when working on coding tasks that involve creating, editing, refactoring, debugging, or committing code. This skill ensures Git is initialized and used, project documentation is maintained, long-term and short-term memory files are updated, and changes are committed safely. Trigger for code modifications, project setup, bug fixes, feature work, refactoring, interface changes, directory restructuring, or repository maintenance.
---

# Project Memory Git Keeper

## Purpose

This skill helps coding agents maintain a project in a safe, traceable, and memory-friendly way.

It ensures that every code-side task is managed with Git, that project documentation stays synchronized with the codebase, and that both long-term and short-term project memory are preserved in Markdown files.

## When to use

Use this skill when the user asks for:

- Code creation
- Code modification
- Bug fixing
- Refactoring
- Feature implementation
- Interface changes
- Project structure changes
- Repository initialization
- Documentation updates related to code
- Any coding task that changes files

Do not use this skill when the user only asks for a high-level explanation and no file changes are needed.

## Required project files

At the project root, ensure the following files exist:

- `README.md`
- `long_memory.md`
- `task_memory.md`
- `CHANGELOG.md`
- `.gitignore`

Create `API_INDEX.md` when the project contains APIs, routes, model interfaces, CLI commands, or other callable interfaces.

For each important subdirectory, ensure there is a local memory file:

- `memory.md`

Examples:

- `backend/memory.md`
- `frontend/memory.md`
- `scripts/memory.md`
- `models/memory.md`

## Git rules

Before making code changes:

1. Check whether the project is a Git repository.
2. If it is not a Git repository, initialize one with:

```bash
git init
```

3. Check current repository state:

```bash
git status
git diff
```

4. Never overwrite existing user changes without first identifying them.
5. If existing uncommitted changes are present, distinguish between:
   - changes related to the current task
   - unrelated user changes
   - generated files
   - temporary files

After completing a task:

1. Review changed files.
2. Update relevant documentation and memory files.
3. Run available validation commands when possible.
4. Create a focused Git commit for the completed task.

Use clear commit messages, such as:

- `feat: add user authentication API`
- `fix: resolve training result serialization error`
- `docs: update project memory files`
- `refactor: simplify routing module`
- `test: add route selection tests`
- `chore: initialize project repository`

Do not create one large commit containing unrelated changes.

## README.md rules

`README.md` should explain the project to a user or developer who opens it for the first time.

It should include:

1. Project name
2. Project purpose
3. Main features
4. Directory overview
5. Installation instructions
6. Running instructions
7. Testing or validation commands
8. Important APIs, commands, or entry points
9. Notes for future maintenance

Keep `README.md` user-facing and concise.

If detailed interface documentation becomes too long, move it to `API_INDEX.md`.

## long_memory.md rules

`long_memory.md` stores stable, long-term project memory.

It should include:

1. Overall project architecture
2. Purpose of each major directory
3. Important file locations
4. Key modules and their responsibilities
5. Important APIs or interfaces
6. Important configuration files
7. Long-term design decisions
8. Known constraints
9. Things future agents should not break

Update `long_memory.md` when:

- A new major directory is added
- A key file is created, moved, renamed, or deleted
- A core module changes responsibility
- An important interface changes
- A new architectural decision is made

Do not put noisy temporary notes in `long_memory.md`.

## task_memory.md rules

`task_memory.md` stores current working memory.

It should include:

1. Current task
2. Recently completed work
3. Current todo list
4. Known bugs
5. Temporary assumptions
6. Pending validation
7. Next recommended steps

Update `task_memory.md` after each coding task.

When a temporary note becomes stable, move it to `long_memory.md`.

When a note becomes obsolete, remove it or mark it as deprecated.

## CHANGELOG.md rules

`CHANGELOG.md` records human-readable project changes.

After each completed task, add an entry with the current date.

Use this structure:

```md
## YYYY-MM-DD

### Added

- ...

### Changed

- ...

### Fixed

- ...

### Docs

- ...

### Notes

- ...
```

Only include sections that are relevant.

## API_INDEX.md rules

Create or update `API_INDEX.md` when the project contains:

- Backend HTTP APIs
- Frontend API wrappers
- CLI commands
- Model input/output interfaces
- Configuration interfaces
- Public functions used across modules

For each interface, record:

1. Name
2. Purpose
3. Input
4. Output
5. Defined location
6. Used by
7. Notes or constraints

Example:

```md
## POST /api/detect

Purpose: Upload an image and return disease detection results.

Input:
- `image`: file

Output:
- `class_name`: string
- `confidence`: float
- `suggestion`: string

Defined in:
- `backend/routes/detect.py`

Used by:
- `frontend/src/pages/Detect.vue`
```

## Subdirectory memory rules

Each important subdirectory should contain a `memory.md` file.

The file should include:

```md
# Directory Memory

## Purpose

Describe what this directory is responsible for.

## Important Files

- `file_name`: purpose

## Stable Notes

Long-term notes about this directory.

## Short-term Notes

Recent changes, temporary issues, or ongoing work.

## Deprecated Notes

Outdated information that may explain past decisions but should no longer guide new work.
```

Update the subdirectory `memory.md` when:

- Files in that directory are added, removed, or renamed
- The directory's responsibility changes
- Important implementation details change
- A bug is fixed in that directory
- A temporary issue is discovered

Keep short-term notes short. Do not let them grow without cleanup.

## .gitignore rules

If `.gitignore` does not exist, create one.

At minimum, consider ignoring:

```gitignore
# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/

# Logs
*.log

# Environment
.env
.env.*
!.env.example

# Python
__pycache__/
*.pyc
.venv/
venv/
.pytest_cache/

# Node
node_modules/
dist/
build/

# Data and model artifacts
*.pt
*.pth
*.ckpt
*.onnx
*.pkl
*.joblib
*.zip
*.tar
*.tar.gz

# Temporary files
tmp/
temp/
.cache/
```

Before ignoring large files, check whether the project intentionally needs to version them.

## Workflow

For every coding task, follow this workflow:

1. Inspect the project root.
2. Check whether Git is initialized.
3. Initialize Git if needed.
4. Check `git status` and `git diff`.
5. Identify relevant files and directories.
6. Create missing documentation and memory files if needed.
7. Make the smallest safe code changes required by the task.
8. Update relevant memory files:
   - `README.md`
   - `long_memory.md`
   - `task_memory.md`
   - `CHANGELOG.md`
   - `API_INDEX.md` if applicable
   - affected subdirectory `memory.md`
9. Run available tests, builds, or validation commands when possible.
10. Review final diff.
11. Commit the completed task with a clear commit message.
12. Summarize:
   - what changed
   - which files were updated
   - validation result
   - commit message
   - remaining issues

## Safety rules

- Do not overwrite unrelated user changes.
- Do not delete files unless the task requires it.
- Do not commit secrets, credentials, tokens, private keys, or large generated artifacts.
- Do not add unnecessary dependencies.
- Do not rewrite unrelated modules.
- Do not make broad architecture changes unless requested.
- Do not put unstable temporary notes into `long_memory.md`.
- Do not let memory files become misleading or outdated.

## Output format

After completing a coding task, respond with:

```md
## Summary

- ...

## Files changed

- `path/to/file`: reason

## Documentation and memory updated

- `README.md`: ...
- `long_memory.md`: ...
- `task_memory.md`: ...
- `CHANGELOG.md`: ...
- `subdir/memory.md`: ...

## Validation

- Command run: `...`
- Result: ...

## Git

- Commit: `commit message`

## Notes

- ...
```

If validation or commit cannot be completed, clearly explain why and provide the exact command the user should run manually.

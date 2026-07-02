# Destructive Operations

High-risk operations include:

- `Remove-Item -Recurse -Force`
- Overwriting files
- Bulk moves
- Bulk deletes
- `git reset --hard`
- `git clean -fdx`
- `git push --force`
- Branch deletion
- System environment variable changes
- Registry changes
- System `PATH` changes
- Network dependency installation

Rules:

- List target paths before deleting.
- State target paths before overwriting.
- Do not modify files outside the workspace unless the user explicitly requested it and permissions allow it.
- Do not bypass Codex sandbox, approval, workspace, or network limits.
- If a network operation fails, consider network permission limits before blaming code.
- Do not install global dependencies unless explicitly requested.
- Do not perform system-level changes without explicit user intent and required approval.
- Before recursive delete or move on Windows, resolve absolute paths and verify they stay inside the intended directory.
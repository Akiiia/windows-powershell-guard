---
name: windows-powershell-guard
description: Use automatically for Windows native PowerShell 7 command execution, pwsh.exe, shell commands, rg regex search, git/npm/pnpm/python/curl CLI usage, UTF-8 Chinese file IO, paths with spaces or special characters, quoting, $variable expansion, temporary .ps1 scripts, external command exit codes, logs, destructive file operations, dependency installation, or any task where Codex must construct, run, debug, or explain Windows PowerShell commands. Do not use for pure conceptual answers with no command construction or file operation.
---

# Windows PowerShell Guard

## Purpose

Use this skill to keep Windows native + PowerShell 7 command execution reliable and bounded. Cover PowerShell quoting and variable expansion, UTF-8 and Chinese files, `rg` search, temporary `.ps1` scripts, external command exit codes, `.cmd` / `.bat` / Node toolchain shims, logs and large output, and high-risk delete, overwrite, move, Git, network, dependency, or system operations.

## Mandatory first step: classify the task

Before executing any command, classify the task:

A. Simple read-only command
- If the current agent shell is already PowerShell 7, run it directly.
- Do not reflexively nest `pwsh.exe`.
- Examples: `Get-Location`, `git --no-pager status --short`, simple `rg` text search.

B. Command with quoting / regex / JSON / Chinese / variables / special paths
- Put complex values in variables.
- Avoid Bash-style escaping.
- Prefer `-LiteralPath` for file paths.
- 当 PowerShell here-string 或多行文本通过 `ssh` stdin 发送给 Linux `sh` / `bash` 时，把 CRLF 与远端 shell 引号视为命令边界问题。
- Read `references/quoting.md`, `references/rg.md`, or `references/encoding.md` when needed.

C. Multi-step command / loop / logs / file edits / exit-code handling
- Prefer a temporary UTF-8 no-BOM `.ps1`.
- Start scripts with the standard strict template.
- 当命令涉及 PowerShell 管道、`foreach` / `if` / `switch` / `try` 等控制流语句接管道、对象收集或格式化输出时，读取 `references/pipeline.md`。
- Read `references/temporary-ps1.md`, `references/exit-codes.md`, or `references/logging.md` when needed.

D. Destructive / network / dependency / system / Git high-risk operation through CLI
- Explain scope and risk first.
- Do not bypass Codex sandbox, approval, workspace, or network limits.
- Read `references/destructive-ops.md` and `references/native-windows-cli.md` when needed.

## Core execution rules

- Prefer PowerShell 7 for Codex command execution.
- If the current agent shell is already PowerShell 7, run commands directly; do not reflexively nest `pwsh.exe`.
- If PowerShell 7 must be invoked explicitly, use `C:\Program Files\PowerShell\7\pwsh.exe`.
- Use `-NoLogo -NoProfile -NonInteractive` for explicit PowerShell invocation.
- Do not default to `cmd.exe`, Windows PowerShell 5.1, Git Bash, or WSL.
- Keep commands non-interactive; avoid REPL, watch, TUI, `Pause`, `Read-Host`, and commands that require manual input.
- Do not mix Bash-style escaping into PowerShell; especially do not use Bash-style `\"` to escape double quotes.
- Put complex values in variables instead of assembling long command strings.
- Put paths in variables and prefer `-LiteralPath`.
- Create or modify files as UTF-8 without BOM.
- Explicitly use UTF-8 when reading or writing text files.
- For Chinese files, do not replace source text with `?`, pinyin, or Unicode escapes because terminal display is garbled.
- For `rg` patterns containing `|`, `(`, `)`, or `\`, use single quotes or store the pattern in a variable.
- Interpret external command exit codes by command semantics; do not treat `rg` exit code `1` as an execution error.
- Do not bypass Codex sandbox, approval, workspace, or network limits.
- Do not print, save, or commit secrets, tokens, API keys, cookies, or private keys.
- Do not perform batch deletion, system-level changes, `git reset --hard`, `git clean -fdx`, `git push --force`, or branch deletion without explicit user intent and required approval.

## Reference routing

- PowerShell quoting, `$variable`, nested `-Command`: read `references/quoting.md`.
- UTF-8、中文文件、乱码、BOM、PowerShell stdin 到 Linux shell 的换行问题：读取 `references/encoding.md`。
- `rg` search, complex regex, exit codes `0` / `1` / `2`: read `references/rg.md`.
- PowerShell 管道、控制流语句、对象流、`foreach` / `ForEach-Object` 差异：读取 `references/pipeline.md`。
- Multi-step scripts, temporary `.ps1`, strict script template: read `references/temporary-ps1.md`.
- External command return codes, `$LASTEXITCODE`, `$PSNativeCommandUseErrorActionPreference`: read `references/exit-codes.md`.
- `npm` / `pnpm` / `yarn` `.cmd` shims, `cmd` / `bat` parameter passing, Windows native commands: read `references/native-windows-cli.md`.
- Log capture, large output, stderr/stdout, `Tee-Object`: read `references/logging.md`.
- Delete, overwrite, move, Git high-risk operations, dependency installation: read `references/destructive-ops.md`.

## Output behavior

- For simple safe commands, keep explanation short.
- For high-risk, destructive, network, or system-level operations, explain risk and impact scope before execution.
- When a command fails, distinguish PowerShell syntax, quoting / escaping, encoding, path, external exit code, Codex sandbox / network / workspace permission, and missing dependency problems.
- After completion, briefly state what ran, what changed, and what was verified.
- Do not output long unrelated tutorials.

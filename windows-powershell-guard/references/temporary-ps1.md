# Temporary ps1

- Write a temporary `.ps1` for multi-step logic, loops, complex quoting, file edits, structured logging, or deliberate exit-code handling.
- Write temporary scripts as UTF-8 without BOM.
- Start scripts with this strict header:

```powershell
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3.0
$PSDefaultParameterValues['*:Encoding'] = 'utf8'
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
```

- Execute a temporary script non-interactively:

```powershell
$script = Join-Path $env:TEMP 'codex-task.ps1'
& 'C:\Program Files\PowerShell\7\pwsh.exe' -NoLogo -NoProfile -NonInteractive -File $script
$code = $LASTEXITCODE
if ($code -ne 0) { throw "Temporary script failed with exit code $code" }
```

- Do not default to `-EncodedCommand`.
- Use `-EncodedCommand` only when a temporary `.ps1` is unsuitable and quoting cannot be handled reliably.
- If using `-EncodedCommand`, encode the command as UTF-16LE before Base64.
- Do not proactively change user-level or machine-level `ExecutionPolicy`.
- If the current session blocks a temporary `.ps1` and user or organization policy permits it, use `-ExecutionPolicy Bypass` only for that specific `pwsh` invocation.
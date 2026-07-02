# Quoting

- Treat PowerShell quoting as different from Bash quoting. Single quotes are literal; double quotes expand `$variables` and subexpressions.
- Do not use Bash-style `\"` as the default way to escape double quotes in PowerShell. Prefer single quotes, doubled double quotes inside double-quoted strings, or variables.
- When explicitly invoking `pwsh.exe -Command` from an outer PowerShell, prefer single quotes around the script so the outer shell does not expand inner `$variables`.
- Protect `$variable`, `$_`, and `$LASTEXITCODE` from being expanded by the outer command layer.
- Put complex values in variables; do not build fragile one-line strings.
- Do not hard-code complex regex, JSON, or Chinese paths into long command lines.
- Prefer arrays for arguments when possible, and call native commands with `&` plus separate arguments.

```powershell
$pattern = "audible|Audible|sound_prob|pred_sound_prob"
rg -n $pattern models configs docs
```

Explicit PowerShell 7 invocation:

```powershell
& 'C:\Program Files\PowerShell\7\pwsh.exe' -NoLogo -NoProfile -NonInteractive -Command '$ErrorActionPreference="Stop"; $pattern="audible|Audible|sound_prob|pred_sound_prob"; rg -n $pattern models configs docs'
```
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

## SSH 远端命令引号

- 对于 `ssh host 'remote command'`，PowerShell 会先解析本地参数，远端登录 shell 随后再解析一次命令字符串。
- 如果远端命令需要基本原样传递，使用 PowerShell 单引号包住远端命令。
- 如果要在 PowerShell 单引号字符串内部包含一个字面量单引号，把它写成两个单引号。
- 示例：

```powershell
$remote | ssh -i $key "root@$hostaddr" 'tr -d ''\015'' | sh -s'
```

远端 shell 实际收到：

```sh
tr -d '\015' | sh -s
```

- 对包含 `$target`、`$_` 或其他必须在 Linux 端展开的变量的远端 shell 脚本，使用 PowerShell 单引号 here-string。

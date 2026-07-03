# 引号

- PowerShell 引号规则不同于 Bash。单引号表示字面量；双引号会展开 `$variables` 和子表达式。
- 不要默认用 Bash 风格 `\"` 在 PowerShell 中转义双引号。优先使用单引号、双引号字符串里的双写双引号，或变量。
- 从外层 PowerShell 显式调用 `pwsh.exe -Command` 时，优先用单引号包住脚本，避免外层 shell 提前展开内部 `$variables`。
- 保护 `$variable`、`$_`、`$LASTEXITCODE`，避免被外层命令层提前展开。
- 复杂值放进变量；不要构造脆弱的一行长字符串。
- 不要把复杂 regex、JSON 或中文路径硬拼进长命令行。
- 尽量用参数数组，并用 `&` 加独立参数调用 native 命令。

```powershell
$pattern = "audible|Audible|sound_prob|pred_sound_prob"
rg -n $pattern models configs docs
```

显式调用 PowerShell 7：

```powershell
& 'C:\Program Files\PowerShell\7\pwsh.exe' -NoLogo -NoProfile -NonInteractive -Command '$ErrorActionPreference="Stop"; $pattern="audible|Audible|sound_prob|pred_sound_prob"; rg -n $pattern models configs docs'
```

## SSH 远端命令引号

- 对于 `ssh host 'remote command'`，PowerShell 会先解析本地参数，远端登录 shell 随后再解析一次命令字符串。
- 如果远端命令需要基本原样传递，使用 PowerShell 单引号包住远端命令。
- 不要把复杂远端脚本塞进 `ssh host bash -lc $cmd`。这种写法很容易让 `$cmd` 在 PowerShell、SSH 和远端 shell 之间被拆成多个参数；复杂脚本读取 `references/ssh-linux.md` 并改用 stdin。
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

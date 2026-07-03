# SSH 到 Linux shell

当 PowerShell 通过 `ssh` 让 Linux `sh` / `bash` 执行多行脚本时，同时存在四层边界：PowerShell 字符串、PowerShell native 管道、SSH 远端命令参数、Linux shell 解析。复杂脚本默认按本文件处理。

## 优先策略

- 复杂远端脚本优先使用 stdin：`$script | ssh ... '...'`。
- 不要把复杂脚本塞进 `bash -lc $cmd`。`ssh host bash -lc $cmd` 很容易让 URL、空格、`$变量` 或引号在本地和远端之间被拆开。
- PowerShell 中的远端脚本使用单引号 here-string：`@' ... '@`，让 `$u`、`$?`、`$(...)` 留给 Linux shell 展开。
- 远端命令用 PowerShell 单引号包住；如果远端命令内部需要字面量单引号，在 PowerShell 中写成两个单引号。
- 发送到远端前后都要考虑 CR：本地可以 `.Replace("`r", "")`，远端仍应使用 `tr -d '\015'` 作为最终防线。
- 脚本由 Windows 生成时，尽量避免 Bash 反斜杠续行 `\`。优先把命令写成完整单行，或用 Bash 数组/变量拆分复杂参数。

## 推荐模板

可直接套用 `templates/ssh-bash-stdin.ps1`。核心远端 runner 是：

```powershell
$runner = 'tmp=$(mktemp); trap ''rm -f "$tmp"'' EXIT; tr -d ''\015'' > "$tmp"; bash -n "$tmp" && bash "$tmp"'
$script | ssh @sshArgs $runner
```

远端实际执行逻辑：

```sh
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
tr -d '\015' > "$tmp"
bash -n "$tmp" && bash "$tmp"
```

这会先删除 CR，再用 `bash -n` 检查同一份脚本，语法通过后才执行。

## 简单一次性命令

如果只是很短的脚本，并且不需要先 `bash -n`，可以使用：

```powershell
$script | ssh -i $key "root@$hostaddr" 'tr -d ''\015'' | bash -s'
```

如果目标系统只有 POSIX `sh`，把 `bash -s` 换成 `sh -s`，但不要使用 Bash 专属语法。

## 典型错误

- `bash: line N: syntax error: unexpected end of file`：优先检查 `for` / `if` / `case` / 函数块是否闭合，再检查 CRLF 是否破坏了续行或关键字。
- `sh: syntax error: unexpected end of file (expecting "done")`：常见于 `done\r` 被当成普通 token，使用 `tr -d '\015'`。
- `bash: line N: $'\r': command not found`：脚本末尾或空行残留 CR，远端仍要删除 CR。
- URL 或字符串被当作命令执行：通常是 `bash -lc $cmd` 被拆参，改用 stdin 模式。

## 多主机测试

- SSH 参数用 PowerShell 数组维护，避免把长命令拼成一个字符串。
- 非默认端口用 `-p` 加入参数数组。
- 每台主机单独记录 `$LASTEXITCODE`，不要让一台失败掩盖其他主机结果。
- 如果主体数据已输出但末尾 CR 导致退出码非零，把它归类为传输噪音；修复传输后再重新跑确认。

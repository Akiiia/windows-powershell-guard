# 临时 ps1

- 多步骤逻辑、循环、复杂引号、文件编辑、结构化日志或明确退出码处理，优先写临时 `.ps1`。
- 临时脚本必须使用 UTF-8 无 BOM。
- 脚本开头使用这个严格模板：

```powershell
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3.0
$PSDefaultParameterValues['*:Encoding'] = 'utf8'
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
```

- 以非交互方式执行临时脚本：

```powershell
$script = Join-Path $env:TEMP 'codex-task.ps1'
& 'C:\Program Files\PowerShell\7\pwsh.exe' -NoLogo -NoProfile -NonInteractive -File $script
$code = $LASTEXITCODE
if ($code -ne 0) { throw "临时脚本失败，退出码 $code" }
```

- 不默认使用 `-EncodedCommand`。
- 只有在临时 `.ps1` 不适合且引号无法可靠处理时，才使用 `-EncodedCommand`。
- 使用 `-EncodedCommand` 时，命令必须先按 UTF-16LE 编码再 Base64。
- 不主动修改用户级或机器级 `ExecutionPolicy`。
- 如果当前会话阻止临时 `.ps1`，且用户或组织策略允许，可以只对这一次 `pwsh` 调用使用 `-ExecutionPolicy Bypass`。

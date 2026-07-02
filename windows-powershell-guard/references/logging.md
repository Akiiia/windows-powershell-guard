# 日志

- 大输出先写入日志，再读取关键片段。
- 捕获文本时使用 `Tee-Object` 或 `Out-File -Encoding UTF8`。
- 查看日志尾部时使用 `Get-Content -Tail`。
- 不把 secrets 写入日志。
- 不随意用 `>` 覆盖重要文件。
- 合并 stdout 和 stderr 时注意 PowerShell 的多流模型；native 命令的 `2>&1` 会把 stderr 合并到成功流，方便 pipeline 捕获。

```powershell
$log = Join-Path $env:TEMP "codex-command.log"
npm test 2>&1 | Tee-Object -FilePath $log
Get-Content -LiteralPath $log -Encoding UTF8 -Tail 120
```

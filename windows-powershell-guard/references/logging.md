# Logging

- For large output, write logs first, then read key snippets.
- Use `Tee-Object` or `Out-File -Encoding UTF8` when capturing text.
- Use `Get-Content -Tail` to inspect log endings.
- Do not write secrets into logs.
- Do not casually use `>` to overwrite important files.
- When merging stdout and stderr, remember PowerShell has multiple streams; native command `2>&1` merges stderr into the success stream for pipeline capture.

```powershell
$log = Join-Path $env:TEMP "codex-command.log"
npm test 2>&1 | Tee-Object -FilePath $log
Get-Content -LiteralPath $log -Encoding UTF8 -Tail 120
```
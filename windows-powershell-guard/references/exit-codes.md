# 退出码

- `$ErrorActionPreference = 'Stop'` 主要影响 PowerShell cmdlet 和 PowerShell 错误。
- native 命令通常通过 `$LASTEXITCODE` 报告状态。
- `$PSNativeCommandUseErrorActionPreference = $true` 可用于简单 native 命令，但不能一刀切；有些非零退出码有特殊含义。
- 尊重具体命令的语义：
  - `rg` exit code `1` 表示未找到匹配。
  - `git diff --quiet` exit code `1` 表示存在差异。
  - `robocopy` 有多个非零成功码或警告码。
- build、test、install、lint、typecheck 命令通常把非零退出码视为失败。
- 不机械地把所有非零退出码都当失败，也不要忽略退出码。
- 如果后面还会运行其他 native 命令，立刻保存当前命令后的 `$LASTEXITCODE`。

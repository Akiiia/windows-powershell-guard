# rg

- 本地文本搜索优先使用 `rg`，速度快且默认尊重项目边界。
- 普通文本搜索保持简单：

```powershell
rg -n "needle" src tests
```

- 复杂 regex 使用单引号或变量：

```powershell
$pattern = 'foo|bar|baz\('
rg -n $pattern src
```

- 未加引号的 `|` 可能被 PowerShell 解析为管道。
- 正确理解 `rg` exit codes：
  - `0`：找到匹配。
  - `1`：未找到匹配。
  - `2`：执行错误。
- 不要把 `rg` exit code `1` 单独当作命令失败。
- `rg` 默认尊重 `.gitignore`。
- 需要搜索隐藏文件时使用 `--hidden`。
- 不要盲目搜索整个磁盘或用户目录；把范围限制在 workspace 或相关目录内。

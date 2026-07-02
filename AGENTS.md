# Global Codex Rules

* 默认使用简体中文回复，除非用户明确要求英文。
* Codex 执行命令时优先使用 PowerShell 7；不要默认使用 `cmd.exe`、Windows PowerShell 5.1、Git Bash 或 WSL。
* 如果当前 agent shell 已经是 PowerShell 7，直接执行命令，不要无脑嵌套启动 `pwsh.exe`。
* 如果需要显式调用 PowerShell 7，使用 `C:\Program Files\PowerShell\7\pwsh.exe`。
* 命令应尽量非交互执行，避免 REPL、watch、TUI、`Pause`、`Read-Host`、需要人工输入的命令。
* 不要在 PowerShell 中混用 Bash 风格转义；尤其不要用 Bash 风格的 `\"` 转义双引号。
* 新增或修改文件统一使用 UTF-8 无 BOM。
* 处理中文文件时，不要因为终端乱码就把源码中文替换成 `?`、拼音或 Unicode 转义。
* 不绕过 Codex sandbox、approval、workspace 或 network 限制。
* 不擅自执行破坏性操作，例如批量删除、系统级修改、`git reset --hard`、`git clean -fdx`。
* 不打印、保存或提交 secrets、tokens、API keys、cookies、私钥。

## PowerShell Skill 自动使用规则

当任务涉及以下任一情况时，必须自动使用 `windows-powershell-guard` skill，不需要用户显式提醒：

* 构造、执行、修改或解释 Windows / PowerShell 命令；
* 使用 `pwsh.exe`、`rg`、`git`、`ssh`、`npm`、`pnpm`、`python`、`curl` 等 CLI；
* 命令包含复杂引号、`$变量`、正则、JSON、YAML、TOML、中文路径、空格路径；
* 通过 PowerShell 管道、here-string 或 stdin 向 SSH / Linux shell 发送命令或脚本；
* 读取、写入或修改包含中文的文件；
* 生成、修改或执行 `.ps1` 脚本；
* 判断外部命令退出码；
* 捕获日志或处理大输出；
* 删除、覆盖、移动文件；
* 通过 CLI 执行 Git 高风险操作，例如 `reset --hard`、`clean -fdx`、`push --force`、删除分支；
* 通过 CLI 联网安装依赖或访问外部资源，例如 `npm install`、`pnpm install`、`pip install`、`git fetch`、`curl`、`Invoke-WebRequest`。

如果只是简单只读命令，可以按全局简化规则直接执行。

如果不确定是否简单，优先使用 `windows-powershell-guard` skill。

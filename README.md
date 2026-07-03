# windows-powershell-guard

这是一个 Codex Skill。别再让该死的 Codex 被 PowerShell 拌一脚了！！！

它用于提升 Windows / PowerShell 7 命令执行的稳定性与安全性，为 PowerShell 引号、变量展开、通过 SSH 向 Linux shell 传脚本、UTF-8 中文文件读写、`rg` 搜索、临时 `.ps1` 脚本、外部命令退出码、日志捕获、Windows 原生命令行为，以及删除、覆盖、联网安装依赖等高风险操作提供执行规范。

## 仓库结构

```text
.
├─ AGENTS.md
└─ windows-powershell-guard/
   ├─ SKILL.md
   ├─ agents/
   │  └─ openai.yaml
   ├─ templates/
   │  └─ ssh-bash-stdin.ps1
   └─ references/
      ├─ quoting.md
      ├─ encoding.md
      ├─ ssh-linux.md
      ├─ rg.md
      ├─ pipeline.md
      ├─ temporary-ps1.md
      ├─ exit-codes.md
      ├─ native-windows-cli.md
      ├─ logging.md
      └─ destructive-ops.md
```

## 安装

将 skill 目录复制到 Codex 用户级 skills 目录：

```powershell
Copy-Item -LiteralPath '.\windows-powershell-guard' `
  -Destination "$HOME\.codex\skills\windows-powershell-guard" `
  -Recurse -Force
```

然后重启 Codex，或开启新线程，让 Codex 重新发现该 skill。

## 配置自定义指令

将仓库根目录 `AGENTS.md` 的内容填入 Codex 的：

```text
设置 > 个性化 > 自定义指令
```

这部分规则负责告诉 Codex：在处理 Windows / PowerShell / CLI / UTF-8 中文文件 / Git 高风险操作等任务时，自动使用 `windows-powershell-guard` skill。

## 适用场景

适用于以下任务：

- 构造、执行、修改或解释 PowerShell 7 命令；
- 使用 `pwsh.exe`、`rg`、`git`、`ssh`、`npm`、`pnpm`、`python`、`curl` 等 CLI；
- 通过 PowerShell here-string、管道或 stdin 向 SSH / Linux `sh` / `bash` 发送脚本；
- 处理复杂引号、`$变量`、正则、JSON、中文路径、空格路径；
- 读取、写入或修改 UTF-8 / 中文文本文件；
- 生成、修改或执行临时 `.ps1` 脚本；
- 判断外部命令退出码；
- 捕获日志或处理大输出；
- 执行删除、覆盖、移动、联网安装依赖等高风险操作。

## 说明

该 skill 以指令和 reference 为主，并包含少量可复用模板，用于减少重复、脆弱、容易出错的 PowerShell / SSH 命令拼装。

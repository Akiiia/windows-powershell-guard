# Windows 原生 CLI

- 在 Windows 上，很多 Node 工具都是 `.cmd` shim：
  - `npm.cmd`
  - `pnpm.cmd`
  - `yarn.cmd`
  - `npx.cmd`
- `.cmd`、`.bat` 和 `cmd.exe` 的解析与转义规则不同于 PowerShell。
- 不要把不可信参数拼成一整条字符串传给 `.cmd` 或 `.bat`。
- 用户输入、文件内容、路径、分支名、regex、JSON、URL、环境变量值都应视为不可信参数。
- 优先使用变量、参数数组、真实 `.exe` 程序，或工具配置文件。
- 静态可信命令如 `npm.cmd test` 通常可以；动态参数需要额外小心。
- 不要默认使用 `cmd.exe`。
- 不要默认使用 Windows PowerShell 5.1。

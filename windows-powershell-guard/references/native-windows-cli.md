# Native Windows CLI

- On Windows, many Node tools are `.cmd` shims:
  - `npm.cmd`
  - `pnpm.cmd`
  - `yarn.cmd`
  - `npx.cmd`
- `.cmd`, `.bat`, and `cmd.exe` have different parsing and escaping rules from PowerShell.
- Do not concatenate untrusted parameters into a single string passed to `.cmd` or `.bat`.
- Treat user input, file content, paths, branch names, regex, JSON, URLs, and environment variable values as untrusted parameters.
- Prefer variables, argument arrays, real `.exe` binaries when available, or tool configuration files.
- Static trusted commands such as `npm.cmd test` are usually fine; dynamic arguments need extra care.
- Do not default to `cmd.exe`.
- Do not default to Windows PowerShell 5.1.
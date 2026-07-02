# Exit Codes

- `$ErrorActionPreference = 'Stop'` mainly affects PowerShell cmdlets and PowerShell errors.
- Native commands usually report status through `$LASTEXITCODE`.
- `$PSNativeCommandUseErrorActionPreference = $true` can help with simple native commands, but do not apply it blindly when non-zero codes have special meaning.
- Respect command-specific semantics:
  - `rg` exit code `1` means no matches.
  - `git diff --quiet` exit code `1` means differences exist.
  - `robocopy` has multiple non-zero success or warning codes.
- Build, test, install, lint, and typecheck commands usually treat non-zero as failure.
- Do not mechanically treat every non-zero exit code as failure, and do not ignore exit codes.
- Capture `$LASTEXITCODE` immediately after the native command if another native command may run next.
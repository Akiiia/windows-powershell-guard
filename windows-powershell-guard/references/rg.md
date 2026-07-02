# rg

- Use `rg` first for fast local text search.
- For ordinary text search, keep it simple:

```powershell
rg -n "needle" src tests
```

- For complex regex, use single quotes or variables:

```powershell
$pattern = 'foo|bar|baz\(' 
rg -n $pattern src
```

- Remember `|` can be parsed as a PowerShell pipeline when left unquoted.
- Interpret `rg` exit codes correctly:
  - `0`: matches found.
  - `1`: no matches found.
  - `2`: execution error.
- Do not treat `rg` exit code `1` as command failure by itself.
- By default, `rg` respects `.gitignore`.
- Use `--hidden` when hidden files are intentionally in scope.
- Do not blindly search an entire disk or user profile; scope searches to the workspace or relevant directories.
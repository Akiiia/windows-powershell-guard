# 破坏性操作

高风险操作包括：

- `Remove-Item -Recurse -Force`
- 覆盖文件
- 批量移动
- 批量删除
- `git reset --hard`
- `git clean -fdx`
- `git push --force`
- 删除分支
- 修改系统环境变量
- 修改注册表
- 修改系统 `PATH`
- 联网安装依赖

规则：

- 删除前先列出目标路径。
- 覆盖前说明目标路径。
- 不修改 workspace 外文件，除非用户明确要求且权限允许。
- 不绕过 Codex sandbox、approval、workspace 或 network 限制。
- 联网操作失败时，先考虑网络权限限制，不要直接误判为代码错误。
- 不安装全局依赖，除非用户明确要求。
- 不擅自执行系统级修改。
- 在 Windows 上递归删除或移动前，解析绝对路径，并确认目标仍在预期目录内。

# 编码

- 新增和修改文本文件统一使用 UTF-8 无 BOM。
- 在 PowerShell 7 中，支持 `-Encoding` 的 cmdlet 使用 `-Encoding UTF8`。
- 读取或写入中文文本文件时显式指定编码。
- 如果中文显示异常，先检查终端编码、字体、外部程序输出编码和文件实际编码。
- 不要因为终端输出乱码，就把源码中文替换成 `?`、拼音或 Unicode 转义。
- 需要精确写出无 BOM 内容时，优先使用 `.NET` API 或明确支持 UTF-8 无 BOM 的工具。

```python
from pathlib import Path

p = Path("models/file.py")
text = p.read_text(encoding="utf-8-sig")
p.write_text(text, encoding="utf-8")
```

## PowerShell stdin 到 Linux shell

当把 PowerShell here-string 或多行字符串通过管道传给 `ssh ... sh -s` 时，PowerShell 是把文本对象写给 native 进程，而不是传递一段已经规范化的字节流。即使字符串主体大多是 LF，PowerShell 也可能在对象末尾追加 Windows 风格换行。Linux shell 最终可能收到 `done\r` 或 `fi\r`，而不是真正的 `done` 或 `fi`。

如果任务涉及复杂远端 Bash、多个 `for` / `if` / `case` 块、`curl -w` 长格式串、端口切换或多主机测试，先读取 `references/ssh-linux.md`，不要只按编码问题处理。

典型症状：

- `sh: syntax error: unexpected end of file (expecting "done")`
- `sh: syntax error: unexpected end of file (expecting "fi")`
- 远端 shell 出现 `$'\r'` 或 command-not-found 类错误

通过 stdin 发送远端 shell 脚本时，优先使用这种修复方式：

```powershell
$remote | ssh -i $key "root@$hostaddr" 'tr -d ''\015'' | sh -s'
```

PowerShell 会把远端命令传成 `tr -d '\015' | sh -s`。`\015` 是 CR (`0x0D`) 的八进制写法，所以这会在 `sh` 解析脚本前删除回车符。

不要只依赖本地字符串规范化：

```powershell
$remoteLf = ($remote -replace "`r`n?", "`n").TrimEnd("`r", "`n") + "`n"
$remoteLf | ssh -i $key "root@$hostaddr" sh -s
```

这仍然可能让远端收到尾部 CR，因为 PowerShell native 管道在写出字符串对象时可能追加自己的平台换行。

如果需要严格控制字节，写入 UTF-8 无 BOM、LF-only 的临时脚本文件，再从文件按字节流发送，或把文件传到远端后执行。

# Encoding

- Create and modify text files as UTF-8 without BOM.
- In PowerShell 7, use `-Encoding UTF8` for cmdlets that accept an encoding parameter.
- Explicitly specify encoding when reading or writing Chinese text files.
- If Chinese display looks wrong, first check terminal encoding, font, external program output encoding, and actual file encoding.
- Do not replace source Chinese with `?`, pinyin, or Unicode escapes just because terminal output is garbled.
- When exact no-BOM output matters, prefer `.NET` APIs or tools that explicitly write UTF-8 without BOM.

```python
from pathlib import Path

p = Path("models/file.py")
text = p.read_text(encoding="utf-8-sig")
p.write_text(text, encoding="utf-8")
```

## PowerShell stdin 到 Linux shell

当把 PowerShell here-string 或多行字符串通过管道传给 `ssh ... sh -s` 时，PowerShell 是把文本对象写给 native 进程，而不是传递一段已经规范化的字节流。即使字符串主体大多是 LF，PowerShell 也可能在对象末尾追加 Windows 风格换行。Linux shell 最终可能收到 `done\r` 或 `fi\r`，而不是真正的 `done` 或 `fi`。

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

这仍然可能让远端收到尾部 CR，因为 PowerShell native pipeline 在写出字符串对象时可能追加自己的平台换行。

如果需要严格控制字节，写入 UTF-8 无 BOM、LF-only 的临时脚本文件，再从文件按字节流发送，或把文件传到远端后执行。

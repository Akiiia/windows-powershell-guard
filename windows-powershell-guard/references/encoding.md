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
# PowerShell 管道

- `foreach ($x in ...) { ... }` 是 PowerShell 语言语句，不是可以直接接管道的 pipeline command。
- 不要把控制流语句的闭合 `}` 直接接到 `|`：

```powershell
foreach ($item in $items) {
  [pscustomobject]@{ Value = $item }
} | Format-List
```

- 这种写法会在解析阶段失败，典型错误是：

```text
ParserError: An empty pipe element is not allowed.
```

- 首选写法一：先收集语句输出，再接管道。

```powershell
$rows = foreach ($item in $items) {
  [pscustomobject]@{ Value = $item }
}
$rows | Format-List
```

- 首选写法二：使用 pipeline 版 `ForEach-Object`。

```powershell
$items | ForEach-Object {
  [pscustomobject]@{ Value = $_ }
} | Format-List
```

- 可选写法三：用可调用脚本块包住控制流，再接管道。

```powershell
& {
  foreach ($item in $items) {
    [pscustomobject]@{ Value = $item }
  }
} | Format-List
```

- `foreach` 语句和 `ForEach-Object` cmdlet 不是同一个东西。`foreach` 适合清晰的控制流和结果收集；`ForEach-Object` 适合自然嵌在 pipeline 里。
- 同类边界也适用于 `if`、`switch`、`try` 等控制流语句。需要把它们的输出继续传给管道时，先赋值、使用 `ForEach-Object` 风格的管道命令，或用 `& { ... }` 包裹。
- 对多步骤查询、对象构造和格式化输出，优先选择“先生成对象集合，再格式化输出”的两步写法；它更容易读，也更不容易触发解析边界。

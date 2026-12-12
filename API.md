# 路径属性匹配接口草案

建议导入名为 `vcs_attributes`。以下为讨论用伪签名，未承诺 K ABI。

```text
resolve_attrs(input, options) -> Result
attributes_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 仓库快照与对象引用，首个夹具使用「为路径属性匹配构造最小有效仓库快照与对象引用，调用 resolve_attrs。对照组覆盖临时仓库两次提交含重命名」 |
| 成功 | 返回变更或对象信息，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。未知引用不得改写工作树 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

# 分布式序号接口草案

建议导入名为 `id_snowflake`。以下为讨论用伪签名，未承诺 K ABI。

```text
next_id(input, options) -> Result
snowflake_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 标识参数与数据源，首个夹具使用「为分布式序号构造最小有效标识参数与数据源，调用 next_id。对照组覆盖固定输入和两种数据长度」 |
| 成功 | 返回标识或采样结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。熵源或输入不足时不返回伪造结果 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

## v0.3.0 新增接口

- `compose(epoch: i64, millis: i64, node: i64, sequence: i64, out: i64&) -> i64`: 由字段直接拼装 Snowflake 序号。
- `timestamp_ms(id: i64, epoch: i64) -> i64` / `node_id(id: i64) -> i64` / `sequence_num(id: i64) -> i64`: 快速提取时间戳、节点号与序列号。
- `format_dec(id: i64, out: u8[>..]&) -> bool` / `parse_dec(src: const u8[:], out: i64&) -> bool`: 十进制 ASCII 格式化与防溢出解析。

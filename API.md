# 进程监督策略接口草案

建议导入名为 `proc_supervisor`。以下为讨论用伪签名，未承诺 K ABI。

```text
reconcile(sup: Supervisor&, failed_idx: i64, restart_mask: i64&) -> i64
reset_restarts(sup: Supervisor&)
remaining_restarts(sup: Supervisor&) -> i64
is_exhausted(sup: Supervisor&) -> bool
worker_in_mask(mask: i64, idx: i64) -> bool
affected_count(mask: i64) -> i64
supervisor_diagnostic(rc: i64) -> const u8[:]
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 进程描述与事件，首个夹具使用「为进程监督策略构造最小有效进程描述与事件，调用 reconcile。对照组覆盖正常退出和超时子进程」 |
| 成功 | 返回进程状态快照，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。禁止重复回收或泄漏描述符 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |

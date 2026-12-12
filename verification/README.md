# 有限域契约验证

- 实现提交 `5c132c4826af4d333722e75be6d67e9e59268ccd`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为采用 41 位毫秒差、10 位节点和 12 位序号，调用者提供纪元与当前时刻。支持解码，同毫秒序号用尽或时钟倒退时拒绝并保留状态。节点分配、并发、重启持久化和全局唯一性由外部管理，不作为安全随机数。
- [独立判据及枚举](model.k) 生成 168 个观察值，期望为真的有 44 个，为假的有 124 个。
- 输入边界为六种节点、七个时刻与四种已有序号，使用十进制乘加独立核对编码、还原、回退及错误优先级。端到端另测同毫秒全部 4096 个序号、耗尽恢复、最大编号与解码溢出。
- 契约文件 SHA-256 为 `19e05da324073789acbc0b6f0c6a8e0cf1ca39f58c4191920f56fb05095073a3`。

## 结果

```text
states: 335 generated, 168 distinct, 0 left on queue, depth 2
actions (times enabled): Done=167 Evaluate=167
VERDICT: PASS
states: 337 generated, 169 distinct, 0 left on queue, depth 2
actions (times enabled): Done=168 Evaluate=168
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `g.node > 1023` 改为 `g.node >= 1023` 后，第 112 号观察值出现反例。预期 0，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

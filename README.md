# k-id-snowflake

K0186 · 分布式序号 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

采用 41 位毫秒差、10 位节点和 12 位序号，调用者提供纪元与当前时刻。支持解码，同毫秒序号用尽或时钟倒退时拒绝并保留状态。节点分配、并发、重启持久化和全局唯一性由外部管理，不作为安全随机数。

## 使用与验证

在消费项目运行 `k add kense-labs/k-id-snowflake` 和 `k lock`，然后在源码中使用 `import id_snowflake;`。

[实现](id_snowflake.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

六种节点、七个时刻与四种已有序号，使用十进制乘加独立核对编码、还原、回退及错误优先级。端到端另测同毫秒全部 4096 个序号、耗尽恢复、最大编号与解码溢出。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。

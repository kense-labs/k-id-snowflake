# k-id-snowflake

K0186 · 分布式序号 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

采用 41 位毫秒差、10 位节点和 12 位序号，调用者提供纪元与当前时刻。支持解码，同毫秒序号用尽或时钟倒退时拒绝并保留状态。节点分配、并发、重启持久化和全局唯一性由外部管理，不作为安全随机数。

## 架构与安装

公开接口与实现位于 [`id_snowflake.k`](id_snowflake.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import id_snowflake;`：

```sh
k add kense-labs/k-id-snowflake --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](id_snowflake.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：六种节点、七个时刻与四种已有序号，使用十进制乘加独立核对编码、还原、回退及错误优先级。端到端另测同毫秒全部 4096 个序号、耗尽恢复、最大编号与解码溢出。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

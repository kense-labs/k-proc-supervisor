# k-proc-supervisor

K0134 · 进程监督策略 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

进程监督树协调器，实现 one_for_one(0)、one_for_all(1) 与 rest_for_one(2) 三种重启策略与最大重启预算控制。

## 架构与安装

根门面 [`proc_supervisor.k`](proc_supervisor.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import proc_supervisor;`：

```sh
k add kense-labs/k-proc-supervisor --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](proc_supervisor.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举三种监督策略、4 个工作进程故障下标 -1..4 与已重启次数，校验重启掩码与超预算拒绝。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

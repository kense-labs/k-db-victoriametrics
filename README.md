# k-db-victoriametrics

K0654 · 指标导入接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

VictoriaMetrics 指标批次导入器，强制单序列时间戳非递减且重复时间戳去重覆盖，乱序整批拒绝。

## 架构与安装

根门面 [`db_victoriametrics.k`](db_victoriametrics.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import db_victoriametrics;`：

```sh
k add kense-labs/k-db-victoriametrics --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](db_victoriametrics.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：批次大小 0..3、时间戳单调/重复/倒退组合共 36 组指标导入。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

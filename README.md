# k-num-rational

K0164 · 有理数 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

i64 分子分母约分，分母取正，零规范化为 0/1。以无符号幅值处理最小负数，仅在约分后判断可表示性。对正分母分数用连分数比较，避免交叉乘积溢出。不提供任意精度分数。

## 架构与安装

公开接口与实现位于 [`num_rational.k`](num_rational.k)。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_rational;`：

```sh
k add kense-labs/k-num-rational --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_rational.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：19 个含正负边界的数两两配对，以 Python Fraction 离线生成分子、分母和错误码常量，检查 361 种组合与失败保留。端到端另核对极值比较及 14161 组小整数分数比较。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

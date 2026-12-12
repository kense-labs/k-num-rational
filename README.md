# k-num-rational

K0164 · 有理数 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

i64 分子分母约分，分母取正，零规范化为 0/1。以无符号幅值处理最小负数，仅在约分后判断可表示性。对正分母分数用连分数比较，避免交叉乘积溢出。不提供任意精度分数。

## 使用与验证

在消费项目运行 `k add kense-labs/k-num-rational` 和 `k lock`，然后在源码中使用 `import num_rational;`。

[实现](num_rational.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

19 个含正负边界的数两两配对，以 Python Fraction 离线生成分子、分母和错误码常量，检查 361 种组合与失败保留。端到端另核对极值比较及 14161 组小整数分数比较。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。

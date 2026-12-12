# 有限域契约验证

- 实现提交 `a50a962eb33f8a03c5135c11162aa2825f65244e`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为i64 分子分母约分，分母取正，零规范化为 0/1。以无符号幅值处理最小负数，仅在约分后判断可表示性。对正分母分数用连分数比较，避免交叉乘积溢出。不提供任意精度分数。
- [独立判据及枚举](model.k) 生成 361 个观察值，期望为真的有 326 个，为假的有 35 个。
- 输入边界为19 个含正负边界的数两两配对，以 Python Fraction 离线生成分子、分母和错误码常量，检查 361 种组合与失败保留。端到端另核对极值比较及 14161 组小整数分数比较。
- 契约文件 SHA-256 为 `d8852a5a8c581816d406d249ba57b8d2c964a129e937a308285ebf00bd633db5`。

## 结果

```text
states: 721 generated, 361 distinct, 0 left on queue, depth 2
actions (times enabled): Done=360 Evaluate=360
VERDICT: PASS
states: 723 generated, 362 distinct, 0 left on queue, depth 2
actions (times enabled): Done=361 Evaluate=361
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `denominator > high` 改为 `denominator >= high` 后，第 18 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

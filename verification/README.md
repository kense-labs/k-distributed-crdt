# 有限域契约验证

- 实现提交 `0490715b51da62f7e984bbd59894610d96d0fbdf`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为PN-Counter 状态型 CvRDT 合并器，逐节点对增/减向量取最大值，满足交换律、结合律与重放幂等性。
- [独立判据及枚举](model.k) 生成 14 个观察值，期望为真的有 12 个，为假的有 2 个。
- 输入边界为3 节点副本 P/N 向量状态与重复消息重放组合共 32 组 CRDT 合并。
- 契约文件 SHA-256 为 `ab3c93e0233906a15b0b18d88cbc64a41f1eb630913baeb0352a7cbb0eafe3c6`。

## 结果

```text
states: 27 generated, 14 distinct, 0 left on queue, depth 2
actions (times enabled): Done=13 Evaluate=13
VERDICT: PASS
states: 29 generated, 15 distinct, 0 left on queue, depth 2
actions (times enabled): Done=14 Evaluate=14
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        dst_p[i] = distributed_crdt_core::max_u(a_p[i], b_p[i]);` 改为 `        dst_p[i] = a_p[i] + b_p[i];` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

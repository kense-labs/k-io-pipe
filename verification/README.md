# 有限域契约验证

- 实现提交 `654e6d3f6992c13d48f610dbc8e4a1dbcc4a5ff8`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为带背压的单生产者字节管道，支持部分写入、排空和半关闭。
- [独立判据及枚举](model.k) 生成 17 个观察值，期望为真的有 9 个，为假的有 8 个。
- 输入边界为0..16 字节写入一个 8 字节管道，核对接收量和关闭后排空。
- 契约文件 SHA-256 为 `f53f5ae3faf64478622ffaf23fe7aab912792a34a5b61c7a7a99e8aa09dfa31b`。

## 结果

```text
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
states: 35 generated, 18 distinct, 0 left on queue, depth 2
actions (times enabled): Done=17 Evaluate=17
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if p.closed { return -1; } let n = min(s.len, 8 - p.used); for i in n { p.data[p.used + i] = s[i]; } p.used += n; return n;` 改为 `    if p.closed { return -1; } let n = min(s.len, 7 - p.used); for i in n { p.data[p.used + i] = s[i]; } p.used += n; return n;` 后，第 8 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

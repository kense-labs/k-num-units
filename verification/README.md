# 有限域契约验证

- 实现提交 `c983e47bfed56f8e59561bb162db3ba3db3aadf3`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为物理量纲换算器，覆盖长度(mm/cm/m/km)、质量(mg/g/kg)与时间(ms/s/min)，强制同量纲校验并报告精确商与余数。
- [独立判据及枚举](model.k) 生成 41 个观察值，期望为真的有 14 个，为假的有 27 个。
- 输入边界为枚举长度/质量/时间跨单位与未知单位组合，验证跨量纲严格拒绝与基单位守恒关系。
- 契约文件 SHA-256 为 `f16a815595321608db296a38e7a4c3037ff461eb5d77213b437d0b94a2eb05dd`。

## 结果

```text
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
states: 83 generated, 42 distinct, 0 left on queue, depth 2
actions (times enabled): Done=41 Evaluate=41
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if fam_src != fam_dst` 改为 `if fam_src < 0` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。

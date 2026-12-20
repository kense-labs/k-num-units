# k-num-units

K0177 · 物理量纲换算 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

物理量纲换算器，覆盖长度(mm/cm/m/km)、质量(mg/g/kg)与时间(ms/s/min)，强制同量纲校验并报告精确商与余数。

## 架构与安装

根门面 [`num_units.k`](num_units.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import num_units;`：

```sh
k add kense-labs/k-num-units --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](num_units.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：枚举长度/质量/时间跨单位与未知单位组合，验证跨量纲严格拒绝与基单位守恒关系。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

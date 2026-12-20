# k-geometry-units

K1840 · 工程制图单位 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工程制图长度单位精确整数换算（mm/cm/m/inch/ft），基于微米基准 (1 inch = 25400 um) 零浮点误差换算并拒绝非法单位或负长度。

## 架构与安装

根门面 [`geometry_units.k`](geometry_units.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import geometry_units;`：

```sh
k add kense-labs/k-geometry-units --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](geometry_units.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：公制/英制单位组合与负值/未知单位共 32 组工程单位换算验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

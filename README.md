# k-embedded-devicetree

K1154 · 设备描述解析 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

扁平设备树（FDT/DTB）二进制头部解析器，校验 0xD00DFEED 大端魔数、totalsize 及结构/字符串段偏移边界。

## 架构与安装

根门面 [`embedded_devicetree.k`](embedded_devicetree.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import embedded_devicetree;`：

```sh
k add kense-labs/k-embedded-devicetree --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](embedded_devicetree.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：魔数、总长、结构块偏移与截断缓冲组合共 32 组 FDT 头部解析校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。

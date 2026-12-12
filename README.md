# Micro-Manager 2.0.3 简体中文版

基于上游 Micro-Manager 2.0.3，对 `mmstudio` 与 50 个插件的界面文本做了简体中文处理。本仓库包含中文化源码与 Windows 安装包构建脚本。

## 目录

- `micro-manager-main/`：源码。翻译改动集中在
  `mmstudio/src/main/java/org/micromanager/internal/utils/I18n.java` 以及各插件的 Java 源码。
- `tools/`：扫描、编译、打包用的 PowerShell 脚本与 Inno Setup 脚本。

## 构建安装包（Windows）

前置条件：JDK 11、Apache Ant、Inno Setup 6 与简体中文语言包。
脚本中的路径目前写死为 `C:\Users\PC\Desktop\2`，换机器使用前请先改成实际路径。

1. `tools\fix_optional_deps.ps1` —— 补齐 Magellan/Gamepad 所需的可选依赖文件名
2. `tools\build_all_java.ps1` —— 全量编译核心与插件 jar
   （改版本号时必须先删掉 `micro-manager-main\build\Java` 全量重编，因为版本字符串会被编译期内联）
3. `tools\stage_install_tree.ps1` —— 以官方安装目录为基底生成暂存树并替换 jar
4. `tools\build_cn_installer.ps1` —— 编译出安装包，输出在 `dist/`

## 说明

- 只改动 Java 层；C++ 内核与设备驱动沿用上游 2.0.3 二进制。
- 安装包未内置 VC++ 2015-2022 运行时，全新系统需预先安装。
- 上游许可证见 `micro-manager-main` 源码中的许可文件（BSD）。

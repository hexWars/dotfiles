# hexWars 的 AstroNvim 配置

基于 AstroNvim 7，使用 Neovim 0.13 测试。默认主题是 Tokyo Night，包含 Lua、Rust 和 Hop。Mason 管理 Lua 语言服务器、StyLua 和 Tree-sitter CLI。检测到 npm 时安装 Prettier，检测到 Python 3.10 及以上时安装 debugpy。Rust 开发需要额外安装 Rust 工具链和 rust-analyzer。

## 启动

用仓库根目录 README 中的符号链接配置后，运行 `nvim`。首次启动需要联网下载插件和工具。用 `:Mason` 查看工具安装状态，用 `:checkhealth` 检查外部依赖。

## 快捷键

- 空格为 Leader，逗号为 Local Leader。
- H 和 L 切换上一个和下一个缓冲区。
- PageDown 在普通模式和终端模式切换终端。
- 空格 b D 选择要关闭的缓冲区。
- gl 显示光标附近的诊断信息。

# macOS dotfiles

在 Apple Silicon Mac 上统一管理终端、编辑器和快捷键面板。

## 新机安装

先安装 [Homebrew](https://brew.sh/) 并配置 GitHub SSH 访问，然后运行以下命令。

```bash
git clone git@github.com:hexWars/dotfiles.git ~/.dotfiles
bash ~/.dotfiles/setup.sh
```

脚本用 Brewfile 补齐依赖，跳过已安装软件的升级。它将冲突的文件、目录和旧链接移到用户主目录下独立的 `.dotfiles-backup.*` 目录，保留原来的相对路径，然后创建符号链接并初始化 Neovim 插件。重复运行时会跳过正确的链接。仅恢复链接可运行 `bash ~/.dotfiles/setup.sh --links-only`。

重新打开终端。首次启动 Hammerspoon 时，在系统设置的「隐私与安全性 → 辅助功能」中授权。首次加载脚本会设置登录自启、关闭自动检查更新并隐藏 Dock 和菜单栏图标。Neovim 首次启动后可用 `:Mason` 检查语言工具安装情况。

## 配置清单

| 路径 | 用途 |
| --- | --- |
| [.zprofile](.zprofile) | 初始化 /opt/homebrew 环境 |
| [.zshrc](.zshrc) | Starship、自动建议和语法高亮 |
| [starship.toml](.config/starship.toml) | 提示符 |
| [nvim](.config/nvim/) | AstroNvim 和插件版本锁 |
| [config.ghostty](.config/ghostty/config.ghostty) | TokyoNight、JetBrainsMono Nerd Font Mono、字号和边距 |
| [init.lua](.hammerspoon/init.lua) | 轻按一次 ⌘，松开后 0.4 秒内再按住 0.35 秒，显示当前应用快捷键。轻按 Shift 翻页，松开 ⌘ 关闭 |

日常修改后在 `~/.dotfiles` 运行 `git diff` 检查差异。不要提交密钥或令牌。链接生效期间请保留仓库目录。恢复旧配置时，先确认目标仍是指向本仓库的符号链接，再移除该链接，将备份中的对应文件或目录移回原处。

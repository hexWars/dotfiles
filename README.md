# macOS dotfiles

这台 Mac 的三份配置由同一个 Git 仓库管理。日常修改生效后，在 `~/.dotfiles` 查看差异并提交。

| 文件 | 用途 |
| --- | --- |
| [`.zshrc`](.zshrc) | Zsh 启动配置、自动建议和语法高亮 |
| [`.config/starship.toml`](.config/starship.toml) | Starship 提示符 |
| [`.config/nvim/`](.config/nvim/) | AstroNvim 配置和插件版本锁 |

## 在新 Mac 上使用

当前 Zsh 配置使用 Apple Silicon 的 Homebrew 路径 `/opt/homebrew`。先安装依赖，备份并移走三个目标位置已有的文件或目录，再创建符号链接。

```zsh
brew install neovim starship zsh-autosuggestions zsh-syntax-highlighting
git clone git@github.com:hexWars/dotfiles.git ~/.dotfiles
mkdir -p ~/.config
ln -s ~/.dotfiles/.zshrc ~/.zshrc
ln -s ~/.dotfiles/.config/starship.toml ~/.config/starship.toml
ln -s ~/.dotfiles/.config/nvim ~/.config/nvim
```

打开新终端，运行 `nvim`。首次启动需要联网下载插件。不要在链接生效期间移动或删除 `~/.dotfiles`。提交前请检查差异，避免把密钥或令牌写入配置。

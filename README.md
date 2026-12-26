
我的一些配置

# 使用

```
bash setup.sh
```

`setup.sh`中包含目前可自动安装的配置

# 配置列表

- ✅表示`setup.sh`可自动配置
- ❌表示不再使用

本仓库包括以下配置:

## AstroNvim ✅

`setup.sh` 从独立仓库 [hexWars/astronvim-config](https://github.com/hexWars/astronvim-config) 下载配置，备份现有 Neovim 配置和数据后，将新配置放入 `~/.config/nvim`。

## LunarVim ❌

`lvim/` 保留了旧版 LunarVim 配置和 Packer 生成的插件加载脚本。安装 AstroNvim 时不会使用这些文件。

## starship.toml ❌

配色参考dracula，参考的这个[预设](https://starship.rs/presets/#no-nerd-fonts)然后简单修改

后续转向[jetpack](https://starship.rs/zh-cn/presets/jetpack)


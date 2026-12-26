#!/bin/bash
set -euo pipefail
repo=$(cd "$(dirname "$0")" && pwd -P)
mode=${1:-install}
case "$mode" in
  install|--links-only) ;;
  *) echo "Usage: bash setup.sh [--links-only]" >&2; exit 2 ;;
esac
files=(.zprofile .zshrc .config/starship.toml .config/nvim .config/ghostty/config.ghostty .hammerspoon/init.lua)
for item in "${files[@]}"; do
  [[ -e "$repo/$item" ]] || { echo "缺少 $item" >&2; exit 1; }
done
if [[ "$mode" == install ]]; then
  brew=/opt/homebrew/bin/brew
  [[ -x "$brew" ]] || { echo "请先安装 Apple Silicon 版 Homebrew" >&2; exit 1; }
  export PATH="/opt/homebrew/bin:$PATH"
  "$brew" bundle install --no-upgrade --file="$repo/Brewfile"
fi
backup=
for item in "${files[@]}"; do
  src="$repo/$item"
  dest="$HOME/$item"
  if [[ -L "$dest" && "$(readlink "$dest")" == "$src" ]]; then continue; fi
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ -z "$backup" ]]; then
      backup=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
      echo "备份目录 $backup"
    fi
    mkdir -p "$(dirname "$backup/$item")"
    mv "$dest" "$backup/$item"
  fi
  if ! ln -s "$src" "$dest"; then
    if [[ -n "$backup" && ( -e "$backup/$item" || -L "$backup/$item" ) ]]; then
      mv "$backup/$item" "$dest"
    fi
    exit 1
  fi
  echo "已链接 $item"
done
if [[ "$mode" == install ]]; then
  NVIM_APPNAME=nvim XDG_CONFIG_HOME="$HOME/.config" nvim --headless '+Lazy! install' +qa
fi

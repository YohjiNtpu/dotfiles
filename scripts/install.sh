#!/bin/bash

# dotfiles安装脚本
# 这个脚本会创建配置文件的符号链接

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="$DOTFILES_DIR/backups/$(date +%Y%m%d_%H%M%S)"

echo "Dotfiles安装脚本"
echo "Dotfiles目录: $DOTFILES_DIR"
echo "备份目录: $BACKUP_DIR"
echo

# 创建备份目录
mkdir -p "$BACKUP_DIR"

# 函数：安全创建符号链接
create_symlink() {
    local source_file="$1"
    local target_file="$2"
    local target_dir="$(dirname "$target_file")"
    
    # 创建目标目录（如果不存在）
    mkdir -p "$target_dir"
    
    # 如果目标文件已存在
    if [ -e "$target_file" ] || [ -L "$target_file" ]; then
        echo "备份已存在的文件: $target_file"
        mv "$target_file" "$BACKUP_DIR/"
    fi
    
    echo "创建符号链接: $target_file -> $source_file"
    ln -s "$source_file" "$target_file"
}

# 安装配置文件
echo "开始安装配置文件..."

# Bash配置
if [ -f "$DOTFILES_DIR/configs/.bashrc_custom" ]; then
    create_symlink "$DOTFILES_DIR/configs/.bashrc_custom" "$HOME/.bashrc_custom"
    # 在现有的.bashrc中引用自定义配置
    if ! grep -q "source ~/.bashrc_custom" "$HOME/.bashrc" 2>/dev/null; then
        echo "在 ~/.bashrc 中添加自定义配置引用"
        echo -e "\n# 加载自定义bash配置\nif [ -f ~/.bashrc_custom ]; then\n    source ~/.bashrc_custom\nfi" >> "$HOME/.bashrc"
    fi
fi

# Vim配置
if [ -f "$DOTFILES_DIR/configs/.vimrc" ]; then
    create_symlink "$DOTFILES_DIR/configs/.vimrc" "$HOME/.vimrc"
fi

# Git配置
if [ -f "$DOTFILES_DIR/configs/.gitconfig_custom" ]; then
    create_symlink "$DOTFILES_DIR/configs/.gitconfig_custom" "$HOME/.gitconfig_custom"
    # 在全局git配置中包含自定义配置
    git config --global include.path "~/.gitconfig_custom"
fi

# 创建bin目录并添加自定义脚本
mkdir -p "$HOME/bin"

# 添加一些有用的自定义脚本
if [ -f "$DOTFILES_DIR/scripts/backup_dotfiles.sh" ]; then
    create_symlink "$DOTFILES_DIR/scripts/backup_dotfiles.sh" "$HOME/bin/backup_dotfiles"
    chmod +x "$HOME/bin/backup_dotfiles"
fi

echo
echo "安装完成!"
echo "备份文件保存在: $BACKUP_DIR"
echo "请重新加载shell配置: source ~/.bashrc"

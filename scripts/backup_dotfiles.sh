#!/bin/bash

# 备份现有配置文件

BACKUP_DIR="$HOME/dotfiles_backup/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "备份配置文件到 $BACKUP_DIR"

# 要备份的文件列表
files_to_backup=(
    "$HOME/.bashrc"
    "$HOME/.bash_profile"
    "$HOME/.profile"
    "$HOME/.vimrc"
    "$HOME/.gitconfig"
    "$HOME/.ssh/config"
)

for file in "${files_to_backup[@]}"; do
    if [ -f "$file" ] && [ ! -L "$file" ]; then
        echo "备份: $file"
        cp "$file" "$BACKUP_DIR/"
    elif [ -L "$file" ]; then
        echo "跳过符号链接: $file"
    fi
done

echo "备份完成"

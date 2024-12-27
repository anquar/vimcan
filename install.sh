#!/bin/sh
set -e

# 检查是否使用代理
if [ "$1" = "--proxy" ] || [ "$1" = "-p" ]; then
    sed -i 's/raw\.githubusercontent\.com/ghub\.wio\.xyz\/raw\.githubusercontent/g' ~/.vim/config.vim
fi

cat ~/.vim/config.vim > ~/.vimrc
echo "Installed the Vim configuration successfully! Enjoy :-)"

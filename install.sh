#!/bin/sh
set -e

cd ~/.vim_runtime
cat ~/.vim_runtime/config.vim > ~/.vimrc
echo "Installed the Vim configuration successfully! Enjoy :-)"

#!/bin/sh
set -e

cd ~/.vim_runtime
cat ~/.vim_runtime/basic.vim > ~/.vimrc
echo "Installed the Basic Vim configuration successfully! Enjoy :-)"

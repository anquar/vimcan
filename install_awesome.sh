#!/bin/sh
set -e

cd ~/.vim_runtime

echo '" 不要编辑此文件
" 请编辑 ~/.vim_runtime/vimrcs 路径下的配置文件
" 或编辑 ~/.vim_runtime/extra_configs.vim 文件

set runtimepath+=~/.vim_runtime

source ~/.vim_runtime/vimrcs/basic.vim
source ~/.vim_runtime/vimrcs/filetypes.vim
source ~/.vim_runtime/vimrcs/plugins_config.vim
source ~/.vim_runtime/vimrcs/extended.vim
try
  source ~/.vim_runtime/extra_configs.vim
catch
endtry' > ~/.vimrc

echo "Installed the Ultimate Vim configuration successfully! Enjoy :-)"